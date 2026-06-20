.PHONY: build release docs

build:
	goreleaser build --clean --snapshot

release:
	goreleaser release --clean

docs:
	cd doc-util && \
	jsonnet -S -c -m . \
		-e "(import './main.libsonnet').render(import './main.libsonnet')"

