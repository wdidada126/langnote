#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*3+p1*3+p2*3+p3*4+p4*4+p5*4+p6*4+p7*3+p8*4+p9*5+p10*1+p11*4+p12*3+p13*3+p14*1+p15*5;return r;}int main(){int saved=state+100;int v=f(bump(48),bump(-13),bump(26),bump(37),bump(-2),bump(-26),bump(-23),bump(-28),bump(28),bump(1),bump(-37),bump(-1),bump(-30),bump(41),bump(24),bump(5));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
