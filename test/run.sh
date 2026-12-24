#!/bin/sh
# Check the guide against your own Doom Emacs. Opens a throwaway Emacs session.
cd "$(dirname "$0")/.." || exit 1
rm -f test/report.txt
emacs -nw ${EMACSDIR:+--init-directory="$EMACSDIR"} -l "$PWD/test/check-bindings.el"
status=$?
grep -v '^ok\|^bound\|^skip' test/report.txt
exit $status
