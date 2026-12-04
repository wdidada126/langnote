#include "thread-pool.h"
#include <atomic>
#include <cassert>
#include <chrono>
#include <fstream>
#include <set>
#include <stdexcept>
#include <string>
using namespace std;
int main() {
  bool rejected=false;try{ThreadPool zero(0);}catch(const invalid_argument&){rejected=true;}assert(rejected);
  vector<int> order;
  { ThreadPool fifo(1); for(int i=0;i<1000;i++)fifo.schedule([&,i]{order.push_back(i);});fifo.wait();fifo.wait(); }
  for(int i=0;i<1000;i++)assert(order[i]==i);
  atomic<int> drained(0);
  { ThreadPool p(3);for(int i=0;i<100;i++)p.schedule([&]{drained++;}); }
  assert(drained==100);
  set<thread::id> identities;
  mutex m;condition_variable cv;bool release=false;int started=0;atomic<bool> finished(false),entered(false);
  {
    ThreadPool pool(4);
    for(int i=0;i<4;i++)pool.schedule([&]{unique_lock<mutex> g(m);identities.insert(this_thread::get_id());started++;cv.notify_all();cv.wait(g,[&]{return release;});});
    {unique_lock<mutex> g(m);assert(cv.wait_for(g,chrono::seconds(5),[&]{return started==4;}));}
    thread waiter([&]{entered=true;pool.wait();finished=true;});
    while(!entered)this_thread::yield();
    this_thread::sleep_for(chrono::milliseconds(20));assert(!finished);
    {lock_guard<mutex> g(m);release=true;}cv.notify_all();waiter.join();assert(finished);
    vector<atomic<int>> hits(5000);for(auto& hit:hits)hit=0;
    auto producer=[&](int parity){for(int i=parity;i<5000;i+=2)pool.schedule([&,i]{hits[i]++;lock_guard<mutex>g(m);identities.insert(this_thread::get_id());});};
    thread a(producer,0),b(producer,1);a.join();b.join();pool.wait();
    for(auto& hit:hits)assert(hit==1);
    atomic<int> nested(0);
    pool.schedule([&]{for(int i=0;i<100;i++)pool.schedule([&]{nested++;});});pool.wait();assert(nested==100);
    pool.schedule([]{throw runtime_error("expected task failure");});bool caught=false;
    try{pool.wait();}catch(const runtime_error& e){caught=string(e.what())=="expected task failure";}assert(caught);
    pool.schedule([&]{nested++;});pool.wait();assert(nested==101);
    assert(identities.size()==4);
  }
  for(int i=0;i<30;i++){ThreadPool p(2);p.wait();}
  ofstream out("../assign6-results/pool-independent.json");
  out<<"{\"fifoTasks\":1000,\"producerTasks\":5000,\"workerIdentities\":"<<identities.size()<<",\"nestedTasks\":100,\"destructorTasks\":100,\"emptyLifecycles\":30,\"exceptionRecovery\":true,\"status\":\"passed\"}";
}
