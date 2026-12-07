#! /bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable ${TFTP_DIRECTORY}
# configured in /etc/default/tftpd-hpa

cd ${TFTP_DIRECTORY}/debian-installer/amd64

if [ ! -d versions ];
then 
    printAndLogMessage "### REMOVE kernel & initrd from original netboot and install versions kernel ###"
    rm -v linux
    rm -v initrd.gz
    printAndLogMessage "### CREATE directory versions for versions kernels & initrds ###"
    mkdir -v versions
fi

cd versions

for VERSION in ${VERSION_LIST};
do

    if [ ! -d ${VERSION} ];
    then
        mkdir -v ${VERSION}
    fi

    cd ${VERSION}

    DOWNLOAD_PATH="${DEBIAN_MIRROR_SERVER}${NETBOOT_PATH_FRONT}/${VERSION}${NETBOOT_PATH_END}/debian-installer/amd64/"

    printAndLogMessage "### DOWNLOAD linux from ${DOWNLOAD_PATH} ###"
    printAndLogMessage "wget -P . ${DOWNLOAD_PATH}/linux"
    wget -P . ${DOWNLOAD_PATH}/linux

    printAndLogMessage "### DOWNLOAD initrd.gz from ${DOWNLOAD_PATH}/initrd.gz ###"
    printAndLogMessage "wget -P . ${DOWNLOAD_PATH}/initrd.gz"
    wget -P . ${DOWNLOAD_PATH}/initrd.gz

    cd ..

done

