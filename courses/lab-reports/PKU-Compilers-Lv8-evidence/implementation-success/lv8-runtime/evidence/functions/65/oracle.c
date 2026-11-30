#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*4+p1*4+p2*2+p3*2+p4*1+p5*5+p6*6+p7*1+p8*5+p9*5+p10*1+p11*3+p12*2+p13*4+p14*3+p15*3;return r;}int main(){int saved=state+100;int v=f(bump(22),bump(38),bump(-7),bump(-12),bump(48),bump(-26),bump(-44),bump(-11),bump(-42),bump(4),bump(35),bump(16),bump(50),bump(-4),bump(15),bump(-31));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
