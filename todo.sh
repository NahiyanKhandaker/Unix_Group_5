#!/usr/bin/env bash
# todo.sh — Command-line To-Do List Manager
# CS11005 UNIX Systems — Group 5
# See SPEC.md for the agreed interface.

set -u

LIST_NAME=""
ACTION=""
DUE=""
PRIORITY=""
TAG=""
SORT=""
REPEAT=""
ARGS=()

# ---------- Person 1: argument parsing and helpers ----------

usage() {
    cat <<'EOF'
Usage:
  ./todo.sh --list NAME --add "Title" [--due YYYY-MM-DD] [--priority high|medium|low]
            [--tag tag1,tag2] [--repeat daily|weekly|monthly]
  ./todo.sh --list NAME --modify ID [--due YYYY-MM-DD] [--priority ...] [--tag ...]
  ./todo.sh --list NAME --delete ID
  ./todo.sh --list NAME --complete ID
  ./todo.sh --list NAME --view [--priority ...] [--tag ...] [--sort due|priority]
  ./todo.sh --list NAME --search "keyword"
  ./todo.sh --help
EOF
}

parse_args() {
    while [ $# -gt 0 ]; do
        case "$1" in
            --list)      LIST_NAME="$2"; shift 2 ;;
            --add)       ACTION="add";      ARGS+=("$2"); shift 2 ;;
            --modify)    ACTION="modify";   ARGS+=("$2"); shift 2 ;;
            --delete)    ACTION="delete";   ARGS+=("$2"); shift 2 ;;
            --complete)  ACTION="complete"; ARGS+=("$2"); shift 2 ;;
            --search)    ACTION="search";   ARGS+=("$2"); shift 2 ;;
            --view)      ACTION="view"; shift ;;
            --due)       DUE="$2"; shift 2 ;;
            --priority)  PRIORITY="$2"; shift 2 ;;
            --tag)       TAG="$2"; shift 2 ;;
            --sort)      SORT="$2"; shift 2 ;;
            --repeat)    REPEAT="$2"; shift 2 ;;
            --help)      usage; exit 0 ;;
            *) echo "Error: unknown option $1" >&2; usage; exit 1 ;;
        esac
    done
    if [ -z "$LIST_NAME" ]; then
        echo "Error: --list NAME is required" >&2
        exit 1
    fi
}

get_list_file() {
    mkdir -p lists
    echo "lists/${LIST_NAME}.txt"
}

# ---------- Person 2: CRUD ----------

add_task()       { echo "TODO(Person 2): add_task $*"; }
modify_task()    { echo "TODO(Person 2): modify_task $*"; }
delete_task()    { echo "TODO(Person 2): delete_task $*"; }
complete_task()  { echo "TODO(Person 2): complete_task $*"; }

# ---------- Person 3: dates and recurrence ----------

next_due_date()  { echo "TODO(Person 3): next_due_date $*"; }
is_overdue()     { echo "TODO(Person 3): is_overdue $*"; }

# ---------- Person 4: display, filter, sort, search ----------

view_tasks()     { echo "TODO(Person 4): view_tasks $*"; }
filter_tasks()   { echo "TODO(Person 4): filter_tasks $*"; }
sort_tasks()     { echo "TODO(Person 4): sort_tasks $*"; }
search_tasks()   { echo "TODO(Person 4): search_tasks $*"; }

# ---------- Person 6: bonus ----------

archive_task()   { echo "TODO(Person 6): archive_task $*"; }

# ---------- Main dispatcher (Person 1) ----------

main() {
    parse_args "$@"
    LIST_FILE=$(get_list_file)
    case "$ACTION" in
        add)      add_task "${ARGS[@]}" ;;
        modify)   modify_task "${ARGS[@]}" "$DUE" "$PRIORITY" "$TAG" ;;
        delete)   delete_task "${ARGS[@]}" ;;
        complete) complete_task "${ARGS[@]}" ;;
        view)     view_tasks "$PRIORITY" "$TAG" "$SORT" ;;
        search)   search_tasks "${ARGS[@]}" ;;
        "")       echo "Error: no action given" >&2; usage; exit 1 ;;
    esac
}

main "$@"
