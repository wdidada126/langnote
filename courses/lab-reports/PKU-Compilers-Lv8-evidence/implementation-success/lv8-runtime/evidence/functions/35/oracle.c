#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*2+p1*2+p2*6+p3*5+p4*2+p5*2+p6*2+p7*2+p8*4+p9*5+p10*1+p11*3+p12*1+p13*5+p14*4+p15*1;return r;}int main(){int saved=state+100;int v=f(bump(-19),bump(11),bump(19),bump(38),bump(-41),bump(-24),bump(44),bump(28),bump(49),bump(29),bump(9),bump(-46),bump(-41),bump(46),bump(5),bump(-8));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
