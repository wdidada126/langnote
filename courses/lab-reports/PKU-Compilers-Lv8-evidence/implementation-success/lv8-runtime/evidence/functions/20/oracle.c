#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*2+p1*6+p2*5+p3*1+p4*4+p5*2+p6*1+p7*4+p8*1+p9*2+p10*1+p11*1+p12*3+p13*1+p14*4+p15*4;return r;}int main(){int saved=state+100;int v=f(bump(-20),bump(-25),bump(12),bump(-25),bump(34),bump(-19),bump(1),bump(-8),bump(-17),bump(50),bump(27),bump(-11),bump(-16),bump(-48),bump(-10),bump(-8));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
