#!/bin/bash

# source helper functions
. ../helperfunctions.sh

# source configuration
. ./OPTIONS.conf

# "Generate MD5 - hash from clear text password with salt: mUxl"
# "save special characters / with \ => \/"
# "from http://www.grymoire.com/Unix/Sed.html"
# "original: arg=`echo "$1" | sed 's:[]\[\^\$\.\*\/]:\\\\&:g'` quotes more than one character"
ADMIN_ACCOUNT_PASSWORD_HASH=$(openssl passwd -1 -salt mUxl $ADMIN_ACCOUNT_PASSWORD | sed 's:[\/]:\\&:g')

# source /etc/default/
. /etc/default/tftpd-hpa
# to get variable $TFTP_DIRECTORY
# configured in /etc/default/tftpd-hpa

cd ${TFTP_DIRECTORY}/debian-installer/amd64/preseed
for FILE in $(ls);
do
    if [ -f ${FILE} ];
    then
        # set admin user: fullname
        sed -e "{
            /d-i passwd\/user-fullname string/ s/d-i passwd\/user-fullname string/d-i passwd\/user-fullname string $ADMIN_ACCOUNT_FULLNAME/
        }" -i ${FILE}
        # set admin user: name
        sed -e "{
            /d-i passwd\/username string/ s/d-i passwd\/username string/d-i passwd\/username string $ADMIN_ACCOUNT_NAME/
        }" -i ${FILE}
        # set admin user: password - hash
        sed -e "{
            /d-i passwd\/user-password-crypted password/ s/d-i passwd\/user-password-crypted password/d-i passwd\/user-password-crypted password $ADMIN_ACCOUNT_PASSWORD_HASH/
        }" -i ${FILE}
        printAndLogMessage "### SET admin fullname, name & password in preseed-file: " ${TFTP_DIRECTORY}/debian-installer/amd64/preseed/${FILE}
    fi
done
