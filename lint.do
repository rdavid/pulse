# vi: lbr noet sw=2 ts=2 tw=79 wrap
# SPDX-FileCopyrightText: 2025-2026 David Rabkin
# SPDX-License-Identifier: 0BSD
#
# Lints the project with whichever linters are installed, skipping the
# missing ones. Command output streams to the console through the shellbase
# loggers, while the script itself prints only OK to stdout, which redo
# captures as the target. Dash and mksh check syntax one file per
# invocation: a POSIX shell reads only its first operand as the script and
# hands any further operands to it as positional parameters, so files after
# the first would be silently skipped rather than checked.
#
# Shellcheck checks the file as sh, and cannot follow the sourced file or see
# the variables it reads:
#  shellcheck shell=sh disable=SC1091,SC2034
redo-ifchange \
	./*.do \
	./*.toml \
	./*.yml \
	./.conform.yaml \
	./.github/*.yml \
	./.github/pages/*.html \
	./.github/workflows/*.yml \
	./.hadolint.yaml \
	./README.adoc \
	./client/Containerfile \
	./client/client \
	./server/Containerfile \
	./server/server
readonly \
	BASE_APP_VERSION=0.9.20261130 \
	BASE_MIN_VERSION=0.9.20260707
. base.sh
cmd_runif actionlint
cmd_runif checkbashisms \
	./*.do \
	./client/client \
	./server/server
cmd_runif conform enforce --commit-ref HEAD
for f in ./*.do ./client/client ./server/server; do
	cmd_runif dash -n "$f"
	cmd_runif mksh -n "$f"
done
cmd_runif gitleaks detect --no-banner --redact
cmd_runif hadolint \
	./client/Containerfile \
	./server/Containerfile
cmd_runif lychee \
	--no-progress \
	./*.do \
	./*.yml \
	'./.github/**/*.yml' \
	./.github/pages/*.html \
	./README.adoc \
	./client/Containerfile \
	./client/client \
	./server/Containerfile \
	./server/server
cmd_runif reuse lint
cmd_runif shellcheck \
	./*.do \
	./client/client \
	./server/server
cmd_runif shfmt \
	--diff \
	./*.do \
	./client/client \
	./server/server
cmd_runif tombi lint
cmd_runif tombi format --check
cmd_runif typos
cmd_runif yamllint \
	./.conform.yaml \
	./.github/*.yml \
	./.github/workflows/*.yml \
	./.hadolint.yaml \
	./*.yml
cmd_runif zizmor --offline ./.github/
printf OK
