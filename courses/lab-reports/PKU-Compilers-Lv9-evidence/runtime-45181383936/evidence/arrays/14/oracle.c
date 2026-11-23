#include <stdio.h>
#define main compiled_main
int main(){int i=0,r=0;while(i<4){int a[8][9]={};a[0][0]=a[0][0]+1;r=r+a[0][0]+a[7][8];a[7][8]=99;i=i+1;}return r;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
