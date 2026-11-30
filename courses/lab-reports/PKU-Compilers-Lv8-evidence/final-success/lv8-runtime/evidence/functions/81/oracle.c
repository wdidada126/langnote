#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*6+p1*1+p2*2+p3*1+p4*3+p5*6+p6*4+p7*3;return r;}int main(){int saved=state+100;int v=f(bump(-10),bump(38),bump(-12),bump(-29),bump(-49),bump(9),bump(-17),bump(-12));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
