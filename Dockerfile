FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    cmake \
    libprotobuf-dev \
    protobuf-compiler \
    libgrpc++-dev \
    libgflags-dev \
    libgtest-dev \
    && rm -rf /var/lib/apt/lists/*

# Clone gRPC repository
RUN git clone -b v1.48.0 https://github.com/grpc/grpc /grpc

# Build gRPC
WORKDIR /grpc
RUN git submodule update --init
RUN mkdir -p cmake/build && cd cmake/build && cmake ../.. && make && make install
