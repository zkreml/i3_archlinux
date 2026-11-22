#!/bin/bash
log=/home/archos/Borg/borg.log
line=$(grep -E "Prune finished" "$log" 2>/dev/null | tail -1)
if [ -z "$line" ]; then echo "zatím žádný záznam"; exit; fi
when=${line%% Backup*}
case "$line" in
  *successfully*) echo "\${color #7fdc7f}OK\${color}  $when" ;;
  *warnings*) echo "\${color #ffd27f}Poslední záloha\${color}  $when" ;;
  *) echo "\${color2}CHYBA\${color}  $when" ;;
esac
