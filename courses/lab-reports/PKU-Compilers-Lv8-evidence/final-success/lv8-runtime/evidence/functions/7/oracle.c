#include <stdio.h>
#define main compiled_main
int f(int x){x=x+100;return x;}int main(){int x=3;int y=f(x);return x+y;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
