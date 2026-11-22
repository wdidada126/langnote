#include <stdio.h>
#define main compiled_main
int f(int a,int b,int c,int d,int e,int f,int g,int h,int i,int j){return a+2*b+3*c+4*d+5*e+6*f+7*g+8*h+9*i+10*j;}int main(){return f(1,2,3,4,5,6,7,8,9,10);}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
