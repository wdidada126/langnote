#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*6+p1*2+p2*2+p3*6+p4*2+p5*2+p6*6+p7*3+p8*4+p9*2;return r;}int main(){int saved=state+100;int v=f(bump(28),bump(-26),bump(36),bump(-5),bump(14),bump(28),bump(7),bump(-32),bump(14),bump(4));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
