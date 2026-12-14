dir="$HOME/Pictures/Screenshots"
tmp=$(mktemp --suffix=.png)
trap 'rm -f "$tmp"' EXIT

# Select area and capture (exit if cancelled)
maim -s "$tmp" || exit 1
[ -s "$tmp" ] || exit 1

# Copy to clipboard
xclip -selection clipboard -t image/png -i "$tmp"

# Ask whether to save (Esc counts as no)
choice=$(printf 'Yes\nNo\n' | rofi -dmenu -i -p "Save screenshot?") || exit 0

if [ "$choice" = "Yes" ]; then
    mkdir -p "$dir"
    file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
    cp "$tmp" "$file"
    notify-send "Screenshot saved" "$file" 2>/dev/null || true
fi
