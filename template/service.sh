#!/system/bin/sh
MODDIR=${0%/*}
load_module() {
  insmod "$MODDIR/modules/$1"
}

load_module libcurve25519-generic.ko
load_module libcurve25519.ko
load_module libblake2s-generic.ko
load_module libblake2s.ko
load_module chacha-neon.ko
load_module poly1305-neon.ko
load_module libchacha20poly1305.ko
load_module wireguard.ko
