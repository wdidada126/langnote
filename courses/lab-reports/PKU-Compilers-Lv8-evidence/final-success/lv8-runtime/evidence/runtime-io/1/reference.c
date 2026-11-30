int getint(void);int getch(void);void putint(int);void putch(int);void starttime(void);void stoptime(void);
int main(){int c=getch();while(c!=10&&c!=-1){putch(c);c=getch();}putch(10);return 0;}