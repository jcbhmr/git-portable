MAKEFILE_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))

VERSION := 2.56.1

.PHONY: all x86_64-linux-gnu

all: x86_64-linux-gnu
x86_64-linux-gnu: target/x86_64-linux-gnu/debug/dest.zip

target/source: $(MAKEFILE_PATH)
	rm -rf $@ && mkdir -p $@ && curl -L 'https://www.kernel.org/pub/software/scm/git/git-$(VERSION).tar.xz' | tar -xJ --strip-components=1 -C $@

target/%/debug/build: cross/%.ini config.ini target/source
	meson setup --cross-file $< --cross-file config.ini --wipe $@ target/source
	meson compile -C $@

target/%/debug/dest: target/%/debug/build
	meson install -C $< --destdir $@

target/%/debug/dest.zip: target/%/debug/dest
	rm -f $@ && cd $< && zip -r $(abspath $@) .
