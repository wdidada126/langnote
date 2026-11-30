#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*2+p1*4+p2*5+p3*1+p4*3+p5*6+p6*4+p7*2+p8*3+p9*6+p10*5+p11*5+p12*6+p13*4+p14*3+p15*1;return r;}int main(){int saved=state+100;int v=f(bump(-7),bump(49),bump(39),bump(25),bump(38),bump(-22),bump(22),bump(-45),bump(-19),bump(50),bump(-29),bump(-5),bump(40),bump(40),bump(41),bump(30));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
