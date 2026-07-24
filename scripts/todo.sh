#!/usr/bin/env bash

# File where tasks will be saved
TODO_FILE=".todo_list.txt"

# Ensure the file exists
touch "$TODO_FILE"

# Function to display the list
show_tasks() {
    echo ""
    echo "=========================================="
    echo "             MY TO-DO LIST                "
    echo "=========================================="
    
    if [ ! -s "$TODO_FILE" ]; then
        echo " (No tasks found! Your list is empty) "
    else
        # Read the file line-by-line with line numbers
        nl -w2 -s". " "$TODO_FILE"
    fi
    echo "=========================================="
    echo ""
}

# Function to add a task
add_task() {
    read -rp "Enter new task description: " task_desc
    if [ -n "$task_desc" ]; then
        echo "[ ] $task_desc" >> "$TODO_FILE"
        echo "-> Task added successfully!"
    else
        echo "-> Task description cannot be empty!"
    fi
}

# Function to mark a task as completed
mark_done() {
    if [ ! -s "$TODO_FILE" ]; then
        echo "-> No tasks available to complete."
        return
    fi
    
    show_tasks
    read -rp "Enter the task number to mark as DONE: " task_num
    
    # Validate if input is a valid number
    if [[ "$task_num" =~ ^[0-9]+$ ]] && [ "$task_num" -le "$(wc -l < "$TODO_FILE")" ] && [ "$task_num" -gt 0 ]; then
        # Replace [ ] with [X] on the chosen line number using sed
        sed -i "${task_num}s/\[ \]/\[X\]/" "$TODO_FILE"
        echo "-> Task #$task_num marked as complete!"
    else
        echo "-> Invalid task number."
    fi
}

# Function to delete a task
delete_task() {
    if [ ! -s "$TODO_FILE" ]; then
        echo "-> No tasks available to delete."
        return
    fi

    show_tasks
    read -rp "Enter the task number to DELETE: " task_num
    
    if [[ "$task_num" =~ ^[0-9]+$ ]] && [ "$task_num" -le "$(wc -l < "$TODO_FILE")" ] && [ "$task_num" -gt 0 ]; then
        # Delete the specific line from the file using sed
        sed -i "${task_num}d" "$TODO_FILE"
        echo "-> Task #$task_num removed!"
    else
        echo "-> Invalid task number."
    fi
}

# Main Application Menu Loop
while true; do
    show_tasks
    echo "1. Add Task"
    echo "2. Mark Task as Done"
    echo "3. Delete Task"
    echo "4. Exit"
    echo "------------------------------------------"
    read -rp "Choose an option [1-4]: " choice

    case $choice in
        1) add_task ;;
        2) mark_done ;;
        3) delete_task ;;
        4) echo "Goodbye!"; exit 0 ;;
        *) echo "Invalid choice! Please select 1, 2, 3, or 4." ;;
    esac
    
    sleep 1
done
