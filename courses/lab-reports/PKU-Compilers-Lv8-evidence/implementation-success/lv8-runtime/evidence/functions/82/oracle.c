#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*1+p1*6+p2*2+p3*2+p4*6+p5*4+p6*6+p7*4+p8*1;return r;}int main(){int saved=state+100;int v=f(bump(-50),bump(37),bump(-10),bump(44),bump(-44),bump(1),bump(-1),bump(-13),bump(-47));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
