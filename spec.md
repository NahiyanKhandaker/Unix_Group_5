# SPEC.md — Team Contract

**Read this before writing any code.** Any change to this file must be agreed in the group chat first.

## 1. Storage format

- Each list is a file: `lists/<listname>.txt`
- One task per line, pipe-delimited, **no pipes allowed inside fields**:
ID|Title|DueDate|Priority|Tags|Status|Recurrence

text

- Example `lists/work.txt`:
1|Finish report|2024-12-01|high|work,presentation|incomplete|none

2|Buy groceries|2024-11-10|medium|personal,shopping|incomplete|weekly

text

- Field rules:
- `ID` — integer, unique within the list, never reused
- `Title` — free text, no `|`
- `DueDate` — `YYYY-MM-DD` or empty if none
- `Priority` — `high` | `medium` | `low`
- `Tags` — comma-separated, no spaces, or empty
- `Status` — `incomplete` | `complete`
- `Recurrence` — `none` | `daily` | `weekly` | `monthly`

## 2. Commands (agreed interface)

```bash
./todo.sh --list <name> --add "Title" [--due YYYY-MM-DD] [--priority high|medium|low] [--tag tag1,tag2] [--repeat daily|weekly|monthly]
./todo.sh --list <name> --modify <id> [--due YYYY-MM-DD] [--priority ...] [--tag ...]
./todo.sh --list <name> --delete <id>
./todo.sh --list <name> --complete <id>
./todo.sh --list <name> --view [--priority ...] [--tag ...] [--sort due|priority]
./todo.sh --list <name> --search "keyword"
./todo.sh --help
