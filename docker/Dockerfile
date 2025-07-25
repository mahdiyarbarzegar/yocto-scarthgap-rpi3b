FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN dpkg --add-architecture i386 && \
	apt-get update && \
	apt-get install -y \
    	build-essential \
    	chrpath \
    	diffstat \
    	gawk \
    	python3 \
    	python3-pip \
    	python3-pexpect \
    	python3-git \
    	python3-jinja2 \
    	python3-subunit \
    	xz-utils \
    	zip \
    	unzip \
    	zstd \
    	wget \
    	curl \
    	git \
    	sudo \
    	lsb-release \
    	libncurses5 \
    	libncursesw5 \
    	libtinfo5 \
    	libglib2.0-dev \
    	libtool \
    	libtool-bin \
    	libssl-dev \
    	libpam0g-dev \
    	liblz4-tool \
    	libarchive-tools \
    	lzop \
    	zlib1g:i386 \
    	libstdc++6:i386 \
    	libz-dev \
    	lib32z1 \
    	lib32stdc++6 \
    	lib32gcc-s1 \
    	gcc-multilib \
    	g++-multilib \
    	cpio \
    	file \
    	texinfo \
    	locales && \
	locale-gen en_US.UTF-8 && \
    	update-locale LANG=en_US.UTF-8 && \
    	apt-get clean && rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

RUN useradd -ms /bin/bash builder && echo "docker ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER builder
WORKDIR /home/builder

CMD ["/bin/bash"]
