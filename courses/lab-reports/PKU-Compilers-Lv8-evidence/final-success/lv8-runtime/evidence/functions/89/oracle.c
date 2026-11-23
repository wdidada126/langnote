#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*3+p1*1+p2*5+p3*4+p4*1+p5*3+p6*3+p7*1;return r;}int main(){int saved=state+100;int v=f(bump(26),bump(49),bump(27),bump(10),bump(-22),bump(-29),bump(-48),bump(45));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
