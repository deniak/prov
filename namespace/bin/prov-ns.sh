#!/bin/bash
#3> <> prov:wasAttributedTo <http://tw.rpi.edu/instances/TimLebo>,
#3>                         <http://data.semanticweb.org/person/paul-groth>;
#3>    rdfs:seeAlso <readme.md> .

   prev="prov-YYYYmmdd"
version="prov-YYYYMMDD"

if [ "$1" == "--help" ]; then
   echo "usage: `basename $0` [previous-version] [version]"
   echo
   echo "  previous-version e.g. prov-20121211 (default: $prev)"
   echo "           version e.g. prov-20130131 (default: $version)"
   exit
elif [ $# -eq 2 ]; then
   prev=$1
   version=$2
else
   echo
   echo "WARNING: using default version identifiers; see `basename $0` --help"
   echo
fi

HOME=$(cd ${0%/*} && echo ${PWD%/*})

release=$HOME/releases/$version/prov.owl
if [ ! -e `dirname $release` ]; then
   mkdir -p `dirname $release` 
fi

java -jar $HOME/lib/saxon9.jar $HOME/prov.owl $HOME/bin/prov-ns-rdfxml.xsl previous-version=$prev version=$version > $release

echo
release=${release##`pwd`/}
echo $release
#echo ${release}.ttl
#rapper -q -g -o turtle $release > ${release}.ttl

turtle=${release%.owl}.ttl
echo $turtle
rapper -q -g -o turtle $HOME/prov.owl           > $turtle
perl -pi -e "s/YYYYMMDD/$version/g"               $turtle
perl -pi -e "s/YYYYmmdd/$prev/g"                  $turtle

# $1: ontology URI
# $2: ontology location
function materialize_import { 
   #echo "$turtle += $1"
   echo                                        >> $turtle
   echo "# The following was imported from $2" >> $turtle
   echo                                        >> $turtle
   curl -Ls $2 | grep -v "^@prefix"            >> $turtle
} 

materialize_import 'http://www.w3.org/ns/prov-o#'          http://www.w3.org/ns/prov-o.ttl
materialize_import 'http://www.w3.org/ns/prov-o-inverses#' http://www.w3.org/ns/prov-o-inverses.ttl
materialize_import 'http://www.w3.org/ns/prov-aq#'         http://dvcs.w3.org/hg/prov/raw-file/tip/paq/prov-aq.ttl
materialize_import 'http://www.w3.org/ns/prov-dictionary#' http://dvcs.w3.org/hg/prov/raw-file/tip/dictionary/prov-dictionary.ttl
materialize_import 'http://www.w3.org/ns/prov-links#'      http://dvcs.w3.org/hg/prov/file/tip/links/prov-mention.ttl
