
#include <bits/stdc++.h>
using namespace std;

using ll = long long;
using ull = unsigned long long;
using ld = long double;

#define all(x) (x).begin(), (x).end()
#define sz(x) ((int)(x).size())
#define pb push_back
#define endl '\n'

int area(pair<int, int> c1, pair<int, int> c2, pair<int, int> c3) {
  return abs(c1.first * (c2.second - c3.second) +
             c2.first * (c3.second - c1.second) +
             c3.first * (c1.second - c2.second));
}

pair<int, pair<int,int>> getFarthest(pair<int, int> c, pair<int, int> a,
                           pair<int, int> b) {
  int aarea = area(a, b, {c.first+1, c.second}),
      barea = area(a, b, {c.first-1, c.second}),
      carea = area(a, b, {c.first, c.second+1}),
      darea = area(a, b, {c.first, c.second-1});

  if (aarea >= barea && aarea >= carea && aarea >= darea) {
    return {aarea, {c.first+1, c.second}};
  }
  if (barea >= aarea && barea >= carea && barea >= darea) {
    return {barea, {c.first-1, c.second}};
  }
  if (carea >= barea && carea >= aarea && carea >= darea) {
    return {carea, {c.first, c.second+1}};
  }
  if (darea >= barea && darea >= carea && darea >= aarea) {
    return {darea, {c.first, c.second-1}};
  }

  return {area(a, b, c), c};
}

void solve() {
  int n;
  cin >> n;

  pair<int, int> c1 = {0, 0}, c2 = {0, 0}, c3 = {0, 0};

  while (n > 0) {
    auto [aarea, fc1] = getFarthest(c1, c2, c3);
    auto [barea, fc2] = getFarthest(c2, c1, c3);
    auto [carea, fc3] = getFarthest(c3, c1, c2);

    if(aarea >= barea && aarea >= carea) {
      c1 = fc1;
    } else if (barea >= aarea && barea >= carea) {
      c2 = fc2;
    } else if (carea >= aarea && carea >= barea) {
      c3 = fc3;
    }
    
    n--;
  }

  cout << area(c1, c2, c3) << endl;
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
