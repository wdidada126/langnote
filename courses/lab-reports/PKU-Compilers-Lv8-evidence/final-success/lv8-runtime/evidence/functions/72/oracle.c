#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*4+p1*1+p2*6+p3*5+p4*3+p5*2+p6*6+p7*3+p8*3;return r;}int main(){int saved=state+100;int v=f(bump(49),bump(-23),bump(36),bump(-41),bump(-2),bump(48),bump(-35),bump(15),bump(28));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
