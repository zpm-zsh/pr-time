#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_TIME_FORMAT:='%D{%H:%M:%S}'}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_time=''

# The format is a prompt escape, so the time is evaluated when the prompt is drawn, without a fork.
function _pr_time() {
  pr_time=" %{${c[base2]}%}$PR_TIME_FORMAT%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_time
_pr_time
