use std::io::{self, Read};

fn solve(input: &mut Scanner) {
  let a: i32 = input.next();
  let b: i32 = input.next();

  if a <= b {
    println!("-1");
    return;
  }

  println!("{}", b.min(a - b));
}

struct Scanner {
  tokens: Vec<String>,
  index: usize,
}

impl Scanner {
  fn new() -> Self {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();

    Self {
      tokens: input.split_whitespace().map(String::from).collect(),
      index: 0,
    }
  }

  fn next<T: std::str::FromStr>(&mut self) -> T
  where
    T::Err: std::fmt::Debug,
  {
    let value = self.tokens[self.index].parse().unwrap();
    self.index += 1;
    value
  }
}

fn main() {
  let mut scanner = Scanner::new();

  let mut t: usize = scanner.next();

  while t > 0 {
    solve(&mut scanner);

    t -= 1;
  }
}
