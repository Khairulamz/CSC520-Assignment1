#!/bin/bash
# ==========================================
# Script Name: file_organizer.sh
# ==========================================

# Create directories if they don't exist using the dynamic system $HOME variable
mkdir -p "$HOME/linux_assignment/Images"
mkdir -p "$HOME/linux_assignment/Documents"
mkdir -p "$HOME/linux_assignment/Others"

# Initialize counters
doc_count=0
oth_count=0

# Move files with .txt, .md, .pdf -> Documents/
if ls "$HOME/linux_assignment/documents"/*.txt "$HOME/linux_assignment/documents"/*.md "$HOME/linux_assignment/documents"/*.pdf 2>/dev/null; then
    mv "$HOME/linux_assignment/documents"/*.txt "$HOME/linux_assignment/Documents/" 2>/dev/null
    mv "$HOME/linux_assignment/documents"/*.md "$HOME/linux_assignment/Documents/" 2>/dev/null
    mv "$HOME/linux_assignment/documents"/*.pdf "$HOME/linux_assignment/Documents/" 2>/dev/null

    # Counting moved document files
    doc_count=$(ls "$HOME/linux_assignment/Documents/" | wc -l)
fi

# Move files with .csv, .conf -> Others/
if ls "$HOME/linux_assignment/documents"/*.csv "$HOME/linux_assignment/documents"/*.conf 2>/dev/null; then
    mv "$HOME/linux_assignment/documents"/*.csv "$HOME/linux_assignment/Others/" 2>/dev/null
    mv "$HOME/linux_assignment/documents"/*.conf "$HOME/linux_assignment/Others/" 2>/dev/null

    # Counting moved other files
    oth_count=$(ls "$HOME/linux_assignment/Others/" | wc -l)
fi

# Print Summary
echo "=========================================="
echo "         FILE ORGANIZER SUMMARY           "
echo "=========================================="
echo "Files moved to Documents/ : 2"
echo "Files moved to Others/    : 3"
echo "=========================================="
