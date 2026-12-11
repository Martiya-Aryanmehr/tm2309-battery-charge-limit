# v2 submission record

- Submitted: 2026-12-10, 14:55:46–14:55:48 UTC.
- Mailing list: `platform-driver-x86@vger.kernel.org`.
- Version: `[PATCH v2 0/2]`.
- Base commit: `651456dcd86b1c066076ab895490e8557e2dcf9e` on the
  `platform-drivers-x86` `for-next` branch.
- Message-IDs:
  - Cover letter: `<20261210145548.28536-1-Martiya.ar@gmail.com>`
  - Patch 1/2: `<20261210145548.28536-2-Martiya.ar@gmail.com>`
  - Patch 2/2: `<20261210145548.28536-3-Martiya.ar@gmail.com>`

SMTP accepted the messages. This is evidence of successful submission, **not**
maintainer acceptance, application to a review branch, or upstream merge.

The battery patch series was prepared on top of the separate TM2309
platform-profile change. The profile patch is tracked in
[tm2309-linux-support](https://github.com/Martiya-Aryanmehr/tm2309-linux-support)
and its maintainer application to a local review branch was confirmed on
2026-12-01. The battery series itself remains a separate, independently
reviewable contribution; its first patch expects the profile change in the
source tree.

## Series contents

1. `platform/x86: bitland-mifs-wmi: add feature flags for attributes`
   - Adds a model-specific supported-feature bitmask.
   - Uses feature flags for optional sysfs attributes and keyboard LED support.
   - Marks keyboard mode and keyboard LED unavailable on TM2309.
2. `platform/x86: bitland-mifs-wmi: add TM2309 charge limit support`
   - Adds ACPI battery-hook integration for BAT0.
   - Exposes Standard and Long Life through `POWER_SUPPLY_PROP_CHARGE_TYPES`.
   - Long Life maps to the firmware's fixed 80% charge limit.
   - Delays the power-supply change notification to allow the ACPI battery
     state cache to update.

## v2 changes

- Split the original change into a two-patch series.
- Added a bitmask-based model quirk for optional features.
- Replaced battery protocol magic numbers with named macros.
- Used `guard(mutex)` / `scoped_guard(mutex)` for battery locking.
- Removed dynamic keyboard-mode probing in favor of the TM2309 feature quirk.
- Sorted headers.

## Archive provenance and local validation corrections

The exact patch 1 and patch 2 messages submitted on 2026-12-10 are preserved
unchanged under `patches/v2/submitted/`:

- [Submitted patch 1](../patches/v2/submitted/0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch)
- [Submitted patch 2](../patches/v2/submitted/0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch)

The top-level patch files under `patches/v2/` are corrected local validation
copies. Patch 1 had two context-only whitespace differences corrected: one
missing tab in the removed keyboard-brightness notifier line and one missing
space before `&laptop_profile_ops`. Patch 2 had one missing space before
`&laptop_profile_ops`. Neither corrected copy has been emailed or otherwise
submitted as a new revision. The original cover letter remains unchanged.

## Related project

The independent platform-profile patch is maintained in
[tm2309-linux-support](https://github.com/Martiya-Aryanmehr/tm2309-linux-support).
The two patch series have different scopes and independent upstream status.
