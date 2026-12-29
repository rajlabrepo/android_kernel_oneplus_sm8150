#!/system/bin/sh
# BilluHunter OxygenOS 12.1 F.22 - vendor overlay (stock-first)
# F.22 vendor is EROFS and has no vendor_dlkm. Rebuilt vendor modules
# (signed for this kernel) are bind-mounted over the stock paths at
# post-fs-data, before vendor init insmods them. Audio is built into
# the kernel, so only the 7 non-audio vendor modules live here.
# WLAN stays bind-only (vendor init loads it on boot, proven path);
# the other 6 are also insmodded here if not already loaded, because
# their stock trigger may already have passed. Every step logs and
# continues on failure - one module must never block the rest.
# Rollback is disabling/removing this module; vendor is never modified.
# English only (release rule).

MODDIR=${0%/*}
LOGDIR=/data/local/billuhunter-logs
LOG=$LOGDIR/vendor-modules.log
QLOG=$LOGDIR/qcacld-optionb.log
mkdir -p $LOGDIR
log() { echo "$(date '+%Y-%m-%d %H:%M:%S') vendor-modules: $*" >> $LOG; }
qlog() { echo "$(date '+%Y-%m-%d %H:%M:%S') qcacld-optionb: $*" >> $QLOG; }

VENDOR_LIST="tspp.ko rdbg.ko mpq-adapter.ko mpq-dmx-hw-plugin.ko wil6210.ko msm_11ad_proxy.ko qca_cld3_wlan.ko"

log "=== start (pid $$) ==="
BB=/data/adb/ksu/bin/busybox
[ -x $BB ] || BB=""

# Phase 1: bind every rebuilt module over its stock vendor path.
for name in $VENDOR_LIST; do
  SRC=$MODDIR/system/vendor/lib/modules/$name
  DST=/vendor/lib/modules/$name
  if [ ! -f "$SRC" ]; then
    log "FAIL: rebuilt module missing in zip: $name"
    continue
  fi
  if [ ! -f "$DST" ]; then
    log "FAIL: stock vendor path missing: $DST - nothing bound"
    continue
  fi
  chcon u:object_r:vendor_file:s0 "$SRC" >> $LOG 2>&1 \
    && log "chcon vendor_file OK: $name" \
    || log "FAIL: chcon vendor_file failed: $name - insmod may be denied, check avc"
  chmod 644 "$SRC" 2>/dev/null
  if grep -q " $DST " /proc/self/mountinfo; then
    log "already bound: $name"
  elif mount -o bind "$SRC" "$DST" >> $LOG 2>&1; then
    log "bind OK: $name"
    [ -n "$BB" ] && $BB mount --make-private "$DST" >> $LOG 2>&1 \
      && log "bind made private: $name" \
      || log "WARN: make-private skipped/failed: $name"
  else
    log "FAIL: bind mount failed: $name - stock module will be rejected by signature"
    continue
  fi
  AFTER=$(md5sum $DST 2>/dev/null | cut -d' ' -f1)
  SRC_MD5=$(md5sum $SRC 2>/dev/null | cut -d' ' -f1)
  if [ "$AFTER" = "$SRC_MD5" ]; then
    log "SUCCESS: rebuilt module in place: $name (md5 $AFTER)"
    [ "$name" = "qca_cld3_wlan.ko" ] && qlog "SUCCESS: patched driver in place before vendor insmod (md5 $AFTER)"
  else
    log "FAIL: hash after bind mismatch: $name dst=$AFTER src=$SRC_MD5"
  fi
done

# Phase 2: insmod the 6 non-WLAN modules if not already loaded.
# Internal names use underscores; check /proc/modules first.
for name in $VENDOR_LIST; do
  [ "$name" = "qca_cld3_wlan.ko" ] && continue # vendor init loads WLAN on boot
  internal=$(echo "${name%.ko}" | tr '-' '_')
  if grep -q "^$internal " /proc/modules 2>/dev/null; then
    log "already loaded: $internal"
    continue
  fi
  DST=/vendor/lib/modules/$name
  if insmod "$DST" >> $LOG 2>&1; then
    log "insmod OK: $name"
  else
    log "FAIL: insmod failed: $name - vendor init may still load it on boot, check dmesg/avc"
  fi
done

log "=== end ==="
exit 0
