#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*5+p1*3+p2*3+p3*2+p4*3+p5*6+p6*1+p7*2;return r;}int main(){int saved=state+100;int v=f(bump(-6),bump(-14),bump(-19),bump(-21),bump(28),bump(10),bump(5),bump(20));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
