#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Build script for libtypescript_parser.so (typescript tree-sitter parser)

This script compiles parser.c (and scanner.c if exists) into a shared library
for both arm64-v8a and x86_64 architectures using DevEco Studio's clang.

Usage:
    cd typescript/src/main/typescriptParse
    python build_parser.py
"""

import os
import subprocess
import sys

# Configuration - paths relative to this script's directory
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
# Output to language's own libs directory (typescript/libs)
OUTPUT_DIR = os.path.join(SCRIPT_DIR, "..", "..", "..", "libs")

# DevEco Studio paths - adjust if needed
DEVECO_STUDIO = "D:/dev_6.0_879/dev_idea/DevEco Studio"
BISHENG_DIR = os.path.join(DEVECO_STUDIO, "sdk", "default", "hms", "native", "BiSheng")
BISHENG_BIN = os.path.join(BISHENG_DIR, "bin")
OHOS_SDK = os.path.join(DEVECO_STUDIO, "sdk", "default", "openharmony", "native")
SYSROOT = os.path.join(OHOS_SDK, "sysroot")
CLANG_INCLUDE = os.path.join(BISHENG_DIR, "lib", "clang", "15.0.4", "include")

# Architecture configurations
ARCH_CONFIGS = {
    "arm64-v8a": {
        "target": "aarch64-linux-ohos",
        "clang": os.path.join(BISHENG_BIN, "clang.exe"),
        "output_dir": os.path.join(OUTPUT_DIR, "arm64-v8a"),
        "cflags": [
            "-O2",
            "-fPIC",
            "-shared",
            "-target", "aarch64-linux-ohos",
            "-std=c11",
            "-fno-exceptions",
            "-fno-rtti",
            "-DNDEBUG",
            "--sysroot=" + SYSROOT,
            "-I" + CLANG_INCLUDE,
            "-I" + SCRIPT_DIR,
            "-I" + os.path.join(SYSROOT, "usr", "include"),
            "-I" + os.path.join(SYSROOT, "usr", "include", "aarch64-linux-ohos"),
        ]
    },
    "x86_64": {
        "target": "x86_64-linux-ohos",
        "clang": os.path.join(BISHENG_BIN, "clang.exe"),
        "output_dir": os.path.join(OUTPUT_DIR, "x86_64"),
        "cflags": [
            "-O2",
            "-fPIC",
            "-shared",
            "-target", "x86_64-linux-ohos",
            "-std=c11",
            "-fno-exceptions",
            "-fno-rtti",
            "-DNDEBUG",
            "--sysroot=" + SYSROOT,
            "-I" + CLANG_INCLUDE,
            "-I" + SCRIPT_DIR,
            "-I" + os.path.join(SYSROOT, "usr", "include"),
            "-I" + os.path.join(SYSROOT, "usr", "include", "x86_64-linux-ohos"),
        ]
    },
}

def check_tools(arch_name, config):
    """Check if required tools exist"""
    clang = config["clang"]
    if not os.path.exists(clang):
        print(f"Error: clang not found for {arch_name}: {clang}")
        return False
    return True

def build_parser(arch_name, config):
    """Build the parser library for a specific architecture"""
    print(f"\n=== Building for {arch_name} ===")

    # Check tools
    if not check_tools(arch_name, config):
        return False

    # Ensure output directory exists
    os.makedirs(config["output_dir"], exist_ok=True)

    # Source files
    parser_c = os.path.join(SCRIPT_DIR, "parser.c")
    scanner_c = os.path.join(SCRIPT_DIR, "scanner.c")  # scanner.c is optional

    # Check source files exist
    if not os.path.exists(parser_c):
        print(f"Error: parser.c not found: {parser_c}")
        return False

    # Collect source files (parser.c is required, scanner.c is optional)
    source_files = [parser_c]
    if os.path.exists(scanner_c):
        source_files.append(scanner_c)
        print(f"Found scanner.c, including in build")

    # Output library
    output_lib = os.path.join(config["output_dir"], "libtypescript_parser.so")

    # Build command
    cmd = [config["clang"]]
    cmd.extend(config["cflags"])
    cmd.extend(source_files)
    cmd.extend(["-o", output_lib])

    print(f"Command: {' '.join(cmd)}")

    try:
        result = subprocess.run(cmd)
        if result.returncode != 0:
            print(f"Error compiling {arch_name}")
            return False
        print(f"Success: {output_lib}")
        size = os.path.getsize(output_lib)
        print(f"Library size: {size / 1024 / 1024:.2f} MB")
        return True
    except Exception as e:
        print(f"Exception during build: {e}")
        return False

def main():
    print("=" * 50)
    print("Building libtypescript_parser.so for typescript tree-sitter")
    print("=" * 50)

    # Build for each architecture
    success_count = 0
    for arch_name, config in ARCH_CONFIGS.items():
        if build_parser(arch_name, config):
            success_count += 1

    print("\n" + "=" * 50)
    print(f"Build complete: {success_count}/{len(ARCH_CONFIGS)} architectures")
    print("=" * 50)

    if success_count == 0:
        sys.exit(1)

if __name__ == "__main__":
    main()
