#!/usr/bin/env bash
# Symlink ~/.bashrc and ~/.vimrc to this checkout; existing files are kept as .bak.
# Where a symlink is not allowed (git-bash without admin), they source the repo file instead.
set -euo pipefail

dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# git-bash's ln -s silently copies unless asked for a native link.
if [[ $OSTYPE == msys* || $OSTYPE == cygwin* ]]; then
  export MSYS=winsymlinks:nativestrict CYGWIN=winsymlinks:nativestrict
fi

# install <repo file> <home file> <one-line stub that sources it>
install() {
  local src=$1 dst=$2 stub=$3 tmp=$2.tmp.$$ how
  if [[ -L $dst && $(readlink "$dst") == "$src" ]] ||
     [[ -f $dst && ! -L $dst && $(<"$dst") == "$stub" ]]; then
    echo "$dst already loads $src"
    return
  fi
  if ln -s "$src" "$tmp" 2>/dev/null; then
    how="linked $dst -> $src"
  else
    printf '%s\n' "$stub" >"$tmp"
    how="symlink not allowed; $dst now sources $src"
  fi
  if [[ -e $dst || -L $dst ]]; then
    mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
  fi
  mv "$tmp" "$dst"
  echo "$how"
}

install "$dir/bashrc" "$HOME/.bashrc" ". '$dir/bashrc'"
install "$dir/vimrc" "$HOME/.vimrc" "exe 'source' fnameescape('$dir/vimrc')"
