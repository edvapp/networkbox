#! /bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable $TFTP_DIRECTORY
# configured in /etc/default/tftpd-hpa

cd ${TFTP_DIRECTORY}/debian-installer/amd64

cd versions

for VERSION in ${FIRMWARE_UPDATE_VERSION_LIST};
do

    printAndLogStartMessage "UPDATE FIRMWARE FOR ${VERSION} ###"

    cd ${VERSION}
    ## work on initrd
    printAndLogMessage "### SAVE original initrd.gz to initrd.original.gz ###"
    cp initrd.gz initrd.original.gz
    printAndLogMessage "### DECOMPRESS initrd.gz to initrd ###"
    gzip --decompress initrd.gz
    printAndLogMessage "### MOVE initrd.gz to initrd.cpio ###"
    mv initrd initrd.cpio

    ## work on firmware
    mkdir -v work
    cd work
    for FIRMWARE in ${FIRMWARE_PACKAGE_LIST};
    do
        printAndLogMessage "### DOWNLOAD ${FIRMWARE} from ${FIRMWARE_URL} ###"
        wget ${FIRMWARE_URL}/${FIRMWARE}
        printAndLogMessage "### EXTRACT ${FIRMWARE} ###"
        dpkg-deb -x ${FIRMWARE} .
    done
    printAndLogMessage "### PACK all firmware to firmware.cpio ###"
    find usr -print | cpio --format=newc --create > ../firmware.cpio
    
    cd ..
    printAndLogMessage "### PACK initrd.cpio and firmware.cpio to initrd_firmware.cpio ###"
    cat initrd.cpio firmware.cpio > initrd_firmware.cpio
    ## TODO:
    ## with gzip --best initrd_firmware
    ## we get a broken file after initrd.cpio :-(
    ## so we do not compress our initrd 
    # printAndLogMessage "### compress initrd to initrd.gz ###"
    # cp initrd_firmware.cpio initrd
    # gzip --best initrd
    ## remove cp initrd_firmware initrd.gz if gzip works
    cp initrd_firmware.cpio initrd.gz
    
    printAndLogMessage "### CLEAN directory ${VERSION} ###"
    printAndLogMessage "rm -vR work"
    rm -vR work
    
    printAndLogMessage "rm -v firmware.cpio"
    rm -v firmware.cpio
    
    printAndLogMessage "rm -v initrd.cpio"
    rm -v initrd.cpio
    
    printAndLogMessage "rm -v initrd_firmware.cpio"
    rm -v initrd_firmware.cpio
    
    printAndLogMessage "rm -v initrd.original.gz"
    rm -v initrd.original.gz
done
