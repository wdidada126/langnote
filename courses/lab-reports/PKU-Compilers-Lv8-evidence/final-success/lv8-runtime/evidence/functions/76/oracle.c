#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*4+p1*6+p2*5+p3*2+p4*3+p5*2+p6*2+p7*4;return r;}int main(){int saved=state+100;int v=f(bump(9),bump(19),bump(-49),bump(-19),bump(12),bump(-29),bump(-23),bump(31));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
