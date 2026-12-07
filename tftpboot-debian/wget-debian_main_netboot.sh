#! /bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable $TFTP_DIRECTORY
# configured in /etc/default/tftpd-hpa

cd ${TFTP_DIRECTORY}

printAndLogMessage "### DOWNLOAD ${NETBOOT_TAR_FILE} from ${DEBIAN_MIRROR_SERVER}${NETBOOT_PATH} ###"
printAndLogMessage "wget -P ${TFTP_DIRECTORY} ${DEBIAN_MIRROR_SERVER}${NETBOOT_PATH}"
wget -P ${TFTP_DIRECTORY} ${DEBIAN_MIRROR_SERVER}${NETBOOT_PATH}/${NETBOOT_TAR_FILE}

printAndLogMessage "### EXTRACT ${NETBOOT_TAR_FILE}"
printAndLogMessage "tar -xf ${NETBOOT_TAR_FILE}"
tar -xf ${NETBOOT_TAR_FILE}

