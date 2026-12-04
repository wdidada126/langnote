#include "event-barrier.h"
#include <atomic>
#include <cassert>
#include <chrono>
#include <condition_variable>
#include <future>
#include <iostream>
#include <mutex>
#include <stdexcept>
#include <thread>
#include <vector>
using namespace std;
using namespace chrono;
struct Monitor {
  mutex lock; condition_variable changed;
  int approaching=0,crossed=0,pastStarted=0,pastReturned=0;
  void advance(int& value){lock_guard<mutex> g(lock);++value;changed.notify_all();}
  void await(int& value,int goal){unique_lock<mutex> g(lock);assert(changed.wait_for(g,seconds(10),[&]{return value==goal;}));}
  int read(int& value){lock_guard<mutex> g(lock);return value;}
};
int main() {
  EventBarrier b; Monitor m;
  // An event with no registered consumers must complete, leaving it closed.
  for(int i=0;i<1000;++i)b.lift();
  bool rejected=false;try{b.past();}catch(const logic_error&){rejected=true;}assert(rejected);
  vector<bool> allow(7,false); vector<thread> consumers;
  auto consumer=[&](int i){
    m.advance(m.approaching); b.wait(); m.advance(m.crossed);
    {unique_lock<mutex> g(m.lock);m.changed.wait(g,[&]{return allow[i];});}
    m.advance(m.pastStarted);
    b.past();m.advance(m.pastReturned);
  };
  for(int i=0;i<6;++i)consumers.emplace_back(consumer,i);
  m.await(m.approaching,6);this_thread::sleep_for(milliseconds(100));
  assert(m.read(m.crossed)==0);
  int lifted=0;thread producer([&]{b.lift();m.advance(lifted);});
  m.await(m.crossed,6);assert(!m.read(lifted));
  // This consumer joins while the event is open and must not wait for a new lift.
  consumers.emplace_back(consumer,6);m.await(m.crossed,7);assert(!m.read(lifted));
  {lock_guard<mutex> g(m.lock);for(int i=0;i<6;++i)allow[i]=true;m.changed.notify_all();}
  m.await(m.pastStarted,6);this_thread::sleep_for(milliseconds(100));
  assert(m.read(m.pastReturned)==0 && !m.read(lifted));
  {lock_guard<mutex> g(m.lock);allow[6]=true;m.changed.notify_all();}
  for(auto& t:consumers)t.join();producer.join();
  assert(lifted && m.read(m.pastReturned)==7);
  // 1000 back-to-back events. Consumers may re-enter the following wait
  // before the producer or their old peers have resumed from the prior one.
  const int rounds=1000,n=8;
  EventBarrier repeated;mutex lock;condition_variable cv;
  vector<int> entered(rounds),crossed(rounds),done(rounds);
  vector<thread> workers;
  for(int id=0;id<n;++id)workers.emplace_back([&,id]{
    for(int r=0;r<rounds;++r){
      {lock_guard<mutex> g(lock);++entered[r];cv.notify_all();}
      repeated.wait();
      {unique_lock<mutex> g(lock);++crossed[r];cv.notify_all();cv.wait(g,[&]{return crossed[r]==n;});}
      if((r+id)%11==0)this_thread::yield();
      repeated.past();
      {lock_guard<mutex> g(lock);++done[r];cv.notify_all();}
    }
  });
  for(int r=0;r<rounds;++r){
    {unique_lock<mutex> g(lock);assert(cv.wait_for(g,seconds(10),[&]{return entered[r]==n;}));}
    repeated.lift();
    {lock_guard<mutex> g(lock);assert(crossed[r]==n);}
  }
  for(auto& t:workers)t.join();
  for(int r=0;r<rounds;++r)assert(entered[r]==n && crossed[r]==n && done[r]==n);
  // Concurrent empty lifts must serialize and finish without leaving an event open.
  EventBarrier empty;workers.clear();
  for(int i=0;i<4;++i)workers.emplace_back([&]{for(int r=0;r<1000;++r)empty.lift();});
  for(auto& t:workers)t.join();
  cout<<"{\"status\":\"passed\",\"emptyLifts\":5000,\"lateConsumers\":1,\"blockedPastConsumers\":6,\"rounds\":1000,\"crossings\":8000}"<<endl;
}
