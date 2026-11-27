#!/bin/bash

set -euo pipefail

: ${git_hooks_dir:=~/.git-hooks}

install -d "${git_hooks_dir}"
install -t "${git_hooks_dir}" -m 0755 src/pre-commit

git config --global core.hooksPath "${git_hooks_dir}"

cat <<EOF

Global pre-commit hook has been installed into '${git_hooks_dir}/pre-commit'

Now you can configure pre-commit.d directories the following way:

export GIT_HOOKS_PRE_COMMIT_INCLUDE_DIRECTORIES="""
$HOME/repos/projectA/pre-commit.d
$HOME/repos/projectB/pre-commit.d
"""

EOF
