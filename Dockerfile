FROM alpine:3.22 AS builder

# hadolint ignore=DL3018
RUN set -eux \
 && apk add --no-cache \
 bash gcc git \
 python3 python3-dev

WORKDIR /src

COPY . /src/
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
# Release version from CI; when empty, setuptools-scm reads it from .git.
ARG VERSION=""
RUN set -eux \
 && if [ -n "${VERSION}" ]; then export SETUPTOOLS_SCM_PRETEND_VERSION="${VERSION}"; fi \
 && python3 -m venv /opt/venv \
 && /opt/venv/bin/pip install --no-cache-dir . \
 && /opt/venv/bin/salt-lint --version \
 && find /opt/venv -name '__pycache__' -print0 | xargs -0 -n1 rm -rf


FROM alpine:3.22 AS production
LABEL maintainer="info@warpnet.nl" \
      repo="https://github.com/warpnet/salt-lint"
# hadolint ignore=DL3018
RUN set -eux \
 && apk add --no-cache bash git python3
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
RUN set -eux \
 && find /usr/lib/ -name '__pycache__' -print0 | xargs -0 -n1 rm -rf \
 && addgroup -S -g 800 linter \
 && adduser -S -u 800 -S -H -D -G linter linter
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"
WORKDIR /data
USER linter
ENTRYPOINT ["salt-lint"]
