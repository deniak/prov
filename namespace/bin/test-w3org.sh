#!/bin/bash

function test_ns {
   mime="$1"
   url="$2"
   goal="$3"

   base=`basename $url`
   ext='unk'
   if [   "$mime" == 'text/turtle'         ]; then
      ext='ttl'
   elif [ "$mime" == 'application/rdf+xml' ]; then
      ext='rdf'
   elif [ "$mime" == 'application/xml'     ]; then
      ext='xsd'
   fi
   curl -sH "Accept: $mime" -L $url > test/$base.$ext
   diff test/$base.$ext prov.ttl >& /dev/null
   if [ $? ]; then
      echo FAIL: $mime from $url does not match $goal
   else
      echo PASS: $mime from $url matches $goal
   fi
}

#        mime                  url                        diff
test_ns 'text/turtle'         http://www.w3.org/ns/prov  releases/prov-20130430/prov.ttl
test_ns 'application/rdf+xml' http://www.w3.org/ns/prov  releases/prov-20130430/prov.owl
test_ns 'application/xml'     http://www.w3.org/ns/prov  prov.xsd
echo

test_ns 'text/turtle'         http://www.w3.org/ns/prov-o  prov-o.ttl
test_ns 'application/rdf+xml' http://www.w3.org/ns/prov-o  prov-o.owl
echo

test_ns 'text/turtle'         http://www.w3.org/ns/prov-o-inverses  prov-o-inverses.ttl
test_ns 'application/rdf+xml' http://www.w3.org/ns/prov-o-inverses  prov-o-inverses.owl
echo

