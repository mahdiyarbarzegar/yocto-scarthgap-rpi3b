SUMMARY = "Raspberrypi development image"

WKS_FILE = "rpi3b-wic-dev.wks"

require recipes-core/images/core-image-minimal.bb

#IMAGE_INSTALL:append = " fit-image"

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
