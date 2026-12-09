# Changes

## yue2-v0.1.0-rc16

- Pin ABC Studio v0.4.8, which adds "키 옮기기": the whole score moves to another key, with notes, chord names and key signature together, and `% verse`/`% chorus` marks stay in an unedited score. YuE2 follows the key of the score, so a key written only in Style does not change it.
- ABC Studio v0.4.8 was released without a passing cross-vendor review, at the owner's request. Known limits are listed in its changelog.

## yue2-v0.1.0-rc15

- Pin ABC Studio v0.4.7. Its SheetSage2 check refused every RTX 40 card ("sm_89 인데 설치된 Torch 는 ... 만 담고 있습니다"): official Torch builds list sm_86 and sm_90 but not sm_89, and the check required an exact name. It now follows CUDA's compatibility rule (sm_86 kernels run on sm_89; other generations need PTX). RTX 50 against an sm_90-only build is still refused. Reported on an RTX 4080 SUPER.
- Also ships ABC Studio's "이 악보 쓰기" target fix (v0.4.6 was never tagged).

## yue2-v0.1.0-rc14

- Expose `max_tokens` on both song generation nodes, defaulting to the existing 9000. Pass the limit to semantic sampling; low limits may truncate a song and do not guarantee that an out-of-memory error is resolved.
- Pin ABC Studio v0.4.5 so its generator preserves optional upstream inputs and inherits execution. Keep old widget order and old prompts without the new input.
- Recognize the rc13 bridge when upgrading, so existing users receive the new control without replacing their setup.

## yue2-v0.1.0-rc13

- Roll back completed node changes and new runtimes, settings and workflow files if a later install step or final environment audit fails. Preserve existing SheetSage2 runtimes by moving them aside before rebuilding; reuse installations that pass their check.
- Clean failed first-install staging directories. Keep verified models, resumable downloads and caches for retry; remove corrupt YuE2 partial downloads. Keep pip caches under `user/2bz-yue2/pip-cache` and ignore inherited pip target/prefix settings for SheetSage2.
- Keep a recovery journal and backups if file locks prevent rollback. Refuse another install while recovery is pending. Force-kill and power-loss recovery is manual, not guaranteed automatic.
- Print overall `INSTALLED` only after the final audit and commit. Keep the original install error visible if the package audit also fails.

## yue2-v0.1.0-rc12

- A folder held open by another program stops the ABC Studio or bridge swap with a Korean message: close ComfyUI and any Explorer, terminal or editor window in that folder, then rerun. Before this, Windows surfaced a raw `PermissionError: [WinError 5]`. The existing folder was intact then and still is.
- Refuse to start while this ComfyUI's `main.py` is running, before any download, hash check or file change. Detection uses the process path, not a port, so a different ComfyUI on the same PC is left alone. It is skipped when psutil is unavailable.
- Swap ABC Studio at the start of installation instead of after the 7.8GB weight check, so a locked folder fails within seconds.
- START-HERE, the workflow note and the README now say to close ComfyUI before running the installer, not only after `INSTALLED`.

## yue2-v0.1.0-rc11

- Say what the installer is doing during the two stretches that printed nothing. After the folder pickers it printed one line and then imported ComfyUI's Torch, which reads a multi-gigabyte install and can take over a minute on a cold cache, so the window looked frozen. Recording the installed package list was silent for the same reason, and a source archive was only named after it finished downloading.
- Force the installer's own output to UTF-8. On an English Windows the console encodes cp1252, which has no Hangul, so any Korean line raised UnicodeEncodeError and killed the install instead of printing the advice. The launcher passes -X utf8, but nothing guarantees the launcher is what ran it.

## yue2-v0.1.0-rc10

- Pin ABC Studio v0.4.4, which adds a key picker to the editor. Major and minor keys plus "no key signature" can now be chosen directly; previously a key only arrived from an opened file or a transcription. Choosing a key changes the key signature alone, never the pitches, and the piano roll dims rows outside the chosen key.
- The same pin drops the documentation demo audio from installed copies. v0.4.2 carried about 20MB of Aegukga MP3s for the GitHub Pages player into every custom_nodes folder; the archive is back to 92,710 bytes from 18,242,956.
- The rc9 RTX 50 fix is reported working by the two people who hit the failure.
- Existing runtimes, model weights and saved workflows remain reusable.

## yue2-v0.1.0-rc9

