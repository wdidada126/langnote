int getint(void);int getch(void);void putint(int);void putch(int);void starttime(void);void stoptime(void);
#define emit __reference_function_0
void emit(int n){if(n){putint(n);putch(32);emit(n-1);}}int main(){emit(4);putch(10);return 0;}