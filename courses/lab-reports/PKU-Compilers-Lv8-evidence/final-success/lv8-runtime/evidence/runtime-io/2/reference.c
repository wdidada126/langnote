int getint(void);int getch(void);void putint(int);void putch(int);void starttime(void);void stoptime(void);
#define side __reference_function_0
int side(int x){putint(x);putch(32);return x;}int main(){int z=0,o=1;z&&side(1);o||side(2);o&&side(3);z||side(4);putch(10);return 0;}