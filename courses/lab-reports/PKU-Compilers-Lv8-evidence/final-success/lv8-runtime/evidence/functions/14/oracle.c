#include <stdio.h>
#define main compiled_main
int g=1;void f(){if(g)return;g=4;}int main(){f();return g;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
