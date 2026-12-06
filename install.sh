#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

THEME_NAMES=(
    "Earth and Moon"
    "Forest Dawn"
    "Goku and Vegeta"
    "Goku Drinking Coffee"
    "Goku UI"
    "GTA VI Poster I"
    "GTA VI Poster II"
    "Minions"
    "Star Wars Posters"
    "The Nun"
    "Windows XP Bliss"
)

THEME_DIRS=(
    "Earth and Moon"
    "Forest Dawn"
    "Goku/Goku and Vegeta"
    "Goku/Goku Drinking Coffee"
    "Goku/Goku UI"
    "GTA VI/GTA VI Poster I"
    "GTA VI/GTA VI Poster II"
    "Minions"
    "Star Wars Posters"
    "The Nun"
    "Windows xp Bliss"
)

usage() {
    local i
    cat <<EOF
Usage: sudo $0 [OPTIONS]

Install, uninstall, or restore GRUB config using any theme in this collection.

Options:
  -t, --theme <1-11|NAME>  Select theme by number or name (e.g. 2 or "Forest Dawn")
  -r, --resolution <RES>   Forward resolution (1080p, 2k, 4k, auto) to theme installer
  -u, --uninstall          Uninstall the selected theme
      --restore [FILE]     Restore GRUB config from FILE (or latest backup)
  -h, --help               Show this help message and exit

Available themes:
EOF
    for i in "${!THEME_NAMES[@]}"; do
        printf "  %2d) %s\n" "$((i + 1))" "${THEME_NAMES[$i]}"
    done
}

normalize_name() {
    local s="${1,,}"
    s="${s//-/ }"
    s="${s//_/ }"
    echo "$s"
}

resolve_theme_index() {
    local query="$1"
    local i norm_q norm_name norm_base

    if [[ "$query" =~ ^[0-9]+$ ]]; then
        if (( query >= 1 && query <= ${#THEME_DIRS[@]} )); then
            echo $((query - 1))
            return
        fi
        echo "Error: Theme number '$query' out of range [1-${#THEME_DIRS[@]}]." >&2
        exit 1
    fi

    norm_q="$(normalize_name "$query")"
    for i in "${!THEME_NAMES[@]}"; do
        norm_name="$(normalize_name "${THEME_NAMES[$i]}")"
        norm_base="$(normalize_name "${THEME_DIRS[$i]##*/}")"
        if [[ "$norm_q" == "$norm_name" || "$norm_q" == "$norm_base" ]]; then
            echo "$i"
            return
        fi
    done

    echo "Error: Unknown theme '$query'. Run '$0 --help' to list available themes." >&2
    exit 1
}

main() {
    local theme_arg=""
    local is_restore=0
    local pass_args=()
    local i idx choice rel_dir target_script

    while [[ $# -gt 0 ]]; do
        case "$1" in
            -t|--theme)
                if [[ $# -lt 2 || -z "${2:-}" || "$2" == -* ]]; then
                    echo "Error: $1 requires a theme number or name." >&2
                    exit 1
                fi
                theme_arg="$2"
                shift 2
                ;;
            --theme=*)
                theme_arg="${1#*=}"
                if [[ -z "$theme_arg" ]]; then
                    echo "Error: --theme requires a theme number or name." >&2
                    exit 1
                fi
                shift
                ;;
            --restore)
                is_restore=1
                pass_args+=("$1")
                if [[ $# -ge 2 && -n "${2:-}" && "$2" != -* ]]; then
                    pass_args+=("$2")
                    shift 2
                else
                    shift
                fi
                ;;
            --restore=*)
                is_restore=1
                pass_args+=("$1")
                shift
                ;;
            -h|--help)
                usage
                exit 0
                ;;
            -r|--resolution)
                if [[ $# -lt 2 || -z "${2:-}" || "$2" == -* ]]; then
                    echo "Error: $1 requires a resolution value (1080p, 2k, 4k, auto)." >&2
                    exit 1
                fi
                pass_args+=("$1" "$2")
                shift 2
                ;;
            -u|--uninstall|--resolution=*)
                pass_args+=("$1")
                shift
                ;;
            *)
                echo "Error: Unknown option '$1'." >&2
                usage >&2
                exit 1
                ;;
        esac
    done

    if [[ "$is_restore" -eq 1 && -z "$theme_arg" ]]; then
        target_script="$SCRIPT_DIR/${THEME_DIRS[0]}/install.sh"
        exec "$target_script" "${pass_args[@]}"
    fi

    if [[ -n "$theme_arg" ]]; then
        idx="$(resolve_theme_index "$theme_arg")"
    else
        echo "Select a GRUB theme:"
        for i in "${!THEME_NAMES[@]}"; do
            printf "  %2d) %s\n" "$((i + 1))" "${THEME_NAMES[$i]}"
        done
        read -r -p "Enter choice [1-${#THEME_DIRS[@]}]: " choice || choice=""
        if [[ -z "$choice" ]]; then
            echo "Error: No theme selected." >&2
            exit 1
        fi
        idx="$(resolve_theme_index "$choice")"
    fi

    rel_dir="${THEME_DIRS[$idx]}"
    target_script="$SCRIPT_DIR/${rel_dir}/install.sh"
    if [[ ! -f "$target_script" ]]; then
        echo "Error: Theme installer not found: $target_script" >&2
        exit 1
    fi

    exec "$target_script" "${pass_args[@]}"
}

main "$@"
