#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*4+p1*4+p2*5+p3*6+p4*6+p5*6+p6*2+p7*4+p8*6+p9*1+p10*2+p11*3+p12*6+p13*1+p14*6+p15*4;return r;}int main(){int saved=state+100;int v=f(bump(17),bump(-20),bump(-7),bump(-30),bump(41),bump(39),bump(31),bump(-13),bump(-18),bump(16),bump(-8),bump(1),bump(-27),bump(19),bump(5),bump(-11));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
