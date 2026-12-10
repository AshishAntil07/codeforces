const fs = require("fs");

const input = fs
  .readFileSync(0, "utf8")
  .trim()
  .split(/\s+/);
let idx = 0;

const next = () => input[idx++];
const nextInt = () => Number(next());
const nextBigInt = () => BigInt(next());

function solve() {
  const a = nextInt();
  const b = nextInt();

  if (a <= b) {
    console.log(-1);
    return;
  }

  console.log(Math.min(a - b, b));
}

function main() {
  let t = nextInt();

  while (t--) {
    solve();
  }
}

main();
