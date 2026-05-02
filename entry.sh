#!/bin/sh

if [[ -z "${LESSPASS_MASTER_PASSWORD}" ]]; then
    FILE_NAME='LESSPASS_MASTER_PASSWORD'
    MASTER_RUN=$(find /run/secrets/ -iname "${FILE_NAME}" 2>/dev/null | head -n1)
    MASTER_ETC=$(find /etc/lesspass/ -iname "${FILE_NAME}" 2>/dev/null | head -n1)
    if [[ -f "${MASTER_RUN}" ]]; then
        export LESSPASS_MASTER_PASSWORD=$(cat "${MASTER_RUN}")
    elif [[ -f "${MASTER_ETC}" ]]; then
        export LESSPASS_MASTER_PASSWORD=$(cat "${MASTER_ETC}")
    fi
    unset LESSPASS_MASTER_PASSWORD
fi

if command -v "$1" >/dev/null 2>&1; then
    cmd=$1
    shift
    $cmd $@
else
    lesspass $@
fi
