.TH CENV 1 "November 2026" "CENV" "User Commands"

.SH NAME
cenv \- initialize and manage the CENV development environment

.SH SYNOPSIS
.B cenv
.RI [ command ]

.SH DESCRIPTION
CENV is a development environment for C projects.

The command initializes the CENV environment and
changes the current working directory to the user's
CENV workspace.

.SH COMMANDS

.TP
.B path
Toggle the cenv binary directory in PATH.

.TP
.B path on
Add the cenv binary directory to PATH.

.TP
.B path off
Remove the cenv binary directory from PATH.

.TP
.B off
Deactivate CRC and unload the CENV environment.

.TP
.B -p
.TP
.B --choose-projects
Open the project selector.

.SH FILES

.TP
.I ~/c
Main CENV workspace.

.TP
.I ~/c/tools
Extensions and support tools.

.TP
.I ~/c/source/projects
Managed projects.

.TP
.I ~/c/source/oneoffs
One-off projects.

.SH SEE ALSO
.BR cenv (5)

.SH AUTHOR
Eric Little
