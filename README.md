# TWRP nevada fixed — GitHub Actions build

Push-ready bundle. On push (or manual run) GitHub Actions syncs the
TWRP 12.1 minimal manifest, clones the crabcakes97 alpha nevada tree
into `device/motorola/nevada`, applies the patches in `patches/`
(recovery.fstab, twrp.flags, BoardConfig additions), builds
`vendorbootimage`, checks `vendor_boot.img` is <= 67108864 bytes
(64 MiB), and uploads it as the `vendor_boot-nevada` artifact.

**UNVERIFIED:** this workflow has not been run on GitHub yet.
First run may need fixes — disk space / dependency names are the
usual failure points. Check the Actions log if it goes red.

**BACK UP `vendor_boot_a` on the phone before flashing any build.**
Keep your current working TWRP image. Test touch immediately after
first boot (linelength flag history — see README-FIX.md).

## Push it

1. On GitHub, create a new empty repo, e.g. `twrp-nevada-fixed`
   (no README/.gitignore — this bundle has its own).
2. Unzip this bundle, then inside the folder:

   ```
   git init -b main
   git add -A
   git commit -m "TWRP nevada fixes + Actions vendor_boot build"
   git remote add origin https://github.com/YOURNAME/twrp-nevada-fixed.git
   git push -u origin main
   ```

   Phone-only? GitHub web upload also works: create repo, then
   "uploading an existing file", drag in everything **including the
   `.github` folder** (file managers sometimes hide dotfolders —
   if `.github/workflows/build-twrp.yml` does not land in the repo,
   nothing will build).
3. Open the repo's **Actions** tab. The push starts
   "Build TWRP vendor_boot (nevada)" automatically; you can also
   hit **Run workflow** manually.
4. When it goes green, download the `vendor_boot-nevada` artifact
   from the run page — that's `vendor_boot.img` + its sha256.
5. Verify the sha256, back up current `vendor_boot_a`, then flash:
   `fastboot flash vendor_boot_a vendor_boot.img`

## What's in here

- `.github/workflows/build-twrp.yml` — the build
- `patches/recovery.fstab` — no AVB verify on system, nofail product
- `patches/twrp.flags` — raw `_image` entries for logical partitions
- `patches/BoardConfig-additions.mk` — linelength (garbled text),
  lptools/lpdump/fastbootd, correct super size + dynamic list
- `README-FIX.md` — full diagnosis and labels (verified/probable/unverified)
