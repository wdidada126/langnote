#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*3+p1*2+p2*1+p3*4+p4*5+p5*6+p6*1+p7*4+p8*4;return r;}int main(){int saved=state+100;int v=f(bump(-27),bump(-9),bump(13),bump(32),bump(25),bump(42),bump(-21),bump(2),bump(-22));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
