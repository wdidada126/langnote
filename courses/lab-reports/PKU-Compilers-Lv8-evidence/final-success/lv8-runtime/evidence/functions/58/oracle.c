#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*5+p1*6+p2*1+p3*3+p4*6+p5*1+p6*4+p7*4;return r;}int main(){int saved=state+100;int v=f(bump(-49),bump(14),bump(-28),bump(15),bump(12),bump(-37),bump(-29),bump(42));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
