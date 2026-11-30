#include <stdio.h>
#define main compiled_main
int g;void bump(int n){g=g+n;return;}int main(){bump(4);bump(7);return g;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
