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

The GitHub Actions workflow runs the same check. This validates strict,
whitespace-exact patch applicability against the recorded base files; it does
not compile the kernel or replace hardware testing.

## Submitted archives versus corrected validation copies

The exact patch 1 and patch 2 messages sent on 2026-12-10 are preserved
unchanged under `patches/v2/submitted/`.

Strict validation found context-only whitespace mismatches relative to the
pinned profile-enabled source:

- Patch 1: one missing tab in the removed keyboard-brightness notifier line,
  and one missing space before `&laptop_profile_ops` in the probe hunk.
- Patch 2: one missing space before `&laptop_profile_ops` in the probe hunk.

The top-level patch files under `patches/v2/` are corrected local validation
copies. Their context now matches the pinned source exactly. The submitted
originals remain preserved separately. Neither corrected copy has been sent
to the mailing list or represented as a new submission or maintainer-reviewed
revision. The cover letter remains unchanged.

The CI script uses strict `git apply --check --whitespace=error` and
`git apply --whitespace=error`; it does not ignore whitespace differences.
