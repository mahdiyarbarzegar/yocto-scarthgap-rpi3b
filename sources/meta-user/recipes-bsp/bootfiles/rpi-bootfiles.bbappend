do_deploy() {
	install -d ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}

	for file in ${USER_RPI_FIRMWARE_BOOTFILES}; do
		cp ${S}/${file} ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}
	done

    	# Add stamp in deploy directory
    	touch ${DEPLOYDIR}/${BOOTFILES_DIR_NAME}/${PN}-${PV}.stamp
}
