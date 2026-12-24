#!/usr/bin/env -S just --justfile

set lazy
set quiet
set script-interpreter := ['bash', '-euo', 'pipefail']
set shell := ['bash', '-euo', 'pipefail', '-c']

[private]
[script]
default:
    just --list

[doc('Build and load an app image locally')]
[group('build')]
[script]
local-build app:
    cd "{{ justfile_dir() }}/apps/{{ app }}" && docker buildx bake --set="*.output=type=docker"
