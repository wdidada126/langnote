#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*1+p1*6+p2*6+p3*5+p4*4+p5*2+p6*1+p7*4+p8*4;return r;}int main(){int saved=state+100;int v=f(bump(-31),bump(22),bump(14),bump(-43),bump(8),bump(39),bump(25),bump(18),bump(22));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
