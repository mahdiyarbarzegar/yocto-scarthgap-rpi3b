DESCRIPTION = "A test app to test chardev device driver"
SECTION = "user/apps"
LICENSE = "CLOSED"

SRC_URI = " \
            file://test_chardev.c \
            file://CMakeLists.txt \
            "

S = "${WORKDIR}"

inherit cmake

do_install() {
  install -d ${D}${bindir}
  install -m 0755 test_chardev ${D}${bindir}
}