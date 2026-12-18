#!/usr/bin/env bash
# Symlink ~/.bashrc to bash/bashrc in this checkout; an existing ~/.bashrc is kept as a .bak.
# Where a symlink is not allowed (git-bash without admin), ~/.bashrc sources it instead.
set -euo pipefail

src=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/bashrc
dst=$HOME/.bashrc
tmp=$dst.tmp.$$
stub=". '$src'"

# git-bash's ln -s silently copies unless asked for a native link.
if [[ $OSTYPE == msys* || $OSTYPE == cygwin* ]]; then
  export MSYS=winsymlinks:nativestrict CYGWIN=winsymlinks:nativestrict
fi

if [[ -L $dst && $(readlink "$dst") == "$src" ]] ||
   [[ -f $dst && ! -L $dst && $(<"$dst") == "$stub" ]]; then
  echo "$dst already loads $src"
  exit 0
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
