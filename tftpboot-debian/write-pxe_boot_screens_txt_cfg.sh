#! /bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable $TFTP_DIRECTORY
# configured in /etc/default/tftpd-hpa
FILE_PATH="${TFTP_DIRECTORY}/debian-installer/amd64/boot-screens"

printAndLogMessage "### SAVE original ${FILE_PATH}/txt.cfg ###"
mv -v ${FILE_PATH}/txt.cfg ${FILE_PATH}/txt.cfg.original

echo "
default install

LABEL boot.local
    localboot 0
    timeout 50
    MENU DEFAULT
    MENU LABEL ^Boot from hard disk
    TEXT HELP
    Boot from the local hard drive.  
    If you are unsure, select this option.
    ENDTEXT

" > ${FILE_PATH}/txt.cfg

for VERSION in ${VERSION_LIST};
do
echo "
menu begin Unattended_Debian_${VERSION} 

    menu label ^Unattended Debian ${VERSION} from ${TFTP_SERVER_NAME_OR_IP}
    MENU PASSWD ${TFTP_MENU_PASSWD}

    label Debian_${VERSION}_sda_2P_1F_2F
        menu label 2 x part: p1 & p2 -> format p1 & p2
        kernel debian-installer/amd64/versions/${VERSION}/linux
        append auto=true priority=critical url=tftp://${TFTP_SERVER_NAME_OR_IP}/debian-installer/amd64/preseed/preseed_2P_1F_2F.cfg vga=788 initrd=debian-installer/amd64/versions/${VERSION}/initrd.gz -- quiet

    label Debian_${VERSION}_sda_2P_1F
        menu label 2 x part: p1 & p2 -> format ONLY p1
        kernel debian-installer/amd64/versions/${VERSION}/linux
        append auto=true priority=critical url=tftp://${TFTP_SERVER_NAME_OR_IP}/debian-installer/amd64/preseed/preseed_2P_1F.cfg vga=788 initrd=debian-installer/amd64/versions/${VERSION}/initrd.gz -- quiet

    MENU SEPARATOR


    label mainmenu
        menu label ^Back..
        menu exit

menu end

" >> ${FILE_PATH}/txt.cfg

done

