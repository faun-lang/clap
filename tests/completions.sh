#!/usr/bin/env bash
# Loads the completion script of examples/commands.fn in bash, and compares what
# it completes with what it should. Bash passes `--priority=h` to the script as
# three words.
set -euo pipefail
cd "$(dirname "$0")/.."

script=$(faun run examples/commands.fn -- completions bash)
# As in a shell that people type in, a command that fails does not end it.
set +eu
eval "$script"

complete_words() {
  COMP_WORDS=("$@") COMP_CWORD=$(($# - 1))
  _complete_tasks
  echo "${COMPREPLY[*]}"
}

diff <(
  complete_words tasks ''
  complete_words tasks add --p
  complete_words tasks --file list add -p ''
  complete_words tasks add --priority = h
  complete_words tasks completions z
) - <<'EXPECTED'
add done list completions
--priority
low high
high
zsh
EXPECTED
