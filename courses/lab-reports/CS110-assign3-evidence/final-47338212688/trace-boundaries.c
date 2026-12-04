#include <assert.h>
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <unistd.h>
static volatile sig_atomic_t seen = 0;
static void handler(int sig) { seen += sig == SIGUSR1 ? 1 : 2; }
int main(void) {
  signal(SIGUSR1, handler); signal(SIGTRAP, handler);
  raise(SIGUSR1); raise(SIGTRAP); assert(seen == 3);
  long page = sysconf(_SC_PAGESIZE);
  char *region = mmap(0, page * 2, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  assert(region != MAP_FAILED);
  assert(mprotect(region + page, page, PROT_NONE) == 0);
  char *name = region + page - 5; memcpy(name, "edge", 5);
  assert(syscall(SYS_openat, AT_FDCWD, name, O_RDONLY, 0) == -1 && errno == ENOENT);
  assert(syscall(SYS_openat, AT_FDCWD, (void *)1, O_RDONLY, 0) == -1 && errno == EFAULT);
  assert(munmap(region, page * 2) == 0);
  return 23;
}
