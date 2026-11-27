#!/bin/bash

set -euo pipefail

: ${git_hooks_dir:=~/.git-hooks}

rm "${git_hooks_dir}/pre-commit"

cat <<EOF

Global pre-commit hook has been removed from '${git_hooks_dir}/pre-commit'

Consider removing global git core.hooksPath configuration with the following command:

git config --global --unset core.hooksPath

EOF
