#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8){int r=p0*5+p1*5+p2*3+p3*5+p4*5+p5*6+p6*5+p7*4+p8*6;return r;}int main(){int saved=state+100;int v=f(bump(46),bump(-32),bump(-2),bump(-20),bump(-34),bump(7),bump(25),bump(10),bump(4));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
