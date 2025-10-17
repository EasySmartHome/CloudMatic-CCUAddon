#!/bin/sh
#
# ********************************************************************************************************************************************
#
# cloudmatic.de Initial - Prozess Version 1.4, Stand 15.04.2010
# 
# Das Skript uebertraegt den ersten Key auf die HomeMatic
#
# ********************************************************************************************************************************************
#
ADDONDIR=/usr/local/etc/config/addons/mh
/bin/busybox logger -t homematic -p user.info "cloudmatic.de Initialer Konfigurations - Transfer gestartet"
v2=`/usr/bin/wget --no-check-certificate -O $ADDONDIR/vpnkey_ccu2.tar.gz --post-data="snr=$1&tkey=$2" https://api.smarthome-cloud.de/cm/v1/getmhkeyccu2.php`
v4=`tar -zxvf $ADDONDIR/vpnkey_ccu2.tar.gz -C $ADDONDIR`
v5=`chmod 777 $ADDONDIR/update.sh`
upd=`/bin/sh $ADDONDIR/update.sh >> /dev/null`