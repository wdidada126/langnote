#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*5+p1*1+p2*6+p3*2+p4*1+p5*3+p6*1+p7*2+p8*5;return r;}int main(){int saved=state+100;int v=f(bump(-35),bump(-24),bump(-44),bump(17),bump(34),bump(-6),bump(-10),bump(-15),bump(-2));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
