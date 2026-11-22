#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*1+p1*6+p2*6+p3*1+p4*3+p5*1+p6*6+p7*1+p8*4;return r;}int main(){int saved=state+100;int v=f(bump(-7),bump(2),bump(-14),bump(15),bump(40),bump(39),bump(-18),bump(9),bump(-40));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
