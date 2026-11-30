#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*2+p1*6+p2*4+p3*3+p4*3+p5*3+p6*2+p7*3+p8*6+p9*4;return r;}int main(){int saved=state+100;int v=f(bump(28),bump(32),bump(27),bump(1),bump(40),bump(-11),bump(-19),bump(-46),bump(-17),bump(-19));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
