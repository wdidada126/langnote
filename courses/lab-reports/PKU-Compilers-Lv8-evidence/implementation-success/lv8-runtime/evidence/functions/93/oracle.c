#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*5+p1*1+p2*3+p3*4+p4*1+p5*6+p6*1+p7*4+p8*5+p9*5;return r;}int main(){int saved=state+100;int v=f(bump(-3),bump(-6),bump(12),bump(22),bump(15),bump(16),bump(-27),bump(11),bump(27),bump(-5));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
