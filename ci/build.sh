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
	sudo -n apt-get -qq update
	sudo -n apt-get -qq install -y clang-20 lld-20 llvm-20
    export PATH=/usr/lib/llvm-20/bin:"$PATH"
	rustup component add rust-src
    cargo install --git https://github.com/paritytech/polkaports --tag 0.1.1 corevm-dist
    corevm-dist install
    . ~/.corevm/env
}

cleanup() {
	rm -rf "$workdir"
}

main
