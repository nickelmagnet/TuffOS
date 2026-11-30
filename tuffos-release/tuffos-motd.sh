# tuffOS login banner. Login shells only. Set TUFFOS_QUIET=1 to silence it.
case $- in *i*) ;; *) return 0 ;; esac
[ -n "${TUFFOS_QUIET:-}" ] && return 0

printf '\n  Ts so tuff ...\n\n'
