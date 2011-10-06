#!/bin/bash
#
#3> @prefix rdfs:    <http://www.w3.org/2000/01/rdf-schema#> .
#3> @prefix dcterms: <http://purl.org/dc/terms/> .
#3> @prefix doap:    <http://usefulinc.com/ns/doap#> .
#3> @prefix :        <#> .
#3>
#3> <> a doap:Project;
#3>   dcterms:description "Script to process one-step owl:imports of OWL components.";
#3>   dcterms:author "Tim Lebo";
#3>   rdfs:seeAlso <http://dvcs.w3.org/hg/prov/raw-file/tip/ontology/component-aggregations/aggregate.sh>;
#3>   :requires [ dcterms:title "rapper";
#3>               doap:download-page <http://librdf.org/raptor/INSTALL.html>;
#3>               doap:download-page <http://download.librdf.org/source/raptor2-1.9.1.tar.gz> ];
#3> .

base="https://dvcs.w3.org/hg/prov/raw-file/tip/ontology/component-aggregations"

if [ ! `which md5` ]; then
   echo "need md5 to proceed"
   exit 1
fi

if [ ! `which rapper` ]; then
   echo "need rapper to proceed; install http://download.librdf.org/source/raptor2-1.9.1.tar.gz "
   echo "see http://librdf.org/raptor/INSTALL.html "
   exit 1
fi

rm -f "_"`basename $0`*.tmp
TEMP="_"`basename $0``date +%s`_$$.tmp

for aggregation_file in `find . -name "*.ttl" | grep -v "\.prov.ttl" | sed 's/^\.\///'`; do
   aggregation_url="${base}/${aggregation_file}"
   echo "$aggregation_url"
   rm -f $TEMP
   for component in `rapper -g -o ntriples $aggregation_url 2> /dev/null | awk '$2 == "<http://www.w3.org/2002/07/owl#imports>"{print $3}' | sed 's/<//;s/>//'`; do
      genid=`md5 -s $component | awk '{print $4}'`
      echo "   += $component"
      rapper -q -g -o ntriples $component | sed "s/_:genid/_:genid${genid}/g" >> $TEMP
   done
   aggregated=`echo $aggregation_file | sed 's/.ttl$/.owl/'`
   if [[ "$aggregation" != "$aggregated" ]]; then
      rapper -q -i ntriples -o rdfxml-abbrev $TEMP > $aggregated
      echo "   ==-> $aggregated"
      echo "@prefix nfo:  <http://www.semanticdesktop.org/ontologies/2007/03/22/nfo#> ."                >> $aggregated.prov.ttl
      echo "@prefix prov: <http://dvcs.w3.org/hg/prov/raw-file/tip/ontology/ProvenanceOntology.owl#> ." >> $aggregated.prov.ttl
      echo "@prefix :     <#> ."                                                                        >> $aggregated.prov.ttl
      echo ""                                                                                           >> $aggregated.prov.ttl
      echo ":result"                                                                                    >> $aggregated.prov.ttl
      echo "   nfo:fileURL <$aggregated>;"                                                              >> $aggregated.prov.ttl
      echo "   prov:wasDerivedFrom :input;"                                                             >> $aggregated.prov.ttl
      echo "   a prov:Entity;"                                                                          >> $aggregated.prov.ttl
      echo "."                                                                                          >> $aggregated.prov.ttl
      echo ":input"                                                                                     >> $aggregated.prov.ttl
      echo "   nfo:fileURL <$aggregation_url>;"                                                         >> $aggregated.prov.ttl
      echo "   a prov:Entity;"                                                                          >> $aggregated.prov.ttl
      echo "."                                                                                          >> $aggregated.prov.ttl
   fi
   rm -f $TEMP
done
