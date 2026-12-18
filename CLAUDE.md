# dotfiles

Dotfiles shared by three hosts: a CachyOS desktop, an EndeavourOS laptop (i3) and WSL Ubuntu
(work). Most files are symlinked live into `~`, so a parse error is a broken system.

On WSL they are applied by `ansible-playbook -K install.yml` (`-e config_only=true` to skip
package installs). The two Arch machines run only their playbook in the private `~/repos/iac`,
which includes the `common` role from here; iac's `docs/workstations.md` says what to run and
when. Host-only config (each one's `~/.zshrc.local`, kitty `host.conf` and package manifests)
lives in iac.

Refer to hosts as "the desktop" and "the laptop", never by hostname, and add no file named after
one: per-host files go in iac.

## Comments and docs

Follow the House style in the home repo's `AGENTS.md`: one or two lines naming the mechanism, no
long headers, nothing that restates the code. This repo is public, so it has no `docs/`; design
notes and reasoning live in the private home repo. Keep hostnames, IPs, network layout and work
details out of files and commit messages. The long comment headers this repo used to have were
generated output, not the owner's style; do not read them back as house style. Do not add scripts
or tooling to the repo; keep diagnostics in the scratchpad.

Upstream-derived files (`i3/config`, `i3/scripts/`, `picom/picom.conf`, `p10k.zsh`,
`xfce4/terminal/accels.scm`) keep their original comments.
