#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*4+p1*4+p2*6+p3*4+p4*1+p5*1+p6*5+p7*4+p8*5+p9*6;return r;}int main(){int saved=state+100;int v=f(bump(-5),bump(-8),bump(18),bump(-30),bump(-22),bump(37),bump(-43),bump(32),bump(6),bump(-20));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
