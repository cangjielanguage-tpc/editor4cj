#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Build script for libjava_parser.so using CMake

This script uses DevEco Studio's cmake toolchain to compile parser.c
for both arm64-v8a and x86_64 architectures.

Usage:
    cd java/src/main/javaParse
    python build_cmake.py
"""

import os
import subprocess
import sys
import shutil

# Configuration
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
BUILD_DIR = os.path.join(SCRIPT_DIR, "build")
OUTPUT_DIR = os.path.join(SCRIPT_DIR, "..", "..", "..", "..", "libs")

# DevEco Studio paths
DEVECO_STUDIO = "D:/dev_6.0_879/dev_idea/DevEco Studio"
OHOS_SDK = os.path.join(DEVECO_STUDIO, "sdk", "default", "openharmony", "native")
BISHENG_DIR = os.path.join(DEVECO_STUDIO, "sdk", "default", "hms", "native", "BiSheng")
BISHENG_BIN = os.path.join(BISHENG_DIR, "bin")
TOOLCHAIN_FILE = os.path.join(OHOS_SDK, "build", "cmake", "ohos.toolchain.cmake")

# Architecture configurations
ARCH_CONFIGS = {
    "arm64-v8a": {
        "ohos_arch": "arm64-v8a",
        "output_subdir": "arm64-v8a",
        "c_compiler": os.path.join(BISHENG_BIN, "clang.exe"),
    },
    "x86_64": {
        "ohos_arch": "x86_64",
        "output_subdir": "x86_64",
        "c_compiler": os.path.join(BISHENG_BIN, "clang.exe"),
    },
}


def check_toolchain():
    """Check if cmake toolchain exists"""
    if not os.path.exists(TOOLCHAIN_FILE):
        print(f"Error: OHOS toolchain not found: {TOOLCHAIN_FILE}")
        return False
    return True


def build_arch(arch_name, config):
    """Build for a specific architecture using cmake"""
    print(f"\n=== Building for {arch_name} ===")

    arch_build_dir = os.path.join(BUILD_DIR, config["ohos_arch"])

    # Clean and create build directory
    if os.path.exists(arch_build_dir):
        shutil.rmtree(arch_build_dir)
    os.makedirs(arch_build_dir)

    # CMake configure command
    cmake_cmd = [
        "cmake",
        "-S", SCRIPT_DIR,
        "-B", arch_build_dir,
        "-G", "MinGW Makefiles",
        "-DCMAKE_TOOLCHAIN_FILE=" + TOOLCHAIN_FILE,
        "-DCMAKE_C_COMPILER=" + config["c_compiler"],
        "-DOHOS_ARCH=" + config["ohos_arch"],
        "-DCMAKE_BUILD_TYPE=Release",
    ]

    print(f"Configure: {' '.join(cmake_cmd)}")

    result = subprocess.run(cmake_cmd)
    if result.returncode != 0:
        print(f"CMake configure failed")
        return False

    # Build command
    build_cmd = [
        "cmake",
        "--build", arch_build_dir,
        "--config", "Release",
    ]

    print(f"Build: {' '.join(build_cmd)}")

    result = subprocess.run(build_cmd)
    if result.returncode != 0:
        print(f"CMake build failed")
        return False

    # Copy output to libs directory
    output_subdir = os.path.join(OUTPUT_DIR, config["output_subdir"])
    os.makedirs(output_subdir, exist_ok=True)

    src_lib = os.path.join(arch_build_dir, "libjava_parser.so")
    dst_lib = os.path.join(output_subdir, "libjava_parser.so")

    if not os.path.exists(src_lib):
        print(f"Error: Library not found: {src_lib}")
        return False

    shutil.copy(src_lib, dst_lib)
    size = os.path.getsize(dst_lib)
    print(f"Success: {dst_lib}")
    print(f"Library size: {size / 1024 / 1024:.2f} MB")

    return True


def main():
    print("=" * 50)
    print("Building libjava_parser.so using CMake")
    print("=" * 50)

    if not check_toolchain():
        sys.exit(1)

    # Build for each architecture
    success_count = 0
    for arch_name, config in ARCH_CONFIGS.items():
        if build_arch(arch_name, config):
            success_count += 1

    print("\n" + "=" * 50)
    print(f"Build complete: {success_count}/{len(ARCH_CONFIGS)} architectures")
    print("=" * 50)

    if success_count == 0:
        sys.exit(1)


if __name__ == "__main__":
    main()