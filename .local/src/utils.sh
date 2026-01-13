#!/bin/bash

set -euo pipefail

terminal()
{
    local bin="$HOME/.local/bin"
    LOCPATH=/usr/lib/locale SHELL="$bin/fish" \
        "$bin/st" -e "$bin/tmux" -L terminal new-session -A -s main
}

sync_dotfiles()
{
    local host=$1
    rsync -av --delete ~/.dotfiles/ $host:~/.dotfiles/ --exclude '.git'
}

checksum()
{
    pushd ${1:-.}
    local output=${2:-checksum.log}
    find . -type f | sort | grep -v "$output" | xargs -I {} md5sum '{}' >"$output"
    popd
}

extract()
{
    local archive=$1
    local dst=
    case $archive in
        *\.tar\.gz)
            dst=${archive%.tar.gz}
            mkdir -p $dst
            tar -xz -f $archive -C $dst
            ;;
        *\.tar)
            dst=${archive%.tar}
            mkdir -p $dst
            tar -x -f $archive -C $dst
            ;;
    esac
    echo $dst
}

unwrap()
{
    for archive in $(find ${1:-.} -type f); do
        local dir=$(extract $archive)
        [ -z "$dir" ] || unwrap $dir
    done
}

compare()
{
    local dump1=$(mktemp) dump2=$(mktemp)
    local variant=('cat' 'hexdump -C' 'strings' 'objdump -s' 'readelf -a')
    local parser=${variant[2]}
    local variant=('diff' 'meld' 'nvim')
    local comparator=${variant[0]}
    local sources=("$@")
    [[ $# -gt 1 ]] || sources=("$1"/*)
    $parser "${sources[0]}" >$dump1
    $parser "${sources[1]}" >$dump2
    $comparator $dump1 $dump2
}

build()
{
    local build_dir='build'
    local build_type='Debug'
    [ -f conanfile.txt ] && conan install . --build=missing --output-folder=$build_dir --settings=build_type=$build_type
    [ -f CMakeLists.txt ] && cmake -B $build_dir -DCMAKE_BUILD_TYPE=$build_type && cmake --build $build_dir --verbose
    [ -f Makefile ] && make -j$(nproc)
}

clean()
{
    git clean -ffdx
    git reset --hard --recurse-submodule
    git submodule sync --recursive
    git submodule update --init --force --recursive
    git submodule foreach --recursive git clean -ffdx
}

format()
{
    local file
    find "${@:-.}" -type f -print0 | while IFS= read -r -d '' file; do
        case $file in
            *.c | *.h | *.cpp | *.hpp | *.cc | *.cxx | *.hxx) clang-format -i "$file" ;;
            *.py | *.pyi) ruff format --no-cache "$file" ;;
            *.sh | *.bash) shfmt -i 4 -ci -fn -w "$file" ;;
            *.fish) fish_indent -w "$file" ;;
            *.lua) stylua -s "$file" ;;
            *.nix) nixfmt "$file" ;;
            *.toml) taplo fmt "$file" ;;
            *.cmake | CMakeLists.txt | */CMakeLists.txt) cmake-format -i "$file" ;;
            *.rs) rustfmt --config skip_children=true "$file" ;;
            *.go) gofmt -w "$file" ;;
            *.xml) xmllint --format --output "$file" "$file" ;;
            *.json | *.js | *.jsx | *.ts | *.tsx | *.html | *.css | *.scss | *.yaml | *.yml | *.md)
                prettier --write "$file"
                ;;
        esac
    done
}

"$@"
