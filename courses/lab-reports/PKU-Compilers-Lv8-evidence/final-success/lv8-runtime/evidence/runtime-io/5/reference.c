int getint(void);int getch(void);void putint(int);void putch(int);void starttime(void);void stoptime(void);
#define read __reference_function_0
#define twice __reference_function_1
int g;void read(){g=getint();}int twice(int x){return x*2;}int main(){read();putint(twice(g));putch(10);return 0;}