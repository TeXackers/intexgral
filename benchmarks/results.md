# intexgral benchmark results

Times compare the saved package with the current sources.

## pdflatex / basic

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 432.4 ± 25.6 | 409.2 | 489.5 | 1.00 |
| `current` | 437.0 ± 12.8 | 410.3 | 452.7 | 1.01 ± 0.07 |


## pdflatex / options

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 531.2 ± 10.0 | 521.0 | 550.7 | 1.00 |
| `current` | 542.6 ± 29.2 | 515.0 | 611.3 | 1.02 ± 0.06 |


## pdflatex / compact

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 713.1 ± 48.6 | 681.7 | 844.7 | 1.00 |
| `current` | 729.6 ± 28.6 | 697.8 | 780.2 | 1.02 ± 0.08 |


## xelatex / basic

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 552.3 ± 22.9 | 521.2 | 588.4 | 1.02 ± 0.06 |
| `current` | 539.5 ± 22.5 | 511.3 | 583.1 | 1.00 |


## xelatex / options

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 640.1 ± 18.8 | 604.6 | 667.8 | 1.00 |
| `current` | 652.9 ± 17.0 | 636.3 | 696.8 | 1.02 ± 0.04 |


## xelatex / compact

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 806.9 ± 32.1 | 771.7 | 884.5 | 1.00 |
| `current` | 823.1 ± 14.8 | 805.3 | 852.2 | 1.02 ± 0.04 |


## lualatex / basic

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 963.0 ± 91.2 | 818.3 | 1112.0 | 1.17 ± 0.12 |
| `current` | 823.9 ± 34.3 | 777.2 | 872.8 | 1.00 |


## lualatex / options

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 979.5 ± 54.7 | 905.3 | 1106.8 | 1.00 |
| `current` | 1007.8 ± 73.0 | 937.4 | 1175.9 | 1.03 ± 0.09 |


## lualatex / compact

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `saved` | 1.177 ± 0.050 | 1.109 | 1.297 | 1.00 |
| `current` | 1.309 ± 0.168 | 1.126 | 1.603 | 1.11 ± 0.15 |

