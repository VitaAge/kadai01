#!/bin/bash
# SPDX-FileCopyrightText: 2026 Yamada Itsuki
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo "${1}行目のテスト失敗"
        res=1
}

res=0

### NORMAL INPUT (ALL) ###
out=$(seq 5 | ./toukei)
[ "$?" = 0 ] || ng "$LINENO"
expected="5
15
3
3
1
5
1.41421"
[ "${out}" = "${expected}" ] || ng "$LINENO"

### NORMAL INPUT (OPTIONS) ###
out=$(seq 5 | ./toukei --mean)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "3" ] || ng "$LINENO"

out=$(seq 4 | ./toukei --median)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "2.5" ] || ng "$LINENO"

out=$(printf -- "-10\n0\n10\n" | ./toukei --sum)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0" ] || ng "$LINENO"

### STRANGE INPUT ###
out=$(echo "あ" | ./toukei 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo "" | ./toukei 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(seq 5 | ./toukei --unknown 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo "OK"
exit $res
