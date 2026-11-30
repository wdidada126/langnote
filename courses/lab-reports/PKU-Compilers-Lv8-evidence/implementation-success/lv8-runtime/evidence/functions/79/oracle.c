#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*1+p1*6+p2*4+p3*4+p4*2+p5*4+p6*4+p7*4;return r;}int main(){int saved=state+100;int v=f(bump(32),bump(1),bump(-46),bump(20),bump(36),bump(18),bump(4),bump(30));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
