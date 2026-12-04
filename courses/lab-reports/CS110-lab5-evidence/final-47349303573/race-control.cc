#include <thread>
volatile int value=0;
void write(){for(int i=0;i<10000;++i)value=i;}
int main(){std::thread a(write),b(write);a.join();b.join();}
