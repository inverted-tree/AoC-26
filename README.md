<div align="center">
    <h1>Advent of Code 2026 🎄</h1>
    <p>This is the code I used to solve the 2026' AoC challenges.</p>
</div>

## Rules

### 1. Each challenge has to be solved in one of three programming languages.

These are **C**, **OCaml**, and **Bash**.

<div align="center">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/c/c-original.svg", height="32">
    &nbsp; &nbsp; &nbsp;
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/ocaml/ocaml-original.svg", height="32">
    &nbsp; &nbsp; &nbsp;
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/bash/bash-original.svg", height="32">
    <br>
</div>

The language for a particular day's challenge will be determined at random by throwing a dice, with the faces mod 3 corresponding to order in the list above.
Alternatively, if there is no dice to be found,
```bash
echo $(($RANDOM % 3))
```
will do the job as well.

### 2. No external dependencies may be used.

... which means im fucked if I suddenly have to parse JSON in pure Bash.
But that's life.
I guess.

### 3. No AI.

Otherwise, what would be the point of this.
I will use the [0WRX](https://0rwx.com/) framework to indicate the involvement of AI:

<div align="center">
    <br>
    <img src="https://raw.githubusercontent.com/NamtaoProductions/0rwx.com/refs/heads/main/static/AI-0-dark.svg" alt="AI0" width="32">
    <br>
</div>

This means none at all.
I guess I'll have to browse Stack Overflow again.

## Running the code

There is no requirement for compiling anything ahead of time; every solution is self-contained and directly executable.[^1]

---

<br>
<div align="center">
    <img src="https://upload.wikimedia.org/wikipedia/commons/6/62/PD-icon.svg" alt="Unlicense" width="32">
    <p align="left">
        Released under the <a href="https://unlicense.org/">Unlicense</a>. I have dedicated this software to the public domain. You are free to use, modify, distribute, and share this software for any purpose, without restriction.
    </p>
</div>
<br>

[^1]: Yes, even the **C** code.
