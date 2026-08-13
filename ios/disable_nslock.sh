#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 [file path]"
    exit 1
}

if [[ $# -lt 1 ]]; then
    usage
fi

if [[ "$(uname -m)" == arm64 ]]; then
    export PATH="/opt/homebrew/bin:$PATH"
fi
ISSUES=$(rg --column -tswift '\b(NSLock|NSRecursiveLock|NSCondition|os_unfair_lock(_t|_lock)?|pthread_mutex_t|DispatchSemaphore)\b' "$1" | cut -d' ' -f1)

for issue in ${ISSUES};
do echo "${issue}" warning: Forbidden usage of Locking mechanism. Please use @Lock instead
done
exit 0