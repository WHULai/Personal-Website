#!/bin/bash

# Post-build script to set up symlinks for direct file access
# This allows CSS and JS assets to load when opening HTML files directly

DIST_DIR="./dist"

echo "Setting up symlinks for direct file access..."

# Create symlinks to _astro directory in subdirectories
for subdir in posts notes tags series; do
    if [ -d "$DIST_DIR/$subdir" ]; then
        echo "Creating symlink in $subdir/"
        ln -sf ../_astro "$DIST_DIR/$subdir/_astro"
    fi
done

# Handle nested directories like /tags/[tag]/ and /posts/[slug]/
find "$DIST_DIR" -type d -mindepth 2 -maxdepth 3 | while read -r dir; do
    # Calculate relative path to _astro based on depth
    depth=$(echo "$dir" | sed "s|$DIST_DIR||" | tr -cd '/' | wc -c)
    if [ "$depth" -eq 2 ]; then
        # Two levels deep, need ../../_astro
        ln -sf ../../_astro "$dir/_astro" 2>/dev/null
        echo "Created deep symlink in $(basename "$dir")/"
    fi
done

echo "Symlinks setup complete!"
echo ""
echo "You can now open HTML files directly in your browser:"
echo "- Main page: open $DIST_DIR/index.html"  
echo "- Blog page: open $DIST_DIR/posts/index.html"
echo "- Notes page: open $DIST_DIR/notes/index.html"
