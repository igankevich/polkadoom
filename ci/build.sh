#!/bin/sh

main() {
	set -ex
	workdir="$(mktemp -d)"
	trap cleanup EXIT
	root="$PWD"
	corevm_dist_install
	doom_build
}

doom_build() {
	cd "$root"
	git config --global --add safe.directory "$PWD"
	./configure
	make -j
	./configure --no-audio
	make -j
}

corevm_dist_install() {
	rustup component add rust-src
    cargo install --git https://github.com/paritytech/polkaports --branch ivan/corevm-dist corevm-dist
    corevm-dist install
    . ~/.corevm/env
}

cleanup() {
	rm -rf "$workdir"
}

main
