#!/bin/bash

ccache -z -M 3
        python3 -m venv linuxenv
        source linuxenv/bin/activate
        python3 -m pip install numpy
        python3 -m pip install pyyaml
        cmake -S cmake -B build \
              -C cmake/presets/most.cmake \
              -D CMAKE_CXX_COMPILER=g++ \
              -D CMAKE_C_COMPILER=gcc \
              -D CMAKE_CXX_COMPILER_LAUNCHER=ccache \
              -D CMAKE_C_COMPILER_LAUNCHER=ccache \
              -D CMAKE_BUILD_TYPE=Debug \
              -D CMAKE_CXX_FLAGS_DEBUG="-Og -Werror=vla" \
              -D CMAKE_C_FLAGS_DEBUG="-Og" \
              -D DOWNLOAD_POTENTIALS=off \
              -D BUILD_MPI=on \
              -D BUILD_SHARED_LIBS=off \
              -D BUILD_TOOLS=off \
              -D ENABLE_TESTING=off \
              -D MLIAP_ENABLE_ACE=on \
              -D MLIAP_ENABLE_PYTHON=off \
              -D PKG_GPU=on \
              -D GPU_API=opencl \
              -D PKG_LATBOLTZ=on \
              -D PKG_MDI=on \
              -D PKG_MANIFOLD=on \
              -D PKG_ML-PACE=on \
              -D PKG_MOLFILE=on \
              -D PKG_RHEO=on \
              -D PKG_PTM=on \
              -D PKG_PYTHON=on \
              -D PKG_QTB=on \
              -D PKG_SMTBQ=on \
              -G Ninja
        cmake --build build
        ccache -s
        # drop entries no build used for two weeks (e.g. from older compiler flags) before saving the cache
        ccache --evict-older-than 14d
