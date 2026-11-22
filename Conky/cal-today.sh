#!/bin/bash
d=$(date +%-d)
cal -m | sed "s/\b$d\b/\${color2}\&\${color}/"
