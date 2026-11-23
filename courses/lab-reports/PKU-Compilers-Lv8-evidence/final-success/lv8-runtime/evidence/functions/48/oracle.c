#include <stdio.h>
#define main compiled_main
int state=0;int bump(int x){state=state+1;return x;}int f(int p0,int p1,int p2,int p3,int p4,int p5,int p6,int p7,int p8,int p9){int r=p0*1+p1*2+p2*4+p3*3+p4*2+p5*1+p6*3+p7*2+p8*1+p9*5;return r;}int main(){int saved=state+100;int v=f(bump(-37),bump(-46),bump(49),bump(-30),bump(39),bump(9),bump(1),bump(12),bump(45),bump(-18));return saved+v+state;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
