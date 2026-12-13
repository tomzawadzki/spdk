#!/usr/bin/env bash
#  SPDX-License-Identifier: BSD-3-Clause
#  Copyright (C) 2022 Intel Corporation
#  All rights reserved.
#

testdir=$(readlink -f "$(dirname "$0")")
rootdir=$(readlink -f "$testdir/../../")
source "$rootdir/test/common/autotest_common.sh"

export PYTHON_NO_BUILD_ISOLATION=y

run_test "rpm_packaging" "$testdir/rpm/rpm.sh"
run_test "python_packaging" "$testdir/python/python.sh"
