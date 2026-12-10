# Codeforces

I have my codeforces templates and solve problems here.
The `Cargo.toml` file is there just so that I can get
autocompletions n shi for rust in my IDE. `Cargo.lock`
and `target` are the result of `Cargo.toml` and rust-analyzer.

## HOW TO USE TEST AND SAVE SHELL SCRIPTS

### test.sh

```shell
./test.sh [rust|cpp|js]
```

and it runs your code against the contents of input.txt,
prints the output and also yanks it to output.txt.

### save.sh

```shell
./save.sh <problem_id> <rust|cpp|js> [...] [--force]
```

simple as that. and it then saves your current state of file(s)
to a folder named `<problem_id>` inside the `archive` folder.

It doesn't update your archive unless you specify the `--force`
flag.
