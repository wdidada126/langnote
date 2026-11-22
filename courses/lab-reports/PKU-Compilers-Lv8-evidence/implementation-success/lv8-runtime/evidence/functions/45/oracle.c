#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*5+p1*2+p2*6+p3*2+p4*5+p5*5+p6*3+p7*3;return r;}int main(){int saved=state+100;int v=f(bump(-45),bump(23),bump(-23),bump(-30),bump(4),bump(45),bump(37),bump(24));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
