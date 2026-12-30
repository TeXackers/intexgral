#!/usr/bin/env bash
set -euo pipefail

root_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
benchmark_dir="$root_dir/benchmarks"
work_root="$benchmark_dir/.work"
baseline_sty="$benchmark_dir/baseline/intexgral.sty"
current_sty="$root_dir/package/intexgral.sty"

usage() {
   printf 'Usage: %s save|run\n' "$0" >&2
   exit 2
}

[[ $# -eq 1 ]] || usage

case "$1" in
   save)
      (cd "$root_dir" && l3build unpack)
      mkdir -p "$(dirname "$baseline_sty")"
      cp -- "$current_sty" "$baseline_sty"
      printf 'Saved reference package: %s\n' "$baseline_sty"
      ;;
   run)
      if [[ ! -f "$baseline_sty" ]]; then
         printf 'No reference package found. Save one first with: %s save\n' "$0" >&2
         exit 1
      fi
      for executable in hyperfine l3build pdflatex xelatex lualatex; do
         if ! command -v "$executable" >/dev/null; then
            printf '%s is required to run the benchmarks.\n' "$executable" >&2
            exit 1
         fi
      done

      (cd "$root_dir" && l3build unpack)
      mkdir -p "$work_root"
      work_dir=$(mktemp -d "$work_root/run.XXXXXX")
      trap 'rm -rf -- "$work_dir"' EXIT
      mkdir -p "$work_dir/saved" "$work_dir/current"
      cp -- "$baseline_sty" "$work_dir/saved/intexgral.sty"
      cp -- "$current_sty" "$work_dir/current/intexgral.sty"

      quote() {
         printf '%q' "$1"
      }

      report="$benchmark_dir/results.md"
      benchmark_table="$work_dir/table.md"
      printf '# intexgral benchmark results\n\nTimes compare the saved package with the current sources.\n' > "$report"
      for engine in pdflatex xelatex lualatex; do
         case "$engine" in
            pdflatex) engine_flags=-output-format=dvi ;;
            xelatex) engine_flags=-no-pdf ;;
            lualatex) engine_flags=--output-format=dvi ;;
         esac
         for case_name in basic options compact; do
            tex_file="$benchmark_dir/$case_name.tex"
            commands=()
            for version in saved current; do
               output_dir="$work_dir/output/$version/$engine/$case_name"
               mkdir -p "$output_dir"
               command="cd $(quote "$output_dir") && TEXINPUTS=$(quote "$work_dir/$version:") $(quote "$engine") $engine_flags -interaction=batchmode -halt-on-error -no-shell-escape $(quote "$tex_file") >/dev/null"
               commands+=(--command-name "$version" "$command")
            done

            hyperfine --warmup 2 --runs 10 --export-markdown "$benchmark_table" "${commands[@]}"
            printf '\n## %s / %s\n\n' "$engine" "$case_name" >> "$report"
            cat "$benchmark_table" >> "$report"
            printf '\n' >> "$report"
         done
      done

      if find "$work_dir" -type f -name '*.pdf' -print -quit | grep -q .; then
         printf 'Unexpected PDF output was generated.\n' >&2
         exit 1
      fi
      printf 'Saved all benchmark results to %s\n' "$report"
      ;;
   *)
      usage
      ;;
esac
