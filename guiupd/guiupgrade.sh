#!/bin/sh
# CCU2 CloudMatic GuiUpdate v20170213
#
ADDONDIR=/usr/local/etc/config/addons/mh

# remount fs rw
mount -o remount,rw /

/bin/busybox logger -t homematic -p user.info "CloudMatic UI Update Prozess kopiert neue Dateien"
# copy files
#cp $ADDONDIR/guiupd/startup.sh /opt/mh/
cp -R $ADDONDIR/guiupd/www/* /opt/mh/www/

/bin/busybox logger -t homematic -p user.info "CloudMatic UI Update Prozess aktualisiert Dateirechte"
#chmod 755 /opt/mh/startup.sh
chmod 755 /opt/mh/www/*.cgi

# finished, remount fs ro
mount -o remount,ro /

# cleanup
rm -rf $ADDONDIR/guiupd
