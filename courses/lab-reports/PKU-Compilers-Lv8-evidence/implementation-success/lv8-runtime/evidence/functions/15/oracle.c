#include <stdio.h>
#define main compiled_main
int f(int x){if(x)return x;else return 9;}int main(){return f(0)+f(8);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
