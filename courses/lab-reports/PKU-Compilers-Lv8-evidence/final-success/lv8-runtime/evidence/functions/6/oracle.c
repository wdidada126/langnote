#include <stdio.h>
#define main compiled_main
int g=5;int f(int g){g=g+3;return g;}int main(){int a=f(7);return a+g;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
