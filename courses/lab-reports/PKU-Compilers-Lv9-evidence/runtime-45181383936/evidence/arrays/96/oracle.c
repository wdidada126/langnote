#include <stdio.h>
#define main compiled_main
int main(){int a[2048]={};int i=0,r=0;while(i<2048){r=r+a[i];i=i+1;}i=0;while(i<2048){a[i]=i%31;r=r+a[i];i=i+1;}return r+a[2047];}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
