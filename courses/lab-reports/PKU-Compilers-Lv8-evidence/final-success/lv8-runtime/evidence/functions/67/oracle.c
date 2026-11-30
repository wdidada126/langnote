#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*4+p1*6+p2*5+p3*3+p4*4+p5*1+p6*4+p7*6+p8*3;return r;}int main(){int saved=state+100;int v=f(bump(-32),bump(47),bump(-20),bump(34),bump(24),bump(47),bump(27),bump(35),bump(23));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
