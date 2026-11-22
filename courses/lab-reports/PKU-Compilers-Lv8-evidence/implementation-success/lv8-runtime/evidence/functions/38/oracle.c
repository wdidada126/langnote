#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*6+p1*4+p2*1+p3*1+p4*6+p5*3+p6*5+p7*1+p8*4+p9*1;return r;}int main(){int saved=state+100;int v=f(bump(-7),bump(25),bump(-28),bump(-47),bump(30),bump(-23),bump(-47),bump(-24),bump(-45),bump(40));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
