#include <stdio.h>
#define main compiled_main
int v0(int arg0){int entry=arg0+2;return entry;}int main(){return v0(8);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
