#include <stdio.h>
#define main compiled_main
int fact(int n){if(n<2)return 1;return n*fact(n-1);}int main(){return fact(7);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
