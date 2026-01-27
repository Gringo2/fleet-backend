#!/bin/sh

PRESERVECONFIG=0
if [ -f /opt/Fleet/conf/Fleet.xml ]
then
    cp /opt/Fleet/conf/Fleet.xml /opt/Fleet/conf/Fleet.xml.saved
    PRESERVECONFIG=1
fi

mkdir -p /opt/Fleet
cp -r * /opt/Fleet
chmod -R go+rX /opt/Fleet

if [ ${PRESERVECONFIG} -eq 1 ] && [ -f /opt/Fleet/conf/Fleet.xml.saved ]
then
    mv -f /opt/Fleet/conf/Fleet.xml.saved /opt/Fleet/conf/Fleet.xml
fi

mv /opt/Fleet/Fleet.service /etc/systemd/system
chmod 664 /etc/systemd/system/Fleet.service

systemctl daemon-reload
systemctl enable Fleet.service

rm /opt/Fleet/setup.sh
rm -r ../out
