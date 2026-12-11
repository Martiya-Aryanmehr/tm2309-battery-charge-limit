# v2 patch archive and validation series

This directory contains the v2 cover letter and original patch messages
submitted on 2026-12-10, plus corrected working copies used for local strict
applicability checks.

## Working series order

1. `0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch`
2. `0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch`

The `series` file records this order. The original cover letter is archived
as `0000-cover-letter.patch`.

## Original submitted messages

The exact submitted patch messages are preserved unchanged under
`submitted/`:

- `submitted/0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch`
- `submitted/0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch`

The top-level patch files are corrected local validation copies. Patch 1 had
two context-only whitespace differences corrected (one missing tab and one
missing space); patch 2 had one missing space corrected. Neither working copy
has been submitted to the mailing list. The original messages remain
available byte-for-byte in `submitted/`.

## Validation

The CI script applies the top-level working series using strict
`git apply --check --whitespace=error`, without ignoring whitespace
differences. See [the testing report](../../docs/TESTING.md).

A successful applicability check does not compile the kernel, perform static
analysis, or replace runtime testing on the TM2309 hardware. It also does not
imply maintainer acceptance of the battery series.
