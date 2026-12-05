#!/bin/sh
ADDONDIR=/usr/local/etc/config/addons/mh
# check if vpn-test & update-test are available in user-crontab file
if [ "$(cat /usr/local/crontabs/root | grep $ADDONDIR/cloudmaticcheck.sh)" == "" ] ; then
    echo "*/5 * * * * sleep \$(( RANDOM % 240 )); /bin/sh $ADDONDIR/cloudmaticcheck.sh > /dev/null 2>&1" >> /usr/local/crontabs/root
else
    # check if random is set
    if [ "$(cat /usr/local/crontabs/root | grep 'RANDOM % 240')" == "" ] ; then
        # remove old check w/o random part
        cat /usr/local/crontabs/root | grep -v "$ADDONDIR/cloudmaticcheck.sh" | uniq >/tmp/crontab.$$
        if [ -s /tmp/crontab.$$ ]; then
            mv /tmp/crontab.$$ /usr/local/crontabs/root
        fi
        echo "*/5 * * * * sleep \$(( RANDOM % 240 )); /bin/sh $ADDONDIR/cloudmaticcheck.sh > /dev/null 2>&1" >> /usr/local/crontabs/root
    fi
fi
if [ "$(cat /usr/local/crontabs/root | grep $ADDONDIR/loopupd.sh)" == "" ] ; then
  echo "*/30 * * * * sleep \$(( RANDOM % 600 )); /bin/sh $ADDONDIR/loopupd.sh > /dev/null 2>&1" >> /usr/local/crontabs/root
else
    # check if random is set
    if [ "$(cat /usr/local/crontabs/root | grep 'RANDOM % 600')" == "" ] ; then
        # remove old check w/o random part
        cat /usr/local/crontabs/root | grep -v "$ADDONDIR/loopupd.sh" | uniq >/tmp/crontab.$$
        if [ -s /tmp/crontab.$$ ]; then
            mv /tmp/crontab.$$ /usr/local/crontabs/root
        fi
        echo "*/30 * * * * sleep \$(( RANDOM % 600 )); /bin/sh $ADDONDIR/loopupd.sh > /dev/null 2>&1" >> /usr/local/crontabs/root
    fi
fi
# check if vpn-test & update-test are available in running crontab
if [ "$(cat /var/spool/cron/crontabs/root | grep $ADDONDIR/cloudmaticcheck.sh)" == "" ] ; then
  (crontab -l 2>/dev/null; echo "*/5 * * * * sleep \$(( RANDOM % 240 )); /bin/sh $ADDONDIR/cloudmaticcheck.sh > /dev/null 2>&1") | crontab -
else
    # check if random is set
    if [ "$(cat /var/spool/cron/crontabs/root | grep 'RANDOM % 240')" == "" ] ; then
        # remove old check w/o random part
        cat /var/spool/cron/crontabs/root | grep -v "$ADDONDIR/cloudmaticcheck.sh" | uniq >/tmp/crontab.$$
        if [ -s /tmp/crontab.$$ ]; then
            mv /tmp/crontab.$$ /var/spool/cron/crontabs/root
        fi
        echo "*/5 * * * * sleep \$(( RANDOM % 240 )); /bin/sh $ADDONDIR/cloudmaticcheck.sh > /dev/null 2>&1" >> /var/spool/cron/crontabs/root
    fi
fi

if [ "$(cat /var/spool/cron/crontabs/root | grep $ADDONDIR/loopupd.sh)" == "" ] ; then
  (crontab -l 2>/dev/null; echo "*/30 * * * * sleep \$(( RANDOM % 600 )); /bin/sh $ADDONDIR/loopupd.sh > /dev/null 2>&1") | crontab -
else
    # check if random is set
    if [ "$(cat /var/spool/cron/crontabs/root | grep 'RANDOM % 600')" == "" ] ; then
        # remove old check w/o random part
        cat /var/spool/cron/crontabs/root | grep -v "$ADDONDIR/loopupd.sh" | uniq >/tmp/crontab.$$
        if [ -s /tmp/crontab.$$ ]; then
            mv /tmp/crontab.$$ /var/spool/cron/crontabs/root
        fi
        echo "*/30 * * * * sleep \$(( RANDOM % 600 )); /bin/sh $ADDONDIR/loopupd.sh > /dev/null 2>&1" >> /var/spool/cron/crontabs/root
    fi
fi
