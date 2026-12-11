# Exact v2 patch archive

This directory contains the exact cover letter and two patch messages submitted
on 2026-12-10. The patch files are preserved as sent; do not edit them in place.

## Order

1. `0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch`
2. `0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch`

The `series` file records this order. The cover letter is archived separately
as `0000-cover-letter.patch`.

## Important validation note

Patch 1 has a one-tab context-indentation discrepancy in the keyboard
brightness notifier hunk relative to the pinned profile-enabled source
snapshot. Strict application fails at that hunk; the repository CI uses
`git apply --ignore-space-change` and reports that both patches apply with
that whitespace difference ignored. See [the testing note](../../docs/TESTING.md).

This does not change the archived sent messages or claim that maintainers have
accepted the series.
