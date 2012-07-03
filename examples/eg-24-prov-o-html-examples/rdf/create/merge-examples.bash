#!/bin/bash

BASE="http://dvcs.w3.org/hg/prov/raw-file/tip/examples/eg-24-prov-o-html-examples/rdf/create/"

set -e
cp merged-header.ttl merged.ttl
# Only parseables are included in merging
./check-examples.bash 2>/dev/null | while read f ; do
    echo "@base <${BASE}${f}> ." >> merged.ttl
    cat $f >> merged.ttl
done
