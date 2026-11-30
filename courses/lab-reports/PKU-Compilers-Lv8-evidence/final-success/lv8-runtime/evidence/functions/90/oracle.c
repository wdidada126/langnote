#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9,int p10,int p11,int p12,int p13,int p14,int p15){int r=p0*2+p1*3+p2*2+p3*5+p4*1+p5*1+p6*2+p7*6+p8*4+p9*1+p10*5+p11*4+p12*6+p13*1+p14*4+p15*1;return r;}int main(){int saved=state+100;int v=f(bump(-8),bump(25),bump(-47),bump(1),bump(-31),bump(-39),bump(-23),bump(0),bump(0),bump(44),bump(9),bump(15),bump(-7),bump(-15),bump(15),bump(-10));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
