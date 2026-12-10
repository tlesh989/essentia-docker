# Nightly Docker images for Essentia

This Dockerfile builds the latest `master` of the essentia repository on Ubuntu 26.04 LTS.
It can be updated at any time and is not guaranteed to be stable.

It is available at `ghcr.io/mtg/essentia:nightly`.

`make nightly` looks up the current `master` commit and builds it. To build another ref, run
`make nightly ESSENTIA_REF=<sha>`, or pass `--build-arg ESSENTIA_REF=<ref>` to `docker build`.

Pass a commit SHA rather than a branch name. Docker caches the clone layer by the ref string, so
rebuilding with the same branch name can reuse an old commit. Use `--no-cache` if you must build a
branch by name.
