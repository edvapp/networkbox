#!/bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable $TFTP_DIRECTORY
# configured in /etc/default/tftpd-hpa

cd ${TFTP_DIRECTORY}/debian-installer/amd64/preseed
for FILE in $(ls);
do
    if [ -f ${FILE} ];
    then
        # set tftp server name
        sed -e "{
            /d-i preseed\/late_command/ s/tftp01/${TFTP_SERVER_NAME_OR_IP}/g
        }" -i ${FILE}
        printAndLogMessage "### SET tftp server name in preseed-file: " ${TFTP_DIRECTORY}/debian-installer/amd64/preseed/${FILE}
    fi
done

