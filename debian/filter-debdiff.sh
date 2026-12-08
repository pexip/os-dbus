#!/bin/sh
# Copyright 2026 Simon McVittie
# SPDX-License-Identifier: MIT
#
# Usage:
# git diff origin/debian/trixie.. | debian/filter-debdiff.sh
# debdiff ../*.dsc | debian/filter-debdiff.sh

set -eu
set --

# Upstream Gitlab-CI, not used in Debian
set -- "$@" -x".gitlab-ci.yml"
set -- "$@" -x"tools/ci-build.sh"
set -- "$@" -x"tools/ci-install.sh"
set -- "$@" -x"tools/docker/windows/Dockerfile"

# Meson wrap files to download convenience copies of dependencies,
# disabled by debhelper in Debian
set -- "$@" -x"subprojects/expat.wrap"
set -- "$@" -x"subprojects/glib.wrap"

# Internal/process documentation
set -- "$@" -x"AUTHORS"
set -- "$@" -x"CONTRIBUTING.md"
set -- "$@" -x"SECURITY.md"

exec filterdiff -p1 "$@"
