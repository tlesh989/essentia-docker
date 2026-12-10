# Nightly Docker images for Essentia

This Dockerfile builds the latest `master` of the essentia repository on Ubuntu 26.04 LTS.
It can be updated at any time and is not guaranteed to be stable.

It is available at `ghcr.io/mtg/essentia:nightly`.

`make nightly` builds the current `master` commit. To build another commit, branch or tag, pass
`--build-arg ESSENTIA_REF=<ref>` to `docker build`.
