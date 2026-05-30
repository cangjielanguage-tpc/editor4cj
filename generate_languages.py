#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Batch generate tree-sitter language directories

This script reads languages.txt and creates directory structure for each language.
Each language gets:
  {language}/
  ├── libs/
  │   ├── arm64-v8a/
  │   └── x86_64/
  └── src/main/{language}Parse/
      ├── build_parser.py
      ├── parser.c    (placeholder)
      └── parser.h    (placeholder)

Usage:
    python generate_languages.py
"""

import os
import sys

# Configuration
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
LANGUAGES_FILE = os.path.join(SCRIPT_DIR, "languages.txt")


def read_languages():
    """Read language list from languages.txt"""
    languages = []
    with open(LANGUAGES_FILE, 'r', encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            # Skip empty lines and comments
            if not line or line.startswith('#'):
                continue
            languages.append(line)
    return languages


def create_build_parser(language):
    """Generate build_parser.py content for a specific language"""
    return f'''#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Build script for lib{language}_parser.so ({language} tree-sitter parser)

This script compiles parser.c (and scanner.c/scanner.cc if exists) into a shared library
for both arm64-v8a and x86_64 architectures using DevEco Studio's clang.

Usage:
    cd {language}/src/main/{language}Parse
    python build_parser.py
"""

import os
import subprocess
import sys

# Configuration - paths relative to this script's directory
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
# Output to language's own libs directory ({language}/libs)
OUTPUT_DIR = os.path.join(SCRIPT_DIR, "..", "..", "..", "libs")

# DevEco Studio paths - adjust if needed
DEVECO_STUDIO = "D:/dev_6.0_879/dev_idea/DevEco Studio"
BISHENG_DIR = os.path.join(DEVECO_STUDIO, "sdk", "default", "hms", "native", "BiSheng")
BISHENG_BIN = os.path.join(BISHENG_DIR, "bin")
OHOS_SDK = os.path.join(DEVECO_STUDIO, "sdk", "default", "openharmony", "native")
SYSROOT = os.path.join(OHOS_SDK, "sysroot")
CLANG_INCLUDE = os.path.join(BISHENG_DIR, "lib", "clang", "15.0.4", "include")

# Check if scanner.cc exists (C++ file)
scanner_cc = os.path.join(SCRIPT_DIR, "scanner.cc")
scanner_c = os.path.join(SCRIPT_DIR, "scanner.c")
has_cpp_scanner = os.path.exists(scanner_cc)

# Use clang++ for C++, clang for C
compiler = "clang++.exe" if has_cpp_scanner else "clang.exe"
std_flag = "-std=c++11" if has_cpp_scanner else "-std=c11"

# Architecture configurations
ARCH_CONFIGS = {{
    "arm64-v8a": {{
        "target": "aarch64-linux-ohos",
        "clang": os.path.join(BISHENG_BIN, compiler),
        "output_dir": os.path.join(OUTPUT_DIR, "arm64-v8a"),
        "cflags": [
            "-O2",
            "-fPIC",
            "-shared",
            "-target", "aarch64-linux-ohos",
            std_flag,
            "-fno-exceptions",
            "-fno-rtti",
            "-DNDEBUG",
            "--sysroot=" + SYSROOT,
            "-I" + CLANG_INCLUDE,
            "-I" + SCRIPT_DIR,
            "-I" + os.path.join(SYSROOT, "usr", "include"),
            "-I" + os.path.join(SYSROOT, "usr", "include", "aarch64-linux-ohos"),
        ]
    }},
    "x86_64": {{
        "target": "x86_64-linux-ohos",
        "clang": os.path.join(BISHENG_BIN, compiler),
        "output_dir": os.path.join(OUTPUT_DIR, "x86_64"),
        "cflags": [
            "-O2",
            "-fPIC",
            "-shared",
            "-target", "x86_64-linux-ohos",
            std_flag,
            "-fno-exceptions",
            "-fno-rtti",
            "-DNDEBUG",
            "--sysroot=" + SYSROOT,
            "-I" + CLANG_INCLUDE,
            "-I" + SCRIPT_DIR,
            "-I" + os.path.join(SYSROOT, "usr", "include"),
            "-I" + os.path.join(SYSROOT, "usr", "include", "x86_64-linux-ohos"),
        ]
    }},
}}

def check_tools(arch_name, config):
    """Check if required tools exist"""
    clang = config["clang"]
    if not os.path.exists(clang):
        print(f"Error: clang not found for {{arch_name}}: {{clang}}")
        return False
    return True

