SUMMARY = "Raspberrypi production image"

WKS_FILE = "rpi3b-wic-prd.wks"

require recipes-core/images/core-image-minimal.bb

# Install Standard Libraries
IMAGE_INSTALL:append = " libstdc++ mtd-utils"

# Install Audio Stack Libraries & Tools
IMAGE_INSTALL:append = " libao alsa-lib alsa-utils libvorbis vorbis-tools libogg"

# Install Hardware Stack Libraries & Tools
IMAGE_INSTALL:append = " libgpiod libgpiod-tools"
