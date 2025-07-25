DESCRIPTION = "Simple Hello Kernel Module"
SECTION = "kernel/modules"
LICENSE = "CLOSED"
LIC_FILES_CHKSUM = ""

SRC_URI = "file://hello.c \
	   file://Makefile"

S = "${WORKDIR}"

inherit module

PROVIDES:${PN} += "kernel-module-hello"

