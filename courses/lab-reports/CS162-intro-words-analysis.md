# CS162 HW0 Words 公开验证

最终398dc1aad95b90bc6574cebe5d362499ef7c4608与远端edidada/hw-intro-words一致，[run43590799869](https://github.com/edidada/cs162-homework/actions/runs/43590799869) completed/success。原Makefile构建及独立ASan/UBSan构建共304项CLI oracle检查通过；API null/分配失败/所有权/重复词/溢出检查通过。原wc_sort.o、word_count.h和Makefile保持。

依[官方词定义](https://cs162.org/static/hw/hw-intro/docs/counting-words/)单次流式扫描，字母连续段长度至少2才计词，转小写后合并频率，EOF也处理末词；stdin不seek/rewind，多文件累加。列表节点拥有字符串副本，排序比较先count再strcmp，排序后释放所有节点。读取/打开/关闭失败、分配失败和计数INT_MAX溢出返回错误；字符分类传unsigned char，避免高位字节触发未定义行为。64字符数组额外留NUL；超过声明最大词长时频率模式明确失败，不截成多个伪词。

独立oracle从字节输入以ASCII正则提取词，用Counter按(count,word)排序，并逐字节比较CLI输出。覆盖空输入/单字母/无换行EOF/大小写/标点数字/64长度/高位字节/NUL，60组固定seed随机文本，以及5份原Gutenberg语料。普通与sanitized两构建各遍历74份语料、两模式，合计296项；每构建再验证多文件和三种错误，共304项。API测试以链接器--wrap=malloc分别让节点分配和字符串分配失败，验证失败不挂接残缺节点且无泄漏，修改原输入字符串后列表仍保留副本，另验证重复累计和INT_MAX拒绝。

ASan/UBSan仅覆盖编译的源码，课程提供排序object没有重新插桩；不能声称完整内部路径已检测。未运行私有autograder。首版8728e38因文本替换把插入逻辑误放进初始化函数，已修复；4239112初步CLI通过，最终398dc1a加入API故障注入后通过，不以首版失败或上一版绿替代最终证据。

仅完成HW0 words公开编程范围，limits.c仍是0占位，地址空间/GDB/递归栈分析与书面回答未完成；[官方提交说明](https://cs162.org/static/hw/hw-intro/docs/submission/)也区分autograder与书面提交，不能称整个HW0或CS162完成。下一步按官方要求实现limits并取得远端实际rlimit/GDB证据，再HW1列表与多线程。加速器课程待验保持追账。本地不编译运行，无新增Python源文件，Ruby/Java跳过。
