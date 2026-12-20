#!/usr/bin/env bash

#couleur dans le terminal
if [[ "$TERM" != "dumb" && -t 1 ]]; then
    WGT_RESET='\[\033[0m\]'
    WGT_RED='\[\033[0;31m\]'
    WGT_GREEN='\[\033[0;32m\]'
    WGT_YELLOW='\[\033[0;33m\]'
    WGT_BLUE='\[\033[0;34m\]'
    WGT_PURPLE='\[\033[0;35m\]'
    WGT_CYAN='\[\033[0;36m\]'
    WGT_WHITE='\[\033[0;37m\]'
    WGT_BOLD='\[\033[1m\]'
else
    WGT_RESET=''
    WGT_RED=''
    WGT_GREEN=''
    WGT_YELLOW=''
    WGT_BLUE=''
    WGT_PURPLE=''
    WGT_CYAN=''
    WGT_WHITE=''
    WGT_BOLD=''
fi