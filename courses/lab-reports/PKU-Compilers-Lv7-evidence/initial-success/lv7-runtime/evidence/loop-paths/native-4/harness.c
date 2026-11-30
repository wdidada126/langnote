#include <stdio.h>
static int count;void rhs_tick(void){++count;}extern int compiled_main(void);int main(void){int v=compiled_main();printf("%d %d\n",v,count);return 0;}
