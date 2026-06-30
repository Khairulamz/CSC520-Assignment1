#!/bin/bash

# ==============================================================================
# Script Name: create_student_folders.sh
# Description: Automatically creates a nested directory structure for student 
#              submissions based on the specific tab-delimited student list.
# ==============================================================================

# Define base paths
BASE_DIR="$HOME/linux_assignment"
INPUT_FILE="$BASE_DIR/student_list.txt"
SUBMISSIONS_DIR="$BASE_DIR/student_submissions"
LOG_FILE="$BASE_DIR/logs/folder_creation.log"

# Ensure the logs directory exists
mkdir -p "$BASE_DIR/logs"

# Function to log messages with a timestamp (Requirement 5d)
log_message() {
    local message="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $message" >> "$LOG_FILE"
}

# 1. Error Handling: Check if the input file exists (Requirement 5e)
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file '$INPUT_FILE' not found!" >&2
    log_message "ERROR: Input file missing."
    exit 1
fi

# Create the main submissions directory if it doesn't exist (Requirement 2)
mkdir -p "$SUBMISSIONS_DIR"

# Initialize tracking counters and arrays for the final summary
total_students=0
declare -A unique_groups

echo "Processing student list... Please wait."
log_message "Started folder creation process."

# 2. Read the input file line by line (Tab-separated values)
# Using IFS=$'\t' to split columns correctly
while IFS=$'\t' read -r no matric name class group || [ -n "$no" ]; do
    
    # Trim leading/trailing whitespace from essential variables
    no=$(echo "$no" | xargs)
    matric=$(echo "$matric" | xargs)
    group=$(echo "$group" | xargs)

    # Requirement 5a: Skip the header row, empty lines, or malformed data
    if [ "$no" = "No" ] || [ -z "$no" ] || [ -z "$matric" ] || [ -z "$group" ]; then
        log_message "SKIPPED/MALFORMED: Skipped line (Header or invalid row data)."
        continue
    fi

    # Make sure 'no' and 'group' are numeric to filter out broken multiline name fragments
    if [[ ! "$no" =~ ^[0-9]+$ ]] || [[ ! "$group" =~ ^[0-9]+$ ]]; then
        log_message "SKIPPED/MALFORMED: Line does not follow standard numbering structure."
        continue
    fi

    # Prepend "Group_" to the group number (Requirement 3a / 5b)
    # E.g., group "1" becomes "Group_1"
    group_name_sanitized="Group_${group}"

    # Define paths for the specific group and student folders
    group_folder="$SUBMISSIONS_DIR/$group_name_sanitized"
    student_folder="$group_folder/$matric"

    # Create the folders if they do not exist
    if [ ! -d "$student_folder" ]; then
        mkdir -p "$student_folder"
        log_message "CREATED: $group_name_sanitized/$matric"
    else
        log_message "EXISTS: $group_name_sanitized/$matric already exists."
    fi

    # Track metrics for the summary
    ((total_students++))
    unique_groups["$group_name_sanitized"]=1

done < "$INPUT_FILE"

# Calculate total number of groups
total_groups=${#unique_groups[@]}

# 3. Requirement 5c: Print a summary at the end
echo "=================================================="
echo "                PROCESS SUMMARY                   "
echo "=================================================="
echo "Total students processed : $total_students"
echo "Number of groups created : $total_groups"
echo "List of all groups created:"
# Sort the group output numerically for a cleaner presentation
for group in $(echo "${!unique_groups[@]}" | tr ' ' '\n' | sort -V); do
    echo " - $group"
done
echo "=================================================="

log_message "Finished folder creation process. Total students: $total_students, Groups: $total_groups."
