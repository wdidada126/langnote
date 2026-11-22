#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*5+p1*6+p2*5+p3*1+p4*3+p5*4+p6*3+p7*1+p8*6+p9*5;return r;}int main(){int saved=state+100;int v=f(bump(36),bump(14),bump(-19),bump(35),bump(18),bump(-21),bump(17),bump(30),bump(11),bump(40));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
