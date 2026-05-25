#!/usr/bin/env bash
errors=();
source "$(dirname "${0}")/test_common.sh";

if [[ "$(uname -s)" =~ (MSYS|MINGW|CYGWIN) ]]; then
  [ -f "${TFENV_ROOT}/bin/tfenv.cmd" ] || error_and_proceed 'missing tfenv.cmd wrapper';
  [ -f "${TFENV_ROOT}/bin/terraform.cmd" ] || error_and_proceed 'missing terraform.cmd wrapper';
fi;

finish_tests 'windows_wrappers';
