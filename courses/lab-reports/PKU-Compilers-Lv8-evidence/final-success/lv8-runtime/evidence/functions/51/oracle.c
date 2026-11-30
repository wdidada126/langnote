#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*1+p1*3+p2*6+p3*4+p4*3+p5*4+p6*2+p7*6+p8*3+p9*2+p10*4+p11*1+p12*3+p13*4+p14*3+p15*1;return r;}int main(){int saved=state+100;int v=f(bump(-10),bump(26),bump(-30),bump(0),bump(43),bump(14),bump(18),bump(2),bump(21),bump(-13),bump(-49),bump(-25),bump(-45),bump(9),bump(18),bump(32));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
