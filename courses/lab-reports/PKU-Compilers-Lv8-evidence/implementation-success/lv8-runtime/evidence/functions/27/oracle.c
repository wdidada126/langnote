#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*2+p1*4+p2*2+p3*1+p4*6+p5*6+p6*4+p7*6+p8*4+p9*2;return r;}int main(){int saved=state+100;int v=f(bump(3),bump(49),bump(-17),bump(-21),bump(0),bump(2),bump(-43),bump(-2),bump(-36),bump(46));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
