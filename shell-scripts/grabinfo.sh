#!/bin/bash

# This is a beginner test script to grab info such as system messages that present errors and command history from a Linux device.
# ITERATION 1: This script will append to a log file named sysinfo.log.

printf '%s\n' "-----" >> sysinfo.log
printf "$(date): Script execution. Part One, Error up to Critical System Messages.\n" >> sysinfo.log
printf '%s\n' "-----" >> sysinfo.log
dmesg -H -T --level=err+ >> sysinfo.log

printf '%s\n' "-----" >> sysinfo.log
printf "Part Two, Daemon System Messages.\n" >> sysinfo.log
printf '%s\n' "-----" >> sysinfo.log
dmesg -H -T --facility=daemon >> sysinfo.log

printf '%s\n' "-----" >> sysinfo.log
printf "Part Three, OS release information.\n" >> sysinfo.log
printf '%s\n' "-----" >> sysinfo.log
cat /etc/os-release >> sysinfo.log


printf '%s\n' "-----" >> sysinfo.log
printf "Part Four, Command History using Sudo keyword.\n" >> sysinfo.log
printf '%s\n' "-----" >> sysinfo.log
cat ~/.bash_history | grep sudo >> sysinfo.log
