#include <stdio.h>
#define main compiled_main
int depth;int main(){depth=depth+1;if(depth<5){int saved=main();return saved+depth;}return depth;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
