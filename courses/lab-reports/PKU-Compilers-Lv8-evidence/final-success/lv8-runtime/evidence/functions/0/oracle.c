#include <stdio.h>
#define main compiled_main
int f(int x){return x+1;}int main(){return f(4)+f(6);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
