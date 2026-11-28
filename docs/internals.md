#### Main CRC script

```bash
if [[ "$1" == "path" ]]; then
    if [[ "$2" == "on" ]]; then
        [[ ":$PATH:" != *":$HOME/c/bin:"* ]] &&
            export PATH="$HOME/c/bin:$PATH"

    elif [[ "$2" == "off" ]]; then
        local new_path=":$PATH:"
        new_path="${new_path//:$HOME\/c\/bin:/:}"
        new_path="${new_path#:}"
        export PATH="${new_path%:}"
else
        if [[ ":$PATH:" == *":$HOME/c/bin:"* ]]; then
            local new_path=":$PATH:"
            new_path="${new_path//:$HOME\/c\/bin:/:}"
            new_path="${new_path#:}"
            export PATH="${new_path%:}"
            printf "c/bin removed from PATH\n"
        else
            [[ ":$PATH:" != *":$HOME/c/bin:"* ]] &&
            export PATH="$HOME/c/bin:$PATH"
            printf "c/bin added to PATH\n"
        fi
    fi

```
This code is technical jargon, but basically it will add or remove your compiled packages from PATH. If you type `crc path on`, it adds your packages to PATH. if you type `crc path off`, it removes them from PATH. However, if you simply just type `crc path`, it will toggle whether it is added or removed.

```bash
if [[ "$1" == "off" ]]; then
    unset CENV
    local new_path=":$PATH:"

    new_path="${new_path//:$HOME\/c\/bin:/:}"
    new_path="${new_path//:$HOME\/c\/tools:/:}"
    new_path="${new_path//:$HOME\/c\/tools\/sh:/:}"

    new_path="${new_path#:}"
    export PATH="${new_path%:}"
    printf "\nCRC has been deactivated.\n"
    cd ~
    unset -f crc
    return 0
  fi

```
This script reads `crc off` and will remove the variable CENV from your terminal, remove your compiled binaries from PATH, and return "CRC has been deactivated.", mover your current working directory to ~, and remove the CRC function from PATH.

```bash
 if [[ "$1" == "-p" || "$1" == "--choose-projects" ]]; then
  local project_list=$({ ls -1 "$HOME/c/source/projects"; ls -1 "$HOME/c/source/oneoffs"; } | sort )
  local pretty_project_list=$(printf '%s\n' "$project_list" | nl -w2 -s') ')
  printf "\nProjects:\n%s\n" "$pretty_project_list"
  read -r -p "Enter the project number: " project
  [[ "$project" =~ ^[1-9][0-9]*$ ]] || { printf "Invalid selection.\n"; return 1; }
  local selected_line=$(sed -n "${project}p" <<< "$project_list")
  [[ -z "$selected_line" ]] && { printf "Project number out of range.\n"; return 1; }
  if [ -d "$HOME/c/source/projects/$selected_line" ]; then
    local project_path="$HOME/c/source/projects/$selected_line"
elif [ -d "$HOME/c/source/oneoffs/$selected_line" ]; then
    local project_path="$HOME/c/source/oneoffs/$selected_line"
else
    printf "Project listed, but not found.\nFolder may have been moved or deleted.\n"
    return 1
fi

frames=(
  "⌬ ⠇⠀ Opening $selected_line..."
  "⌬ ⠓⠀ Opening $selected_line..."
  "⌬ ⠑⠄ Opening $selected_line..."
  "⌬ ⠐⢄ Opening $selected_line..."
  "⌬ ⠀⢤ Opening $selected_line..."
  "⌬ ⠀⢰ Opening $selected_line..."
  "⌬ ⠀⠸ Opening $selected_line..."
  "⌬ ⠀⠚ Opening $selected_line..."
  "⌬ ⠠⠊ Opening $selected_line..."
  "⌬ ⡠⠂ Opening $selected_line..."
  "⌬ ⡤⠀ Opening $selected_line..."
  "⌬ ⡆⠀ Opening $selected_line..."
)

for _ in {1..2}; do
  for frame in "${frames[@]}"; do
    printf "\r\033[K%s" "$frame"
    sleep 0.08
  done
done
printf "\n"

cd "$project_path" || {
    clear
    printf "\033[31mFailed to enter project directory.\033[0m\n"
    return 1
}
clear
printf "\033[32m✓ Done.\033[0m\n"
fi
return 0

}
```
Built in project selector. This script will get the projects listed in `~/c/source/projects`, or `~/c/source/oneoffs` and ask which project you would like to open. Includes error parsing to make sure project is opened or figure out why not.

