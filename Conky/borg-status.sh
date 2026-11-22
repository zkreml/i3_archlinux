#!/bin/bash
log=/home/archos/Borg/borg.log
line=$(grep -E "Backup and Prune finished" "$log" 2>/dev/null | tail -1)
if [ -z "$line" ]; then echo "zatím žádný záznam"; exit; fi
when=${line%% Backup*}
case "$line" in
  *successfully*) echo "\${color2}OK\${color}  $when" ;;
  *) echo "\${color3}CHYBA\${color}  $when" ;;
esac
