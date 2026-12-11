# Xiaomi Redmi Book Pro 16 2024 (TM2309) — Battery Charge Limit

This repository tracks the **separate v2 two-patch series** submitted to the Linux
platform-driver-x86 maintainers on 2026-12-10.

The series adds per-model feature flags and exposes the TM2309 firmware's
Standard / Long Life (80% charge limit) selection through the power-supply
`CHARGE_TYPES` interface.

## Submission status

- **Status:** submitted for maintainer review; acceptance is not confirmed.
- **Version:** v2, 2 patches.
- **Base:** `651456dcd86b1c066076ab895490e8557e2dcf9e` on
  platform-drivers-x86 `for-next`.
- **Mailing-list Message-IDs:**
  - `<20261210145548.28536-1-Martiya.ar@gmail.com>`
  - `<20261210145548.28536-2-Martiya.ar@gmail.com>`
  - `<20261210145548.28536-3-Martiya.ar@gmail.com>`

SMTP acceptance confirms message submission only; it does not mean the
maintainers accepted the patches.

## Patch series

See [patches/v2](patches/v2/):

- [Original cover letter](patches/v2/0000-cover-letter.patch)
- [Exact patch 1/2 — feature flags](patches/v2/0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch)
- [Exact patch 2/2 — battery charge limit](patches/v2/0002-platform-x86-bitland-mifs-wmi-add-tm2309-charge-limit-support.patch)
- [Series order](patches/v2/series)
- [Archive notes](patches/v2/README.md)

All three original email messages (cover letter and two patches) are archived.

The archived patch files are preserved as sent. Do not edit them in place;
submit a new patch revision if changes are needed.

## Documentation

- [Submission and design](docs/SUBMISSION.md)
- [Testing](docs/TESTING.md)
- [Patch applicability check](scripts/check-patches.sh)

## Scope

This repository is intentionally limited to the battery charge-limit series.
The separately submitted platform-profile patch is tracked in
[tm2309-linux-support](https://github.com/Martiya-Aryanmehr/tm2309-linux-support).
