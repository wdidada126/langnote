# CS162 Project 2 实现设计记录

这是公开实现完成后的设计说明，覆盖官方[设计要求](https://cs162.org/static/proj/proj-threads/docs/deliverables/design/)所列数据、算法、同步和理由。它没有冒充编码前计划或TA评审记录，也没有声称使用Dropbox模板或验证15页排版。源码分支edidada/proj-threads；最终提交与远端证据由本轮终审清单锁定。[概念题五问](CS162-threads-concept-check.md)另列。

## 高效闹钟

### 数据与接口

```c
struct timer_waiter {
  int64_t deadline;          /* 到期tick。 */
  struct semaphore done;    /* 当前睡眠者的通知。 */
  struct list_elem elem;    /* 有序sleepers中的节点。 */
};
static struct list sleepers;
static bool earlier_deadline(const struct list_elem*, const struct list_elem*, void*);
void timer_sleep(int64_t ticks);
```

waiter位于调用者内核栈，不额外分配堆内存；该栈在sleep期间不会释放。timer_init初始化全局队列。

### 算法

非正数直接返回。正数在关中断下取得当前tick，饱和加法计算截止tick、按deadline插入、sema_down。timer_interrupt每tick从队首移除所有到期项并up各自信号量，随后thread_tick进行时间片处理。没有以yield轮询时间。截止加法饱和避免大正数溢出后提前返回，长达INT64_MAX的睡眠并未实跑。

### 同步与成本

读tick、插入、进入阻塞的窗口都关中断，避免入队与睡眠之间丢失通知。中断只执行非阻塞up；sema_up在外部中断中用yield_on_return，实际切换在PIC应答后进行。插入O(n)，无到期检查O(1)，唤醒k项O(k)，每睡眠线程常数内核栈空间。

### 理由

有序队列使无到期的常见tick不遍历所有睡眠者。每线程独立通知和栈上节点便于论证生命周期；它增加线性插入开销，适用于此教学内核的小规模线程集合。短延迟的timer_mdelay/udelay/ndelay仍保留本来需要的忙等待语义。

## 严格优先级与捐赠

### 数据与接口

```c
/* struct thread新增字段，priority继续保存有效优先级。 */
int base_priority;
struct lock* waiting_lock;
struct list held_locks;
/* struct lock新增，链接到holder的held_locks。 */
struct list_elem held_elem;
/* 条件变量内部semaphore_elem新增等待者身份。 */
struct thread* thread;
bool thread_priority_less(const struct list_elem*, const struct list_elem*, void*);
void thread_refresh_priority(struct thread*);
void thread_preempt(void);
```

原fifo_ready_list同时作为严格优先级的就绪存储；不增加第二个同步易漂移的排序缓存。

### 算法

就绪、sema和CV唤醒时选择当前有效优先级最高项，同级取入队最早项。让出后排队尾，结合原四tick时间片实现同级轮转。unblock维持原“不立即抢占”契约；create和up完成原子更新后检查更高优先级就绪者，线程上下文立即yield，外部中断只请求返回时切换。同级不会因up额外让出，idle例外。

获取锁时登记waiting_lock和等待节点，沿holder的waiting_lock逐级提高有效优先级，直到无须提高。使用迭代传播，没有任意八层截断。实际取得锁后登记held_locks，重新计算max(base, 所持各锁等待者有效优先级)，因此剩余等待者也能捐赠给新holder。释放时先从held_locks删除该锁，再重算剩余捐赠并up；try_acquire成功也登记持有关系。thread_set_priority只修改base并重算，thread_get_priority返回有效值。

sema没有唯一owner，不做捐赠。CV的waiter直接保存等待线程身份，signal不依赖其私有sema.waiters已经有节点，从而覆盖释放monitor后、实际down前就收到signal的窗口。

### 同步与成本

单处理器内核中队列、持锁和优先级更新全部关中断；不在timer等外部中断中获取锁。等待链中的holder仍持有锁，waiter仍阻塞或正在获取，不能在对应持有/等待关系存续期间自行free TCB；退出清理先解除用户锁持有链接，线程TCB页交由原switch_tail收尾。

选择最高项O(r)或O(w)，捐赠传播O(等待链长)，重算O(仍持有锁的等待者总数)，新增存储O(线程数+锁数)。较O(1)优先级分桶实现，线性选择成本更高，但读取动态有效值，无需在每次捐赠变化时同时重排多个容器。原FIFO策略保持FIFO；fair/mlfqs没有纳入当前官方必做范围。

### 理由

从持有关系重算而不是释放时一律恢复base，可保留其他锁的捐赠；直接使用现有list_max保持同级稳定选择。优先级捐赠不解决用户或内核自身的循环等待，不能据此宣称无死锁。

## 用户同步与系统调用

### 数据与接口

```c
struct user_sync {
  struct list_elem elem;
  void* address;             /* 用户对象地址身份。 */
  bool is_lock;
  union {
    struct lock lock;
    struct semaphore sema;
  } object;
};
/* struct process新增注册表字段。 */
struct list user_sync;
struct lock user_sync_lock;
unsigned user_lock_count, user_sema_count;
bool process_user_sync(unsigned code, void* address, int value);
```

### 算法

lock_init/sema_init验证非NULL用户映射、可写存储、非负初值，并按地址和类型独立登记；每类最多256个。不同地址的同值未初始化字节不造成别名。重复初始化同地址同类型显式返回false；官网对此定义为undefined behavior。其余操作必须已登记；重复获取和非owner释放返回false，保留用户库原有exit(1)。get_tid返回真实当前TCB的TID。

### 同步与成本

私有注册表锁保护节点查询、分配登记和计数，取得稳定指针后释放，再执行可能阻塞的用户lock_acquire/sema_down。节点在进程运行期间不删除，最终所有线程脱离后统一free。因此一个线程down不阻止同进程其他线程查询并up；不同进程注册表互不串行。查询O(n)、每对象常数空间。用户锁本身可以跨系统调用持有，其用户定义顺序不由注册表锁管理。

### 理由

内核对象不放入不可信用户内存，不信任char值作为地址或索引。固定容量遵循用户库类型说明，初始化失败不破坏已有对象或消耗配额。实现没有提供对象销毁或futex式无内核往返快路径；这些不是当前任务要求。

## 用户线程与进程生命周期

### 数据与接口

```c
struct user_thread {
  struct list_elem elem;
  tid_t tid;
  struct thread* thread;
  struct semaphore done;
  bool joined, finished, detached;
  unsigned slot;
  void* stack;
};
/* struct process新增生命周期字段。 */
struct lock state_lock;
struct list threads;
struct user_thread main_state;
struct condition changed;
unsigned live_threads;
bool stack_slots[MAX_THREADS];
bool exiting;
struct thread* exit_owner;
int exit_rank;
pid_t pid;
struct child_status* parent_status;
/* struct thread新增到自己记录的引用。 */
struct user_thread* user_thread;
```

process.c另有临时pthread_launch，含PCB/记录及stub/function/argument，交由新线程复制后free。新增process_terminate、process_check_exit、detach_thread、finish_record、release_user_locks；实现原pthread_execute/join/exit/exit_main。沿用原MAX_THREADS=127和MAX_STACK_PAGES=2048。

### 算法

创建时在state_lock下分配记录、选择最低空闲槽、映射独立零页、增加live_threads，再创建内核线程；失败逐项撤销。每槽保留8MiB虚拟区间，仅映射一个用户页，不做自动栈增长。stub入口ESP为页顶减20，布局fake return、function和argument，满足ESP模16为12。新线程使用共享PCB并激活其页表。

join原子领取joined标记，仅允许同进程非自身且未被join的TID；释放锁后等待done。finished只代表join可完成，detached才代表不再使用共享资源。退出后未join的记录仍由PCB持有；已join且实际detach的worker记录可free，主记录嵌入PCB不会提前free。栈槽实际detach后即可复用，不必等待join。

主线程pthread_exit先完成main_state通知joiner，保留主栈，在changed条件变量等待其他线程。普通线程pthread_exit释放自己所持用户锁、解除栈映射并减少live_threads，清空TCB共享引用后退出。

任意exit/异常在锁下按等级更新退出码并选唯一exit_owner；完成所有join通知并广播changed。用户trap返回前检查取消，非owner线程协作detach。外部IRQ先完成PIC应答，再允许detach；检查/返回用户的窗口关中断，由IRET恢复用户IF，新线程首次进入用户态也做同样检查。owner等到live_threads只剩自身才销毁共享资源。

PCB独立保存PID和父进程状态引用，允许主TCB先退出、由worker最终通知父进程。子进程load成功后才将状态发布到children；wait在锁下领取并移除节点，释放锁后等待。文件表和共享file位置继续由原process_fs_lock串行保护。exec新进程仅一个主线程，fork保留单线程范围。

### 同步与成本

state_lock保护线程列表、槽、live计数、join领取和退出状态；changed的谓词检查与等待入队在同一锁下进行。等待load、进程退出、join、changed或用户同步时不跨等待持有state_lock/注册表锁。创建可能持state_lock调用页分配、thread_create；这些路径不反向等待用户锁。release_user_locks获取注册表锁只做释放，不在其内获取用户锁。内部锁不能防止应用自己按相反顺序获取用户锁。

执行到有限内核操作中的其他线程先完成，再在外层用户返回点脱离。全进程清理前等待其共享引用归零；线程脱离之后只执行不再访问PCB的锁收尾/TCB退出，实际TCB页仍在另一线程栈上free。页表不在其他线程活跃时销毁。

join/槽查找O(记录数/127)，取消通知O(记录数)，用户返回检查O(1)；空间为PCB固定槽表、每个未回收线程的状态、每个活跃线程的内核TCB/栈页和用户页及按需页表。保留8MiB稀疏虚拟间隔会增加页表页开销；没有把原OOM通过解释成最优内存利用率。全局FS锁限制文件操作并行度，私有state/注册表锁允许其他进程及不相干用户计算继续。

### 理由与已知限制

持久记录使join不依赖可能已释放的TCB。独立finished/detached状态避免取消时提前释放尚未启动线程的记录。条件广播取代首版共享计数通知，解决主线程pthread_exit与worker退出协调者相互消耗唤醒的问题，真实失败/修复见[pthread报告](CS162-threads-pthread-analysis.md)。

协作取消遵循官方“内核操作有限阻塞”简化，特别主动唤醒joiner。它不能取消无限等待外部输入或应用自身死锁，不承诺一般异步强杀能力；没有实现多线程fork、自动栈增长或SMP同步。当前公开测试和终审结果需与这些边界一起阅读。

最终源码`19ffa8ee545c773c2765abd951179d4e9378a83e`，六任务终审见[结果清单](CS162-threads-final-audit-results.json)与[公开交付报告](CS162-threads-delivery-report.md)。23个任务C/H文件使用原src/.clang-format及clang-format18.1.8的远端dry-run/Werror通过。
