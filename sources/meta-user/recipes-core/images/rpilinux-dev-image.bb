DESCRIPTION = "Raspberrypi development image"
LICENSE = "MIT"

# Inherit core-image class for basic image generation
inherit core-image

WKS_FILE = "rpi3b-wic-dev.wks"

# Install Standard Libraries
IMAGE_INSTALL:append = " libstdc++ mtd-utils"

# Install Debug tools libraries
IMAGE_INSTALL:append = " ethtool"

# Install Open SSH Libraries & Tools
IMAGE_INSTALL:append = " openssh-keygen openssh-scp openssh-ssh openssh-sshd openssh"

# Install Audio Stack Libraries & Tools
IMAGE_INSTALL:append = " libao alsa-lib alsa-utils libvorbis vorbis-tools libogg"

# Install Hardware Stack Libraries & Tools
IMAGE_INSTALL:append = " libgpiod libgpiod-tools"
