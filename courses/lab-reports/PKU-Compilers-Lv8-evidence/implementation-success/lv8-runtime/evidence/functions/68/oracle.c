#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*2+p1*5+p2*1+p3*1+p4*2+p5*2+p6*4+p7*6+p8*4+p9*5+p10*3+p11*3+p12*3+p13*5+p14*3+p15*5;return r;}int main(){int saved=state+100;int v=f(bump(28),bump(24),bump(37),bump(-32),bump(4),bump(-8),bump(-15),bump(15),bump(-37),bump(19),bump(-29),bump(-29),bump(5),bump(-48),bump(37),bump(43));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
