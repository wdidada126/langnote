#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7){int r=p0*4+p1*3+p2*1+p3*6+p4*3+p5*3+p6*4+p7*1;return r;}int main(){int saved=state+100;int v=f(bump(44),bump(-39),bump(-41),bump(50),bump(-39),bump(-9),bump(-37),bump(32));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
