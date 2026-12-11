# v2 patch archive and validation series

This directory contains the v2 cover letter and patch messages submitted on
2026-12-10, plus the working series used for local strict applicability checks.

## Working series order

1. `0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch`
2. `0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch`

The `series` file records this order. The cover letter is archived separately
as `0000-cover-letter.patch`.

## Original submitted message

The exact patch 1 message as sent is preserved unchanged at:

`submitted/0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch`

The top-level patch 1 file is a corrected local validation copy. Two
context-only whitespace differences were corrected: one missing tab in the
removed notifier line and one missing space in the probe-function context.
The corrected copy has not been submitted to the mailing list.

Patch 2 and the cover letter remain the original submitted messages.

## Validation

The CI script applies the top-level working series using strict
`git apply --check --whitespace=error`, without ignoring whitespace
differences. See [the testing report](../../docs/TESTING.md).

A successful applicability check does not compile the kernel, perform static
analysis, or replace runtime testing on the TM2309 hardware. It also does not
imply maintainer acceptance of the battery series.
