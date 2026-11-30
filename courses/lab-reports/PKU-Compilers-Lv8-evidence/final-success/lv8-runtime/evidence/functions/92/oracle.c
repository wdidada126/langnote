#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*5+p1*1+p2*4+p3*5+p4*6+p5*6+p6*2+p7*4+p8*2+p9*2+p10*2+p11*3+p12*2+p13*1+p14*1+p15*3;return r;}int main(){int saved=state+100;int v=f(bump(-22),bump(-3),bump(-43),bump(-4),bump(8),bump(-1),bump(-24),bump(21),bump(17),bump(-37),bump(13),bump(23),bump(-8),bump(12),bump(47),bump(-21));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
