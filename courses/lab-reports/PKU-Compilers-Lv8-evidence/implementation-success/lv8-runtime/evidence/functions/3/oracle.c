#include <stdio.h>
#define main compiled_main
int fib(int n){if(n<2)return n;return fib(n-1)+fib(n-2);}int main(){return fib(12);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
