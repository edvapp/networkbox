#! /bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable $TFTP_DIRECTORY
# configured in /etc/default/tftpd-hpa

INSTALL_SCRIPT_DIR=$(pwd)

cd ${TFTP_DIRECTORY}/debian-installer/amd64

cd versions

for VERSION in ${VERSION_LIST};
do

    cd ${VERSION}
    printAndLogMessage "### REMOVE old kernel & old initrd"
    rm -v linux
    rm -v initrd.gz
    cd ..

done

cd ${INSTALL_SCRIPT_DIR}

/bin/bash ./wget-debian_versions_kernel_and_initrd.sh
#/bin/bash ./update-firmware.sh

