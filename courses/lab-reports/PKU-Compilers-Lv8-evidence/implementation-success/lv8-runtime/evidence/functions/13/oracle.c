#include <stdio.h>
#define main compiled_main
int __sysy_global_0(){return 4;}int g=7;int main(){return g+__sysy_global_0();}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
