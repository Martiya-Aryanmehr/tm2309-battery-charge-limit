# Testing

## Reported hardware validation

The v2 cover letter records testing on a Xiaomi Redmi Book Pro 16 2024
(TM2309), including:

- Building the in-tree driver against `platform-drivers-x86` `for-next` at
  `651456dcd86b1c066076ab895490e8557e2dcf9e`.
- Selecting `Standard` and `Long Life` through
  `/sys/class/power_supply/BAT0/charge_types`.
- Confirming that `Long Life` enforces the firmware's 80% charge limit.

These are the tests reported with the submitted patch series. Keep new results
separate and include the exact kernel revision, driver source, commands, and
unmodified output.

## Manual verification after building the patch

Inspect the available interface:

```bash
cat /sys/class/power_supply/BAT0/charge_types
cat /sys/class/power_supply/BAT0/charge_type
```

Select a mode (requires appropriate privileges):

```bash
echo Standard | sudo tee /sys/class/power_supply/BAT0/charge_type
echo Long Life | sudo tee /sys/class/power_supply/BAT0/charge_type
```

Then re-read `charge_type` and observe charging behavior. Do not infer success
from a successful write alone; confirm the reported mode and the actual charge
limit behavior.

## Automated patch applicability

Run from the repository root:

```bash
bash scripts/check-patches.sh
```

The GitHub Actions workflow runs the same check. This validates patch
applicability against the recorded base files; it does not compile the kernel
or replace hardware testing.

## Patch-context caveat

The archived patch messages are byte-for-byte copies of the v2 messages sent on
2026-12-10. During repository validation, strict application of patch 1 failed
at the keyboard-brightness notifier hunk because its context indentation differs
by one tab from the pinned profile-enabled source snapshot.

The CI check therefore uses Git's `--ignore-space-change` option for patch
application. It verifies that both patches apply when that context-only
indentation difference is ignored; it is **not** a strict whitespace-exact
application check. The submitted patch files have not been edited to hide or
silently repair this discrepancy. A corrected revision should be prepared and
sent as a new patch version if the maintainers request it or if the series is
resubmitted.
