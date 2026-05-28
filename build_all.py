#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Batch build script for all tree-sitter language parsers

This script reads languages.txt and compiles all parsers directly to libs/ directory.
Individual language libs/ directories are NOT populated (only when running build_parser.py separately).

Usage:
    python build_all.py
"""

import os
import subprocess
import sys

# Configuration
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
LANGUAGES_FILE = os.path.join(SCRIPT_DIR, "languages.txt")
UNIFIED_LIBS_DIR = os.path.join(SCRIPT_DIR, "libs")

# DevEco Studio paths
DEVECO_STUDIO = "D:/dev_6.0_879/dev_idea/DevEco Studio"
BISHENG_DIR = os.path.join(DEVECO_STUDIO, "sdk", "default", "hms", "native", "BiSheng")
BISHENG_BIN = os.path.join(BISHENG_DIR, "bin")
OHOS_SDK = os.path.join(DEVECO_STUDIO, "sdk", "default", "openharmony", "native")
SYSROOT = os.path.join(OHOS_SDK, "sysroot")
CLANG = os.path.join(BISHENG_BIN, "clang.exe")
CLANG_INCLUDE = os.path.join(BISHENG_DIR, "lib", "clang", "15.0.4", "include")

# Architecture configurations
ARCH_CONFIGS = {
    "arm64-v8a": {
        "target": "aarch64-linux-ohos",
        "output_dir": os.path.join(UNIFIED_LIBS_DIR, "arm64-v8a"),
        "sysroot_include": os.path.join(SYSROOT, "usr", "include", "aarch64-linux-ohos"),
    },
    "x86_64": {
        "target": "x86_64-linux-ohos",
        "output_dir": os.path.join(UNIFIED_LIBS_DIR, "x86_64"),
        "sysroot_include": os.path.join(SYSROOT, "usr", "include", "x86_64-linux-ohos"),
    },
}


def read_languages():
    """Read language list from languages.txt"""
    languages = []
    with open(LANGUAGES_FILE, 'r', encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith('#'):
                continue
            languages.append(line)
    return languages


def create_lib_dirs():
    """Create unified libs directories"""
    for arch_config in ARCH_CONFIGS.values():
        os.makedirs(arch_config["output_dir"], exist_ok=True)


def build_language(language, arch_name, arch_config):
    """Build parser for a specific language and architecture"""
    parse_dir = os.path.join(SCRIPT_DIR, language, "src", "main", f"{language}Parse")

    # Source files
    parser_c = os.path.join(parse_dir, "parser.c")
    scanner_c = os.path.join(parse_dir, "scanner.c")

    if not os.path.exists(parser_c):
        print(f"Error: parser.c not found for {language}")
        return False

    source_files = [parser_c]
    if os.path.exists(scanner_c):
        source_files.append(scanner_c)

    # Output library (directly to unified libs)
    output_lib = os.path.join(arch_config["output_dir"], f"lib{language}_parser.so")

    # Build command
    cmd = [
        CLANG,
        "-O2",
        "-fPIC",
        "-shared",
        "-target", arch_config["target"],
        "-std=c11",
        "-fno-exceptions",
        "-fno-rtti",
        "-DNDEBUG",
        "--sysroot=" + SYSROOT,
        "-I" + CLANG_INCLUDE,
        "-I" + parse_dir,
        "-I" + os.path.join(SYSROOT, "usr", "include"),
        "-I" + arch_config["sysroot_include"],
    ]
    cmd.extend(source_files)
    cmd.extend(["-o", output_lib])

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, encoding='utf-8', errors='ignore')
        if result.returncode != 0:
            print(f"Error compiling {language} for {arch_name}")
            if result.stderr:
                print(result.stderr[:500])
            return False
        return True
    except Exception as e:
        print(f"Exception: {e}")
        return False


def show_results():
    """Show all generated .so files"""
    print(f"\n{'=' * 50}")
    print("Generated .so files in libs/:")
    print(f"{'=' * 50}")

    for arch in ["arm64-v8a", "x86_64"]:
        arch_dir = os.path.join(UNIFIED_LIBS_DIR, arch)
        print(f"\nlibs/{arch}:")
        if os.path.exists(arch_dir):
            for f in sorted(os.listdir(arch_dir)):
                if f.endswith('.so'):
                    size = os.path.getsize(os.path.join(arch_dir, f))
                    print(f"  {f} ({size / 1024:.1f} KB)")


def main():
    print("=" * 50)
    print("Batch building all tree-sitter parsers")
    print("Output: libs/ (unified directory)")
    print("=" * 50)

    # Check clang exists
    if not os.path.exists(CLANG):
        print(f"Error: clang not found: {CLANG}")
        sys.exit(1)

    # Read languages
    if not os.path.exists(LANGUAGES_FILE):
        print(f"Error: {LANGUAGES_FILE} not found")
        sys.exit(1)

    languages = read_languages()
    if not languages:
        print("No languages found in languages.txt")
        sys.exit(1)

    print(f"\nLanguages: {', '.join(languages)}")
    print(f"Output: {UNIFIED_LIBS_DIR}")

    # Create libs directories
    create_lib_dirs()

    # Build each language for each architecture
    success_count = 0
    total_count = len(languages) * len(ARCH_CONFIGS)

    for language in languages:
        print(f"\n--- {language} ---")
        lang_success = True
        for arch_name, arch_config in ARCH_CONFIGS.items():
            if build_language(language, arch_name, arch_config):
                success_count += 1
                size = os.path.getsize(os.path.join(arch_config["output_dir"], f"lib{language}_parser.so"))
                print(f"  {arch_name}: OK ({size / 1024:.1f} KB)")
            else:
                lang_success = False
                print(f"  {arch_name}: FAILED")

    # Show results
    show_results()

    print(f"\n{'=' * 50}")
    print(f"Build complete: {success_count}/{total_count} targets")
    print(f"{'=' * 50}")


if __name__ == "__main__":
    main()