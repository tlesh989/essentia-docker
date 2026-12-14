# Nightly Docker images for Essentia

This Dockerfile builds the latest `master` of the essentia repository on Ubuntu 26.04 LTS.
It can be updated at any time and is not guaranteed to be stable.

The `nightly` GitHub Actions workflow builds it for amd64 and arm64 every Monday, or on demand from
the Actions tab, and publishes `ghcr.io/<owner>/essentia:nightly` plus a `nightly-<sha>` tag.

`Dockerfile.ubuntu26.04-nightly-tensorflow` adds TensorFlow support, published as `nightly-tensorflow` and
`nightly-tensorflow-<sha>`. It installs the `tensorflow` pip wheel and links essentia against the C API inside
it, so `import tensorflow` works in the same process. It is a much larger image.

`make nightly-tensorflow` builds it with the default TensorFlow version. To change the version, build with
Docker directly; the wheel must exist for the image's Python:

    docker build -f nightly/Dockerfile.ubuntu26.04-nightly-tensorflow \
      --build-arg ESSENTIA_REF=<sha> --build-arg TENSORFLOW_VERSION=<version> .

The workflow runs `test-tensorflow.py`, a MusiCNN prediction, on each arch before publishing.

`make nightly` looks up the current `master` commit and builds it. To build another ref, run
`make nightly ESSENTIA_REF=<sha>`, or pass `--build-arg ESSENTIA_REF=<ref>` to `docker build`.

Pass a commit SHA rather than a branch name. Docker caches the clone layer by the ref string, so
rebuilding with the same branch name can reuse an old commit. Use `--no-cache` if you must build a
branch by name.
