# EAR `.bin` to `.wav` Converter (Legacy MATLAB)

Archived MATLAB script (originally written in 2015 for legacy MATLAB versions) to batch-convert raw binary (`.BIN`) acoustic recordings from Ecological Acoustic Recorders (EAR) into normalized `.wav` audio files.

> **Looking for the open-source Python version?** See **[ear-bin-to-wav](https://github.com)** for a dependency-free Python 3 script that runs without a proprietary MATLAB license.
> ## Also Available on Codeberg

Mirrors of both the open-source Python version and the legacy MATLAB version are hosted on [Codeberg](https://codeberg.org/heatherspence):

* **Python version (recommended):** [codeberg.org/heatherspence/ear-bin-to-wav](https://codeberg.org/heatherspence/ear-bin-to-wav) — A dependency-free Python 3 script for converting raw `.bin` EAR recordings to `.wav` files without a MATLAB license.
* **Legacy MATLAB version:** [codeberg.org/heatherspence/pam-matlab-legacy](https://codeberg.org/heatherspence/pam-matlab-legacy) — The original 2015 MATLAB script, archived for historical reproducibility.

## Why This Is Shared
Historical passive acoustic monitoring (PAM) workflows often rely on legacy proprietary scripts written during field deployments. Sharing this script openly preserves reproducibility for older datasets while illustrating the transition toward open, accessible Python tooling for ocean soundscape research.

## Compatibility & Notes
- **Legacy MATLAB (R2007–R2015a):** Uses `wavwrite()`, which was removed in MATLAB R2015b.
- **Modern MATLAB (R2012b+):** Comment out the `wavwrite(...)` line and uncomment the `audiowrite(...)` line.
- **Normalization:** Divides signal amplitude by `max(abs(w))` to prevent clipping during `.wav` export (note that relative received levels across files are normalized per file).
- **Sample Rate:** Update `sample_rate` (`64000` Hz, `80000` Hz, etc.) to match your specific EAR deployment settings.

## Author
Dr. Heather Spence — [HeatherSpence.net](https://heatherspence.net)

