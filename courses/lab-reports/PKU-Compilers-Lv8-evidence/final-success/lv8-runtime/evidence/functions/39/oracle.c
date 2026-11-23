#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*3+p1*5+p2*6+p3*1+p4*6+p5*6+p6*6+p7*2+p8*5+p9*6;return r;}int main(){int saved=state+100;int v=f(bump(-36),bump(-17),bump(-47),bump(20),bump(0),bump(-39),bump(-17),bump(-39),bump(4),bump(-25));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
