#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*2+p1*6+p2*3+p3*6+p4*1+p5*5+p6*4+p7*3+p8*3+p9*2;return r;}int main(){int saved=state+100;int v=f(bump(-15),bump(-22),bump(14),bump(-38),bump(48),bump(-12),bump(-28),bump(24),bump(-49),bump(-43));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
