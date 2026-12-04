#include "imdb.h"
#include <iostream>
#include <sstream>
#include <string>
using namespace std;
string hex(const string& value) {
  const char *digits="0123456789abcdef"; string result;
  for(unsigned char c:value){result+=digits[c>>4];result+=digits[c&15];}
  return result;
}
int main(int argc,char **argv) {
  if(argc!=2)return 1; imdb db(argv[1]);
  if(!db.good())return 2;
  string line;
  while(getline(cin,line)) {
    if(line.substr(0,2)=="A\t") {
      vector<film> items{{"stale",1900}};bool found=db.getCredits(line.substr(2),items);
      cout<<found<<'\t'<<items.size();
      for(const auto& item:items)cout<<'\t'<<hex(item.title)<<'\t'<<item.year;
    } else {
      size_t tab=line.find('\t',2);film key{line.substr(tab+1),stoi(line.substr(2,tab-2))};
      vector<string> items{"stale"};bool found=db.getCast(key,items);
      cout<<found<<'\t'<<items.size();
      for(const auto& item:items)cout<<'\t'<<hex(item);
    }
    cout<<'\n';
  }
}
