DESCRIPTION = "Custom SHT31 Sensor Driver"
SECTION = "kernel/modules"
LICENSE = "CLOSED"
LIC_FILES_CHKSUM = ""

SRC_URI = "file://sht31_custom.c \
	   file://Makefile"

S = "${WORKDIR}"

inherit module

PROVIDES:${PN} += "kernel-module-sht31-custom"