def build_parser(arch_name, config):
    """Build the parser library for a specific architecture"""
    print(f"\\n=== Building for {{arch_name}} ===")

    # Check tools
    if not check_tools(arch_name, config):
        return False

    # Ensure output directory exists
    os.makedirs(config["output_dir"], exist_ok=True)

    # Source files
    parser_c = os.path.join(SCRIPT_DIR, "parser.c")
    scanner_cc = os.path.join(SCRIPT_DIR, "scanner.cc")  # C++ scanner (optional)
    scanner_c = os.path.join(SCRIPT_DIR, "scanner.c")    # C scanner (optional)

    # Check source files exist
    if not os.path.exists(parser_c):
        print(f"Error: parser.c not found: {{parser_c}}")
        return False

    # Collect source files (parser.c is required, scanner is optional)
    source_files = [parser_c]
    if os.path.exists(scanner_cc):
        source_files.append(scanner_cc)
        print(f"Found scanner.cc (C++), including in build")
    elif os.path.exists(scanner_c):
        source_files.append(scanner_c)
        print(f"Found scanner.c (C), including in build")

    # Output library
    output_lib = os.path.join(config["output_dir"], "lib{language}_parser.so")

    # Build command
    cmd = [config["clang"]]
    cmd.extend(config["cflags"])
    cmd.extend(source_files)
    cmd.extend(["-o", output_lib])

    print(f"Command: {{' '.join(cmd)}}")

    try:
        result = subprocess.run(cmd)
        if result.returncode != 0:
            print(f"Error compiling {{arch_name}}")
            return False
        print(f"Success: {{output_lib}}")
        size = os.path.getsize(output_lib)
        print(f"Library size: {{size / 1024 / 1024:.2f}} MB")
        return True
    except Exception as e:
        print(f"Exception during build: {{e}}")
        return False

def main():
    print("=" * 50)
    print("Building lib{language}_parser.so for {language} tree-sitter")
    print("=" * 50)

    # Build for each architecture
    success_count = 0
    for arch_name, config in ARCH_CONFIGS.items():
        if build_parser(arch_name, config):
            success_count += 1

    print("\\n" + "=" * 50)
    print(f"Build complete: {{success_count}}/{{len(ARCH_CONFIGS)}} architectures")
    print("=" * 50)

    if success_count == 0:
        sys.exit(1)

if __name__ == "__main__":
    main()
'''


def create_language_dir(language):
    """Create directory structure for a language"""
    parse_dir_name = f"{language}Parse"

    # Directory paths
    libs_dir = os.path.join(SCRIPT_DIR, language, "libs")
    arm64_dir = os.path.join(libs_dir, "arm64-v8a")
    x86_64_dir = os.path.join(libs_dir, "x86_64")
    parse_dir = os.path.join(SCRIPT_DIR, language, "src", "main", parse_dir_name)

    # Create directories
    os.makedirs(arm64_dir, exist_ok=True)
    os.makedirs(x86_64_dir, exist_ok=True)
    os.makedirs(parse_dir, exist_ok=True)

    # Create build_parser.py
    build_parser_path = os.path.join(parse_dir, "build_parser.py")
    if not os.path.exists(build_parser_path):
        with open(build_parser_path, 'w') as f:
            f.write(create_build_parser(language))

    # Create placeholder parser.c (only if not exists)
    parser_c_path = os.path.join(parse_dir, "parser.c")
    if not os.path.exists(parser_c_path):
        with open(parser_c_path, 'w') as f:
            f.write(f"// {language} tree-sitter parser\n// TODO: Copy parser.c content here\n")

    # Create placeholder parser.h (only if not exists)
    parser_h_path = os.path.join(parse_dir, "parser.h")
    if not os.path.exists(parser_h_path):
        with open(parser_h_path, 'w') as f:
            f.write(f"// {language} tree-sitter parser header\n// TODO: Copy parser.h content here\n")

    print(f"Created: {language}/")
    print(f"  ├── libs/arm64-v8a/")
    print(f"  ├── libs/x86_64/")
    print(f"  └── src/main/{parse_dir_name}/")
    print(f"      ├── build_parser.py")
    print(f"      ├── parser.c (placeholder)")
    print(f"      └── parser.h (placeholder)")


def clean_all_so_files():
    """Delete all .so files from all libs directories"""
    # Clean unified libs
    unified_libs = os.path.join(SCRIPT_DIR, "libs")
    for arch in ["arm64-v8a", "x86_64"]:
        arch_dir = os.path.join(unified_libs, arch)
        if os.path.exists(arch_dir):
            for f in os.listdir(arch_dir):
                if f.endswith('.so'):
                    os.remove(os.path.join(arch_dir, f))
                    print(f"Deleted: libs/{arch}/{f}")

    # Clean each language's libs
    languages = read_languages()
    for language in languages:
        lang_libs = os.path.join(SCRIPT_DIR, language, "libs")
        for arch in ["arm64-v8a", "x86_64"]:
            arch_dir = os.path.join(lang_libs, arch)
            if os.path.exists(arch_dir):
                for f in os.listdir(arch_dir):
                    if f.endswith('.so'):
                        os.remove(os.path.join(arch_dir, f))
                        print(f"Deleted: {language}/libs/{arch}/{f}")


def main():
    print("=" * 50)
    print("Batch generating tree-sitter language directories")
    print("=" * 50)

    # Check languages.txt exists
    if not os.path.exists(LANGUAGES_FILE):
        print(f"Error: {LANGUAGES_FILE} not found")
        sys.exit(1)

    # Clean all .so files first
    print("\nCleaning all .so files...")
    clean_all_so_files()
    print("Clean complete.\n")

    # Read languages
    languages = read_languages()

    if not languages:
        print("No languages found in languages.txt")
        sys.exit(1)

    print(f"\nLanguages to generate: {', '.join(languages)}\n")

    # Generate each language
    for language in languages:
        create_language_dir(language)
        print()

    print("=" * 50)
    print(f"Generated {len(languages)} language directories")
    print("=" * 50)
    print("\nNext steps:")
    print("1. Copy parser.c and parser.h for each language")
    print("2. Copy scanner.c if the language has one")
    print("3. Run: cd {language}/src/main/{language}Parse && python build_parser.py")


if __name__ == "__main__":
    main()