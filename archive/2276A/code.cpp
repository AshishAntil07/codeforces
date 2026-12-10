
#include <bits/stdc++.h>
using namespace std;

using ll = long long;
using ull = unsigned long long;
using ld = long double;

#define all(x) (x).begin(), (x).end()
#define sz(x) ((int)(x).size())
#define pb push_back
#define endl '\n'

void solve() {
  int a;
  cin >> a;
  int b;
  cin >> b;

  if(a <= b) {
    cout << "-1" << endl;
    return;
  }

  cout << min(a - b, b) << endl;
}

int main() {
  ios_base::sync_with_stdio(false);
  cin.tie(nullptr);

  int t;
  cin >> t;

  while (t--) {
     solve();
  }

  return 0;
}
