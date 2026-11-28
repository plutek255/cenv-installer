#
# Regular cron jobs for the cenv-installer package.
#
0 4	* * *	root	[ -x /usr/bin/cenv-installer_maintenance ] && /usr/bin/cenv-installer_maintenance
