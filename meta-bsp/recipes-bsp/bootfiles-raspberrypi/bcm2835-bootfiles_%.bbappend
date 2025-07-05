FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://config.txt"

do_deploy:append() {
    cat >${DEPLOYDIR}/config.txt <<EOF
# NOTE: be careful when changing this file!
#
# Venus OS uses an A/B firmware update: there are two boot partitions, and
# two copies of the rootfs. They switch together by /recover/autoboot.txt
# and u-boot uses that to select the corresponding rootfs. By default your
# changes are lost on an update. Unless:
#
# - You put your overlays in overlays/user and use dtoverlay=user/<name>.
# - You make config in config-user.txt.
# - You make config at the end of this file, below the line
# "# --- Your own settings below this line are kept over updates ---".
#
# The first bootloader (bootcode.bin or the EEPROM loader) doesn't read
# config-user.txt, so settings for those must be changed at the bottom
# of this file. The documented ones are:
#
# bootcode_delay,
# gpu_mem, gpu_mem_256, gpu_mem_512, gpu_mem_1024,
# total_mem,
# sdram_freq,
# start_x, start_debug, start_file, fixup_file,
# uart_2ndstage.

EOF
    cat ${UNPACKDIR}/config.txt >>${DEPLOYDIR}/config.txt
    cat >>${DEPLOYDIR}/config.txt <<EOF

[all]
include config-user.txt

# --- Your own settings below this line are kept over updates ---
EOF
    chmod 640 ${DEPLOYDIR}/config.txt
    echo "dwc_otg.lpm_enable=0 console=serial0,115200 usb-storage.delay_use=20" > ${DEPLOYDIR}/cmdline.txt
}
