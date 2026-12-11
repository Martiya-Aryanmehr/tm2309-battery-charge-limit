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

## Submitted archive versus corrected validation copy

The original patch 1 message sent on 2026-12-10 is preserved unchanged at
`patches/v2/submitted/0001-platform-x86-bitland-mifs-wmi-add-feature-flags-for-attributes.patch`.

During validation, its keyboard-brightness notifier hunk was found to have one
fewer tab in a removed context line than the pinned profile-enabled source.
That caused strict `git apply` to fail at that hunk.

The working patch 1 at the top level of `patches/v2/` is a corrected local
validation copy: the removed context line now matches the pinned source
indentation. The submitted original remains preserved separately. The corrected
copy has **not** been sent to the mailing list and is not represented as a new
submission or maintainer-reviewed revision.

The CI script now uses strict `git apply --check --whitespace=error` and
`git apply --whitespace=error`; it no longer ignores whitespace differences.
