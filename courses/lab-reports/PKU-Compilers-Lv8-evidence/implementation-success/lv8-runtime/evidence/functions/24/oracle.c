#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0){int r=p0*5;return r;}int main(){int saved=state+100;int v=f(bump(-23));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
