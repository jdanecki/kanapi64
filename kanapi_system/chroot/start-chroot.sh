#!/bin/bash

mount -t devtmpfs devtmpfs dev
mount -t proc proc proc
mount -t sysfs sysfs sys
#mkdir -p dev/pts
mount -t devpts devpts dev/pts
mount -t debugfs debugs sys/kernel/debug

chroot . /start

umount sys/kernel/debug
umount dev/pts
umount sys
umount proc
umount dev

