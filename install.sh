#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/Evo-creative/Trailblazer_Elation_GrubTheme.git"
THEMES_DIR="/usr/share/grub/themes"
GRUB_DEFAULT_FILE="/etc/default/grub"

if [ "${EUID:-$(id -u)}" -eq 0 ]; then
    SUDO=""
else
    SUDO="sudo"
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

# 1. Select character
while true; do
    echo "Select character:"
    echo "  0) Stella"
    echo "  1) Caelus"
    read -r -p "Enter 0 or 1: " character_choice
    case "$character_choice" in
        0) character="Stella"; break ;;
        1) character="Caelus"; break ;;
        *) echo "Invalid input. Please enter 0 or 1." ;;
    esac
done

# 2. Select language
while true; do
    echo "Select language:"
    echo "  0) cn"
    echo "  1) en"
    echo "  2) jp"
    read -r -p "Enter 0, 1 or 2: " language_choice
    case "$language_choice" in
        0) language="cn"; break ;;
        1) language="en"; break ;;
        2) language="jp"; break ;;
        *) echo "Invalid input. Please enter 0, 1 or 2." ;;
    esac
done

# 3. Whether to edit /etc/default/grub
while true; do
    echo "Automatically edit /etc/default/grub?"
    echo "  0) No"
    echo "  1) Yes"
    read -r -p "Enter 0 or 1: " edit_grub_choice
    case "$edit_grub_choice" in
        0) edit_grub="no"; break ;;
        1) edit_grub="yes"; break ;;
        *) echo "Invalid input. Please enter 0 or 1." ;;
    esac
done

THEME_NAME="${character} • Elation_${language}"

# 4. Fetch theme from repository
echo "Fetching theme from repository..."
git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo" >/dev/null 2>&1

THEME_SRC="$TMP_DIR/repo/assets/$THEME_NAME"
if [ ! -d "$THEME_SRC" ]; then
    echo "Error: theme directory not found in repository: assets/$THEME_NAME" >&2
    exit 1
fi

# 5. Install theme
$SUDO mkdir -p "$THEMES_DIR"
$SUDO rm -rf "${THEMES_DIR:?}/$THEME_NAME"
$SUDO cp -a "$THEME_SRC" "$THEMES_DIR/$THEME_NAME"

THEME_TXT="$THEMES_DIR/$THEME_NAME/theme.txt"
if [ ! -f "$THEME_TXT" ]; then
    echo "Error: $THEME_TXT not found after installation" >&2
    exit 1
fi

# 6. Edit /etc/default/grub if requested
if [ "$edit_grub" = "yes" ]; then
    if [ ! -f "$GRUB_DEFAULT_FILE" ]; then
        echo "Error: $GRUB_DEFAULT_FILE does not exist" >&2
        exit 1
    fi

    BACKUP_FILE="${GRUB_DEFAULT_FILE}.bak.$(date +%Y%m%d-%H%M%S)"
    $SUDO cp -a "$GRUB_DEFAULT_FILE" "$BACKUP_FILE"

    NEW_CONTENT="$TMP_DIR/grub.new"
    COMMENTED_FILE="$TMP_DIR/commented.lines"
    : > "$COMMENTED_FILE"

    NEW_LINE_NUMBER="$(awk 'END { print NR + 1 }' "$GRUB_DEFAULT_FILE")"

    awk -v theme_line="GRUB_THEME=\"$THEME_TXT\"" -v commented_file="$COMMENTED_FILE" '
        /^[[:space:]]*GRUB_THEME=/ {
            printf "# %s\n", $0
            print NR >> commented_file
            next
        }
        { print }
        END {
            print theme_line
        }
    ' "$GRUB_DEFAULT_FILE" > "$NEW_CONTENT"

    $SUDO cp "$NEW_CONTENT" "$GRUB_DEFAULT_FILE"

    echo
    echo "===== Installation Result ====="
    echo "Backup saved to: $BACKUP_FILE"
    echo "Theme installed at: $THEMES_DIR/$THEME_NAME"
    echo "Wrote line ${NEW_LINE_NUMBER} in $GRUB_DEFAULT_FILE: GRUB_THEME=\"$THEME_TXT\""
    if [ -s "$COMMENTED_FILE" ]; then
        while IFS= read -r line_no; do
            echo "Commented out existing theme setting at line ${line_no}"
        done < "$COMMENTED_FILE"
    else
        echo "No existing theme setting found to comment out"
    fi
else
    echo
    echo "===== Installation Result ====="
    echo "Theme installed at: $THEMES_DIR/$THEME_NAME"
    echo "$GRUB_DEFAULT_FILE was not modified"
fi
