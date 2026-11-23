#include <stdio.h>
#define main compiled_main
int hits;int tick(){hits=hits+1;return 1;}int main(){int z=0,o=1;z&&tick();o||tick();o&&tick();z||tick();return hits;}
#undef main
int main(void){printf("%d\n",compiled_main());return 0;}
