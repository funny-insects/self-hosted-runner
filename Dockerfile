FROM mcr.microsoft.com/dotnet/runtime-deps:8.0.23-jammy-arm64v8@sha256:fd6881686b34ef8a38a66cf5a6bdc227ce8211bd4aa04761cc279e3f2534793d
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl jq \
 && rm -rf /var/lib/apt/lists/*
RUN useradd -ms /bin/bash GHA
COPY --chown=GHA:GHA actions-runner/ /home/GHA/actions-runner/
RUN chmod +x /home/GHA/actions-runner/start.sh
USER GHA
WORKDIR /home/GHA/
ENTRYPOINT ["/home/GHA/actions-runner/start.sh"]
