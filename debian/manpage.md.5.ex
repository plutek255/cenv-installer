% cenv(5) | File Types
%
% "November 28 2026"

### EXAMPLE .OP SCRIPT
```bash
if [[ "$2" == "foobar" ]]; then
# Return exact subcommand to user
printf 'You have typed \e[34m"%s"\e[0m as a second argument.\n' "$2"
return 0
fi
```
