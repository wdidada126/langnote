#include <stdio.h>
#define main compiled_main
int f(int n){int r=0;while(n){n=n-1;if(n%2)continue;r=r+n;}return r;}int main(){return f(10);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
