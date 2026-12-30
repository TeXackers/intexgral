# Benchmarking

The benchmarks compile three representative `\integral` forms 100 times each
with pdfLaTeX, XeLaTeX, and LuaLaTeX, comparing the saved and current package:

- `basic.tex`: a default integral;
- `options.tex`: explicit limits, variables, and Jacobian;
- `compact.tex`: compact syntax with spherical variables and Jacobian.

The fixtures use the `minimal` class and typeset each formula into a box that is
never shipped to a page. This avoids PDF generation, page layout, and most
output-backend work. pdfLaTeX and LuaLaTeX write DVI; XeLaTeX writes XDV, its
extended-DVI format.

Install [Hyperfine](https://github.com/sharkdp/hyperfine). At the end of a
release, with that release's sources checked out, save its generated package as
the reference:

```sh
./benchmarks/benchmark.sh save
```

Keep the saved reference unchanged while developing the next version. Run this
command whenever you want to compare the current sources against that release:

```sh
./benchmarks/benchmark.sh run
```

`save` regenerates the package and replaces `benchmarks/baseline/intexgral.sty`;
run it again only when you want to move the comparison point to a new release.
`run` regenerates the current package and writes one Markdown report containing
all 18 comparisons to `benchmarks/results.md`, replacing the previous report.
Temporary compiler files are removed when the run finishes.
