#include <stdio.h>
#define main compiled_main
void noop(){}int main(){noop();return 123456789;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
