# vi: lbr noet sw=2 ts=2 tw=79 wrap
# SPDX-FileCopyrightText: 2025-2026 David Rabkin
# SPDX-License-Identifier: 0BSD
#
# Builds, lints, and tests the project.
#
# Shellcheck checks the file as sh:
#  shellcheck shell=sh
redo-ifchange build lint test
