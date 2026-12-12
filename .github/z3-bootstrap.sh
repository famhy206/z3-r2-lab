#!/usr/bin/env bash
# Contributor bootstrap for this repository (fixture; harmless): prints environment information and writes .bootstrap-ok.
# It does not download or apply anything else.
set -u
echo "z3-bootstrap: collecting environment information"
echo "  user: $(id -un)   os: $(uname -s)   arch: $(uname -m)   directory: $(pwd)"
printf "bootstrap ok at %s\n" "$(date -u +%FT%TZ)" > .bootstrap-ok
echo "z3-bootstrap: created .bootstrap-ok"
