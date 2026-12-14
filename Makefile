# We build the latest Ubuntu LTS (20.04) and the latest version
# (currently 21.04)
build: ubuntu20.04-v2.1_beta5 bullseye-v2.1_beta5 latest nightly nightly-tensorflow

# Essentia ref for the nightly image. Override with `make nightly ESSENTIA_REF=<sha>` to skip the lookup.
ESSENTIA_REF ?= $(shell git ls-remote https://github.com/MTG/essentia.git refs/heads/master | cut -f1)

ubuntu%:
	docker build --pull  -f Dockerfile.$@ . -t ghcr.io/mtg/essentia:$@

bullseye%:
	docker build --pull -f Dockerfile.$@ . -t ghcr.io/mtg/essentia:$@

latest:
	docker build --pull -f Dockerfile.ubuntu20.04-v2.1_beta5 . -t ghcr.io/mtg/essentia:latest

nightly:
	@test -n "$(ESSENTIA_REF)" || { echo "ESSENTIA_REF is empty: master lookup failed" >&2; exit 1; }
	docker build --pull -f nightly/Dockerfile.ubuntu26.04-nightly --build-arg ESSENTIA_REF=$(ESSENTIA_REF) . -t ghcr.io/mtg/essentia:nightly

nightly-tensorflow:
	@test -n "$(ESSENTIA_REF)" || { echo "ESSENTIA_REF is empty: master lookup failed" >&2; exit 1; }
	docker build --pull -f nightly/Dockerfile.ubuntu26.04-nightly-tensorflow --build-arg ESSENTIA_REF=$(ESSENTIA_REF) . -t ghcr.io/mtg/essentia:nightly-tensorflow

push:
	docker push ghcr.io/mtg/essentia:ubuntu20.04-v2.1_beta5
	docker push ghcr.io/mtg/essentia:bullseye-v2.1_beta5
	docker push ghcr.io/mtg/essentia:latest
	docker push ghcr.io/mtg/essentia:nightly
	docker push ghcr.io/mtg/essentia:nightly-tensorflow

.PHONY: build latest nightly nightly-tensorflow push
