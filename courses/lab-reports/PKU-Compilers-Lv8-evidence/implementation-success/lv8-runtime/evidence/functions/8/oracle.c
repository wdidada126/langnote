#include <stdio.h>
#define main compiled_main
int f(int x){return x*3;}int g(int x){return f(x)+f(x+1);}int main(){return f(2)+g(f(3))+f(g(4));}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