```bash
shload() {
    local wdstate
    wdstate=$(pwd)

    cd "$HOME/c/tools" || return 1

    source ./cbin || return 1

    cd "$wdstate" || return 1
}
```
Not clean, but will load all of the specified Bash functions such as `cbin`. (not recommended, will have to patch CRC manually to add each function file. Use one file for specific functions instead.)

```bash
cextrun() {
        bash -n "$HOME/c/tools/sh/.loaded_tools" || {
        printf "Generated file syntax error:\n"
        bash -n "$HOME/c/tools/sh/.loaded_tools"
        return 1
        }

        source "$HOME/c/tools/sh/.loaded_tools" || {
        printf "\033[31m✗ Extension load failed.\033[0m\n"
        return 1
}

    printf "\033[32m✓ Extensions loaded.\033[0m\n"
}
```
Low-level syntactical checking for all extensions.

```bash
cload() {

    exts=$(find "$HOME/c/tools" -maxdepth 1 -type f -name '*.op' | wc -l)

    {
        printf "#!/bin/bash\nc() {\n" > "$HOME/c/tools/sh/.loaded_tools"

        for file in "$HOME"/c/tools/*.op; do
            [[ -f "$file" ]] || continue

            bash -n "$file" || {
             printf "/bin/bash found parse errors in %s\n" "$file"
             exit 1
            }
            cat "$file" >> "$HOME/c/tools/sh/.loaded_tools"
            printf '\n' >> "$HOME/c/tools/sh/.loaded_tools"
        done
        printf '\n}\n' >> "$HOME/c/tools/sh/.loaded_tools"
    } &

    loader_pid=$!

    frames=(
      "⌬ ⠇⠀ Loading tools, scripts and extensions..."
      "⌬ ⠓⠀ Loading tools, scripts and extensions..."
      "⌬ ⠑⠄ Loading tools, scripts and extensions..."
      "⌬ ⠐⢄ Loading tools, scripts and extensions..."
      "⌬ ⠀⢤ Loading tools, scripts and extensions..."
      "⌬ ⠀⢰ Loading tools, scripts and extensions..."
      "⌬ ⠀⠸ Loading tools, scripts and extensions..."
      "⌬ ⠀⠚ Loading tools, scripts and extensions..."
      "⌬ ⠠⠊ Loading tools, scripts and extensions..."
      "⌬ ⡠⠂ Loading tools, scripts and extensions..."
      "⌬ ⡤⠀ Loading tools, scripts and extensions..."
      "⌬ ⡆⠀ Loading tools, scripts and extensions..."
    )

    while kill -0 "$loader_pid" 2>/dev/null; do
        for frame in "${frames[@]}"; do
            kill -0 "$loader_pid" 2>/dev/null || break

            printf "\r\033[K%s" "$frame"
            sleep 0.08
        done
    done

wait "$loader_pid"
status=$?

 if (( status != 0 )); then
    printf "\r\033[K⌬ ✗ Load failed\n"
    return 1
 fi
clear
  printf "\r\033[K⌬ ✓ Loaded %s extensions\n" "$exts"
  sleep 1
  clear
  cextrun
```
Loads all extensions into the central .loaded_tools file. This happens by clearing the file, appending each `*.op` file to the function, and closing it with a closing bracket.
