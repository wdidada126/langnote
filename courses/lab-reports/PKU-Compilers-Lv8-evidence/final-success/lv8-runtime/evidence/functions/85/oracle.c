#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*1+p1*3+p2*6+p3*4+p4*2+p5*3+p6*3+p7*4+p8*5+p9*1+p10*1+p11*1+p12*6+p13*1+p14*1+p15*4;return r;}int main(){int saved=state+100;int v=f(bump(-14),bump(20),bump(48),bump(19),bump(5),bump(-3),bump(20),bump(-24),bump(16),bump(-27),bump(-47),bump(6),bump(-47),bump(-27),bump(33),bump(46));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
