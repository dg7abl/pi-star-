## PI-Star dazu bewegen alle 15min die Hostfiles abzudaten. Aber Achtung, bringt nix, wenn auch auf dem Pi-Star Server die Daten nicht aktuell sind 
## Datei erstellen mit  mit sudo nano /usr/local/sbin/hostfiles-cron.sh
#!/bin/bash
# RW einschalten
rpi-rw

# Hostlisten aktualisieren
/usr/local/sbin/HostFilesUpdate.sh

# Wieder auf Read-Only
rpi-ro

exit 0
##Datei so /usr/local/sbin/hostfiles-cron.sh speichern und schließen.
##Script ausführbar machen sudo chmod +x /usr/local/sbin/hostfiles-cron.sh
##Crontab erstellen sudo crontab -e
##Folgendes hereinschreiben :
## */15 * * * * /usr/local/sbin/hostfiles-cron.sh >/dev/null 2>&1
