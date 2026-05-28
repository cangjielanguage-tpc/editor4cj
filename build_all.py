#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Batch build script for all tree-sitter language parsers

This script reads languages.txt and runs build_parser.py for each language.
All .so files are output to a unified libs directory.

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


def create_unified_lib_dirs():
    """Create unified libs directories for all architectures"""
    os.makedirs(os.path.join(UNIFIED_LIBS_DIR, "arm64-v8a"), exist_ok=True)
    os.makedirs(os.path.join(UNIFIED_LIBS_DIR, "x86_64"), exist_ok=True)


def build_language(language):
    """Build parser for a specific language"""
    parse_dir = os.path.join(SCRIPT_DIR, language, "src", "main", f"{language}Parse")
    build_script = os.path.join(parse_dir, "build_parser.py")

    if not os.path.exists(build_script):
        print(f"Warning: build_parser.py not found for {language}")
        return False

    print(f"\n{'=' * 50}")
    print(f"Building: {language}")
    print(f"{'=' * 50}")

    result = subprocess.run([sys.executable, build_script])

    if result.returncode != 0:
        print(f"Failed to build {language}")
        return False

    # Copy .so files to unified libs directory
    lang_libs_dir = os.path.join(SCRIPT_DIR, language, "libs")

    for arch in ["arm64-v8a", "x86_64"]:
        src_so = os.path.join(lang_libs_dir, arch, f"lib{language}_parser.so")
        dst_so = os.path.join(UNIFIED_LIBS_DIR, arch, f"lib{language}_parser.so")

        if os.path.exists(src_so):
            # Read source file
            with open(src_so, 'rb') as f:
                content = f.read()
            # Write to destination
            with open(dst_so, 'wb') as f:
                f.write(content)
            print(f"Copied: {src_so} -> {dst_so}")

    return True


def show_results():
    """Show all generated .so files"""
    print(f"\n{'=' * 50}")
    print("Generated .so files:")
    print(f"{'=' * 50}")

    for arch in ["arm64-v8a", "x86_64"]:
        arch_dir = os.path.join(UNIFIED_LIBS_DIR, arch)
        print(f"\n{arch}:")
        if os.path.exists(arch_dir):
            for f in sorted(os.listdir(arch_dir)):
                if f.endswith('.so'):
                    size = os.path.getsize(os.path.join(arch_dir, f))
                    print(f"  {f} ({size / 1024:.1f} KB)")


def main():
    print("=" * 50)
    print("Batch building all tree-sitter parsers")
    print("=" * 50)

    # Check languages.txt
    if not os.path.exists(LANGUAGES_FILE):
        print(f"Error: {LANGUAGES_FILE} not found")
        sys.exit(1)

    # Read languages
    languages = read_languages()
    if not languages:
        print("No languages found in languages.txt")
        sys.exit(1)

    print(f"\nLanguages: {', '.join(languages)}")

    # Create unified libs directories
    create_unified_lib_dirs()
    print(f"\nOutput directory: {UNIFIED_LIBS_DIR}")

    # Build each language
    success_count = 0
    for language in languages:
        if build_language(language):
            success_count += 1

    # Show results
    show_results()

    print(f"\n{'=' * 50}")
    print(f"Build complete: {success_count}/{len(languages)} languages")
    print(f"{'=' * 50}")


if __name__ == "__main__":
    main()