- Pin ABC Studio v0.4.2: install a Torch build that carries RTX 50 (sm_120) kernels. The previous cu126 build had none, so transcription installed successfully and then failed on the first model call with "no kernel image is available for execution on the device".
- Replace an already installed Torch whose CUDA build differs. pip treats 2.8.0+cu126 as satisfying torch==2.8.0 and would otherwise keep the wrong build.
- Check the GPU against the installed Torch architecture list and run one real CUDA kernel before reporting success. The previous check only asked torch.cuda.is_available(), which stays true on a card the build has no kernels for.
- Set the console to UTF-8 so Korean guidance stays readable on a code page 949 console.
- Existing runtimes, model weights and saved workflows remain reusable.

## yue2-v0.1.0-rc8

- Pin ABC Studio v0.4.1: retry transient Windows status-file replacement failures during transcription.
- Preserve recognition and backup upgrades for official v0.4.0 installations.
- Existing runtimes, model weights and saved workflows remain reusable.

## yue2-v0.1.0-rc7

- Pin ABC Studio v0.4.0 with official SheetSage2/MERT2 transcription of instrumental and vocal melodies.
- Install a separate Python 3.11 / Torch 2.8.0 runtime; do not add audio packages to ComfyUI Python.
- Support whole-song analysis with overlapping windows, per-part previews, lossless unedited ABC transfer, and responsive editor fixes.
- Recognize and back up official ABC v0.2.0 and v0.3.0 installations during upgrade.

## yue2-v0.1.0-rc6

- Pin ABC Studio v0.3.0 and its verified archive hash; include song transcription and explicit instrument/vocal microphone routing.
- Upgrade recognized v0.2.0 installations with backup outside custom_nodes and rollback. Preserve current versions; stop on customized or unknown ABC files.
- Plan audio dependencies with every existing ComfyUI package constrained, reject replacements, download wheels first and add only absent packages without dependency resolution during installation.
- Verify host audio imports, WAV I/O and pYIN before reporting installation success. Keep YuE2 model/runtime and existing workflow settings.

## yue2-v0.1.0-rc5

- Relay worker output to the ComfyUI console while retaining each job's generation.log.
- Show native node progress text immediately, including five-second heartbeats during silent preparation.
- Report generated tokens for open-ended music generation and actual step/chunk progress for synthesis/decoding.
- Upgrade recognized rc4 bridges with backup and rollback; preserve customized code, setup, models, runtime and shared Torch.
- Fix the packaged workflow's stale rc3 download link and Torch 2.10-only label.

## yue2-v0.1.0-rc4

- Warn on Torch versions other than 2.10 and test real loader imports instead of refusing installation.
- Share ComfyUI CUDA Torch. Install only missing/incompatible additional packages into the subprocess runtime with resolver and source builds disabled; reject Torch/CUDA package targets.
- Record all ComfyUI package versions, locations and RECORD hashes before/after, including failed installations; fail with a warning on changes.
- Fix clean installation: pinned upstream source contains `src/yue2`, not a `ComfyUI-YuE2` node pack. Ship and install the repository subprocess bridge.
- Remove the bridge's host-side soundfile dependency, transfer audio through NumPy, and accept the ABC argument supplied by ABC Studio v0.2.0.
- Check actual model/VAE loader imports, shared Torch path, tokenizer and pipeline initialization before reporting readiness.
- Leave pynvml and nvidia-ml-py untouched. No separate Torch installation or Torch downgrade.

## yue2-v0.1.0-rc3

- `toobusy-abc-studio` is now pinned to release `v0.2.0` instead of tracking `main`, so two machines installing on different days get the same package.
- Every source archive download is checked against a pinned sha256. A half-written zip left by an interrupted run used to be reported as `VERIFIED` on its filename alone and installed as-is; it is now discarded and fetched again.
- Install flow now keeps pre-installed `ComfyUI-YuE2` and `toobusy-abc-studio` packages and installs only missing components.
- `YuE2_Music.json` now uses `YuE2LocalGenerateWithABC` with optional `abc` input for ABC Studio integration.
- Installer now installs official upstream ComfyUI-YuE2 source and `toobusy-abc-studio` package (separate node package) instead of local patched node copy.
- Check flow now validates YuE2, ABC Studio package, and new workflow file presence.

## yue2-v0.1.0-rc2

- Synchronize the packaged workflow notes with the current canvas installer guide.
- Link installation steps, folder selection, setup checks and troubleshooting directly from the workflow.
- Generation code and settings are unchanged; omit the author-PC installed status from the public copy.

## yue2-v0.1.0-rc1

- Add Windows folder-picker installer and isolated YuE2 runtime using existing ComfyUI CUDA Torch.
- Download pinned official source and model files with SHA256 verification and resumable partial downloads.
- Add three local music nodes, Korean promo-rap workflow, setup checker and Korean guide.
- Preserve existing node installations and mismatched model files instead of overwriting them.
- Scope first release to Torch 2.10.x; clean-machine and portable end-to-end coverage remains incomplete.
