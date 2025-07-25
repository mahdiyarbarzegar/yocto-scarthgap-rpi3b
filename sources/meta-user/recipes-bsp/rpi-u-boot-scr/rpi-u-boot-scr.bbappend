FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " file://boot.cmd.dev.in"

do_compile:append() {
	sed -e 's/@@KERNEL_IMAGETYPE@@/${KERNEL_IMAGETYPE}/' \
	    -e 's/@@KERNEL_BOOTCMD@@/${KERNEL_BOOTCMD}/' \
	    -e 's/@@USER_UBOOT_IPADDR@@/${USER_UBOOT_IPADDR}/' \
	    -e 's/@@USER_UBOOT_SERVERIP@@/${USER_UBOOT_SERVERIP}/' \
	    -e 's/@@USER_UBOOT_GATEWAYIP@@/${USER_UBOOT_GATEWAYIP}/' \
	    -e 's#@@USER_UBOOT_NFSROOT@@#${USER_UBOOT_NFSROOT}#' \
	    -e 's#@@USER_UBOOT_TFTP_KERNEL_PATH@@#${USER_UBOOT_TFTP_KERNEL_PATH}#' \
	    "${WORKDIR}/boot.cmd.dev.in" > "${WORKDIR}/boot.cmd"

	mkimage -A ${UBOOT_ARCH} -T script -C none -n "Boot script" -d "${WORKDIR}/boot.cmd" boot.scr
}
