#!/bin/bash
#
#3> <>
#3> a prov:Plan;
#3> rdfs:seeAlso <http://www.w3.org/2011/prov/wiki/PIL_OWL_Ontology#Steps_taken_for_CR>;
#3> prov:wasAttributedTo <http://tw.rpi.edu/instances/TimLebo> .

#   ~ ~ ~ ~ ~ ~~ 
# MANUAL STEP: edit MMDD in ProvenanceOntology.owl on local copy.
# MANUAL STEP: hg push ProvenanceOntology.owl
# MANUAL STEP: rerun ./prepare on aquarius to generate:
#   http://aquarius.tw.rpi.edu/prov-wg/inverses.ttl
#   (b/c it uses http://dvcs.w3.org/hg/prov/file/tip/ontology/ProvenanceOntology.owl)
#   ~ ~ ~ ~ ~ ~~ 

# The previous publish date, so we can refer back to it as a previous version.
pYYYY=2012
pMM=07
pDD=24

# The current publish date.
TYPE='CR'
YYYY=2012
MM=12    # Be sure to set these within ProvenanceOntology.owl, too...
DD=11    # Be sure to set these within ProvenanceOntology.owl, too...

if [ ! -e releases/$TYPE-prov-o-$YYYY$MM$DD ]; then
   mkdir -p releases/$TYPE-prov-o-$YYYY$MM$DD
fi

#
# prov
#
cp ProvenanceOntology.owl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o.owl
cp ProvenanceOntology.owl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-$YYYY$MM$DD.owl

rapper -q -g -o turtle ProvenanceOntology.owl > prov-o.ttl

cp prov-o.ttl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o.ttl
cp prov-o.ttl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-$YYYY$MM$DD.ttl

#
# inverses
#
versionIRI='prov-o-inverses-2012MMDD' # These two are hard-coded into http://aquarius.tw.rpi.edu/prov-wg/inverses.ttl
previous='prov-o-inverses-2012mmdd'
curl -s http://aquarius.tw.rpi.edu/prov-wg/inverses.ttl | sed "s/$versionIRI/prov-o-inverses-$YYYY$MM$DD/g" | sed "s/$previous/prov-o-inverses-$pYYYY$pMM$pDD/g" > components/inverses.ttl
cp components/inverses.ttl components/inverses-$YYYY$MM$DD.ttl
cp components/inverses.ttl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-inverses.ttl
rapper -q -g -o rdfxml-abbrev components/inverses.ttl > releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-inverses.owl
cp releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-inverses.owl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-inverses-$YYYY$MM$DD.owl
cp releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-inverses.ttl releases/$TYPE-prov-o-$YYYY$MM$DD/prov-o-inverses-$YYYY$MM$DD.ttl

echo releases/$TYPE-prov-o-$YYYY$MM$DD
ls -l releases/$TYPE-prov-o-$YYYY$MM$DD

echo hg add components/inverses-$YYYY$MM$DD.ttl releases/$TYPE-prov-o-$YYYY$MM$DD
echo hg commit -m \"provo releases/$TYPE-prov-o-$YYYY$MM$DD\"
echo hg push 
