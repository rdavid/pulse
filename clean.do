# vi: lbr noet sw=2 ts=2 tw=79 wrap
# SPDX-FileCopyrightText: 2025-2026 David Rabkin
# SPDX-License-Identifier: 0BSD
#
# Removes the container artifacts, the generated redo targets, and the
# lychee cache.
#
# Shellcheck checks the file as sh:
#  shellcheck shell=sh
podman system prune --all --force && podman rmi --all --force
rm -f ./.lycheecache ./1 ./all ./build ./clean ./lint ./test
