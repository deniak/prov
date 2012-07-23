# Usage:
# cd rdf/
# source ../check-widths.sh

for ttl in *.ttl; do  cat $ttl | awk -v file=$ttl '{print length($0),file}'; done | sort -n
