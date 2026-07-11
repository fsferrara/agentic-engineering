#!/usr/bin/env sh
#
# Shared symlink helpers. Sourced by per-runtime install/uninstall/status
# scripts after exporting REPO_ROOT. Pure POSIX sh, no side-effects on source.
#
# Usage:
#   . "$REPO_ROOT/scripts/lib/symlink.sh"
#
# Functions:
#   link_tree SRC_PARENT DEST_PARENT
#   link_file SRC_FILE DEST_DIR
#   unlink_tree SRC_PARENT DEST_PARENT
#   unlink_file SRC_FILE DEST_DIR
#   status_tree SRC_PARENT DEST_PARENT
#   status_file SRC_FILE DEST_DIR


_skip_count=0

# link_tree SRC_PARENT DEST_PARENT
link_tree() {
    _osrc_parent="$1"
    _odest_parent="$2"
    _olabel="$(basename "$_odest_parent")"
    mkdir -p "$_odest_parent"
    for _osrc in "$_osrc_parent"/*/; do
        [ -d "$_osrc" ] || continue
        _osrc="${_osrc%/}"
        _oname="$(basename "$_osrc")"
        _link_one "$_osrc" "$_odest_parent/$_oname" "$_olabel/$_oname"
    done
}

# link_file SRC_FILE DEST_DIR
link_file() {
    _osrc="$1"
    _odest_dir="$2"
    _oname="$(basename "$_osrc")"
    _olabel_prefix="$(basename "$_odest_dir")"
    mkdir -p "$_odest_dir"
    _link_one "$_osrc" "$_odest_dir/$_oname" "$_olabel_prefix/$_oname"
}

_link_one() {
    _isrc="$1"
    _idest="$2"
    _ilabel="$3"
    if [ -L "$_idest" ]; then
        _itarget="$(readlink "$_idest")"
        if [ "$_itarget" = "$_isrc" ]; then
            printf "ok      %s\n" "$_ilabel"
        else
            printf "skip    %s (points to %s)\n" "$_ilabel" "$_itarget"
            _skip_count=$((_skip_count + 1))
        fi
    elif [ -e "$_idest" ]; then
        printf "skip    %s (not a symlink)\n" "$_ilabel"
        _skip_count=$((_skip_count + 1))
    else
        ln -s "$_isrc" "$_idest"
        printf "linked  %s\n" "$_ilabel"
    fi
}

# unlink_tree SRC_PARENT DEST_PARENT
unlink_tree() {
    _odest_parent="$2"
    _olabel="$(basename "$_odest_parent")"
    [ -d "$_odest_parent" ] || return 0
    for _odest in "$_odest_parent"/*; do
        [ -L "$_odest" ] || continue
        _oname="$(basename "$_odest")"
        _unlink_one "$_odest" "$_olabel/$_oname"
    done
}

# unlink_file SRC_FILE DEST_DIR
unlink_file() {
    _osrc="$1"
    _odest_dir="$2"
    _oname="$(basename "$_osrc")"
    _olabel_prefix="$(basename "$_odest_dir")"
    _odest="$_odest_dir/$_oname"
    [ -L "$_odest" ] || return 0
    _unlink_one "$_odest" "$_olabel_prefix/$_oname"
}

_unlink_one() {
    _idest="$1"
    _ilabel="$2"
    _itarget="$(readlink "$_idest")"
    case "$_itarget" in
        "$REPO_ROOT"/*)
            rm "$_idest"
            printf "removed %s\n" "$_ilabel"
            ;;
        *)
            printf "kept    %s (points to %s)\n" "$_ilabel" "$_itarget"
            ;;
    esac
}

# status_tree SRC_PARENT DEST_PARENT
status_tree() {
    _osrc_parent="$1"
    _odest_parent="$2"
    _olabel="$(basename "$_odest_parent")"
    for _osrc in "$_osrc_parent"/*/; do
        [ -d "$_osrc" ] || continue
        _osrc="${_osrc%/}"
        _oname="$(basename "$_osrc")"
        _status_one "$_osrc" "$_odest_parent/$_oname" "$_olabel/$_oname"
    done
}

# status_file SRC_FILE DEST_DIR
status_file() {
    _osrc="$1"
    _odest_dir="$2"
    _oname="$(basename "$_osrc")"
    _olabel_prefix="$(basename "$_odest_dir")"
    _status_one "$_osrc" "$_odest_dir/$_oname" "$_olabel_prefix/$_oname"
}

_status_one() {
    _isrc="$1"
    _idest="$2"
    _ilabel="$3"
    if [ -L "$_idest" ]; then
        _itarget="$(readlink "$_idest")"
        if [ "$_itarget" = "$_isrc" ]; then
            printf "ok      %s\n" "$_ilabel"
        else
            printf "skip    %s (points to %s)\n" "$_ilabel" "$_itarget"
        fi
    elif [ -e "$_idest" ]; then
        printf "skip    %s (not a symlink)\n" "$_ilabel"
    else
        printf "missing %s\n" "$_ilabel"
    fi
}

report_skips() {
    if [ "$_skip_count" -gt 0 ]; then
        exit 1
    fi
}
