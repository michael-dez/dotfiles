#!/usr/bin/env bash
# Symlink ~/.bashrc to bash/bashrc in this checkout; an existing ~/.bashrc is kept as a .bak.
set -euo pipefail

src=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/bashrc
dst=$HOME/.bashrc

# git-bash's ln -s silently copies unless asked for a native link.
if [[ $OSTYPE == msys* || $OSTYPE == cygwin* ]]; then
  export MSYS=winsymlinks:nativestrict CYGWIN=winsymlinks:nativestrict
fi

if [[ -L $dst && $(readlink "$dst") == "$src" ]]; then
  echo "$dst already links to $src"
  exit 0
fi

ln -s "$src" "$dst.tmp.$$"
if [[ -e $dst || -L $dst ]]; then
  mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
fi
mv "$dst.tmp.$$" "$dst"
echo "linked $dst -> $src"
