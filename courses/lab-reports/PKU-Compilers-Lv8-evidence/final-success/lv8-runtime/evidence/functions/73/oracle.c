#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*6+p1*1+p2*5+p3*4+p4*4+p5*6+p6*6+p7*1+p8*5+p9*6+p10*2+p11*2+p12*5+p13*6+p14*4+p15*5;return r;}int main(){int saved=state+100;int v=f(bump(-21),bump(-5),bump(-7),bump(14),bump(47),bump(-3),bump(27),bump(-16),bump(-44),bump(33),bump(-17),bump(-31),bump(7),bump(-34),bump(18),bump(1));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
