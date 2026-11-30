#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*4+p1*3+p2*6+p3*2+p4*6+p5*1+p6*6+p7*3;return r;}int main(){int saved=state+100;int v=f(bump(44),bump(-36),bump(6),bump(1),bump(-22),bump(49),bump(-29),bump(39));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
