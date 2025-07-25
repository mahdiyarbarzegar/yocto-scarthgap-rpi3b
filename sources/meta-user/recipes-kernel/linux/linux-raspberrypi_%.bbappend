FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://dt-user-overlay.dts"
SRC_URI += "file://dt-overlay.patch"
SRC_URI:append:rpilinux-dev = " file://kernel-dev.cfg"
SRC_URI:append:rpilinux-prd = " file://kernel-prd.cfg"

inherit kernel-fitimage

do_patch:append() {
	cp ${WORKDIR}/dt-user-overlay.dts ${S}/arch/${ARCH}/boot/dts/overlays/
}

do_compile:append() {
	oe_runmake dtbs
}

do_install:append() {
	install -d ${D}/boot/overlays
	install -Dm 0644 ${B}/arch/${ARCH}/boot/dts/overlays/dt-user.dtbo ${D}/boot/overlays
}

FILES:${PN} += "boot/overlays/dt-user.dtbo"
