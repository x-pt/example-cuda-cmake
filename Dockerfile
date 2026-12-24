FROM nvidia/cuda:13.3.1-devel-ubuntu24.04 AS builder
LABEL author="X Author Name"

RUN apt-get update && \
    apt-get install -y --no-install-recommends build-essential ca-certificates cmake git && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN cmake --preset release && cmake --build --preset release

FROM nvidia/cuda:13.3.1-runtime-ubuntu24.04

LABEL author="X Author Name"

COPY --from=builder /app/build/bin/example-cuda-cmake /example-cuda-cmake

USER 65534:65534

ENTRYPOINT ["/example-cuda-cmake"]
