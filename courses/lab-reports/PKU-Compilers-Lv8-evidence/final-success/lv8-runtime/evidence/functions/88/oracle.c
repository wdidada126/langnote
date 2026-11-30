#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*4+p1*6+p2*4+p3*6+p4*5+p5*2+p6*5+p7*2+p8*6+p9*1+p10*2+p11*1+p12*3+p13*2+p14*3+p15*6;return r;}int main(){int saved=state+100;int v=f(bump(-41),bump(-49),bump(41),bump(6),bump(10),bump(-49),bump(16),bump(-25),bump(35),bump(34),bump(46),bump(18),bump(-27),bump(-50),bump(29),bump(24));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
