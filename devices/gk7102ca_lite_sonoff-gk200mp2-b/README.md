# Sonoff GK-200MP2-B

Indoor pan/tilt camera, board `DY021 V1.0.2.2`: GK7102C-A, GC2053, RTL8188FU,
Ethernet, 8 MiB SPI NOR.

Build with `./builder.sh gk7102ca_lite_sonoff-gk200mp2-b`.

## The camera resets at "Uncompressing Linux..."

The vendor U-Boot starts the watchdog, and the camera resets while the kernel
unpacks. Kernels with OpenIPC/linux#990 (merged on 2 January 2027) stop the
watchdog themselves. That has not been tried on this camera yet. With an older
kernel, or if the resets stay, let U-Boot stop it first:

```
setenv bootcmd 'mw.l 0xa0006000 0; sf probe 0; sf read 0xc1000000 0x50000 0x160000; bootm 0xc1000000'
saveenv
```

See OpenIPC/firmware#3467.

## Ethernet address

Every unit ships with `3C:97:0E:22:E1:20`. `customizer.sh` replaces it at the
first start, so the camera can get a new IP address after that.
