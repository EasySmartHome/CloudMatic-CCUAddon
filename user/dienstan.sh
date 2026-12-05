#!/bin/sh
#
# **************************************************************************************************************************************************
#
# meine-homematic.de Dienst starten, Version 2.0, Stand 02.04.2016
# 
# Das Skript initiiert das Starten des VPN Dienstes durch kopieren der dienst Datei und Starten der loop.sh
#
# **************************************************************************************************************************************************
#
ADDONDIR=/usr/local/etc/config/addons/mh
/bin/busybox logger -t homematic -p user.info "VPN Dienst wird aktiviert"
v2=`cp $ADDONDIR/dienstan $ADDONDIR/dienst`
/opt/mh/user/loop.sh &

# check add. crontab entries (persistent and running crontab)
croncheck=`/bin/sh $ADDONDIR/addcron.sh`
