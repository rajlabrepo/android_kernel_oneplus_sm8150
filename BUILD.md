# Building (OnePlus 7T Pro, hotdog)
Source: OnePlusOSS `sm8150_s_12.1` (OxygenOS 12.1, kernel 4.14.180).
Put your own stock F.22 `boot.img` in the repo root as `stock-f22-boot.img`, then build with `f22-stock.config` (exact commands and toolchains: see `.github/workflows/tree-build.yml`).
Outputs: `stock-boot.img` (fastboot test-boot) and `stock-kernel.zip` (TWRP flash).
Test first with `fastboot boot stock-boot.img` — it writes nothing and reverts on reboot; back up your stock boot before flashing anything.
