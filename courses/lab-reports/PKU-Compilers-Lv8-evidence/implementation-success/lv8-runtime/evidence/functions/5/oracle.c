#include <stdio.h>
#define main compiled_main
const int a=3,b=a*7;int g=b,z;int f(int x){g=g+x;return g;}int main(){int q=f(4);q=q+f(5);return q+z;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
