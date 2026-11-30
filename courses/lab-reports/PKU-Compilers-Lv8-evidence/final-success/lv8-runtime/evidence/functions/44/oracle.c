#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*2+p1*5+p2*2+p3*2+p4*6+p5*3+p6*4+p7*4+p8*2+p9*6+p10*1+p11*3+p12*2+p13*2+p14*5+p15*6;return r;}int main(){int saved=state+100;int v=f(bump(36),bump(14),bump(-1),bump(-40),bump(41),bump(1),bump(18),bump(17),bump(-2),bump(-16),bump(34),bump(9),bump(34),bump(-44),bump(-24),bump(-26));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
