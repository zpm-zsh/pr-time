#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-time

run_hooks
assert_match '^ [0-9]{2}:[0-9]{2}:[0-9]{2}$' "$(plain "$pr_time")" 'default format shows HH:MM:SS after one space'

PR_TIME_FORMAT='%D{%Y}'
run_hooks
assert_match '^ [0-9]{4}$' "$(plain "$pr_time")" 'PR_TIME_FORMAT set after load takes effect'

harness_finish
