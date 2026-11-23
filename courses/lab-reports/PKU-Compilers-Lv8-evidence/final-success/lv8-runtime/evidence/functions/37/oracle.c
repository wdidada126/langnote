#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*4+p1*3+p2*4+p3*1+p4*5+p5*2+p6*5+p7*4+p8*6+p9*5+p10*1+p11*1+p12*5+p13*6+p14*6+p15*4;return r;}int main(){int saved=state+100;int v=f(bump(6),bump(43),bump(-15),bump(7),bump(37),bump(2),bump(43),bump(-49),bump(12),bump(-23),bump(44),bump(22),bump(-5),bump(35),bump(1),bump(-19));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
