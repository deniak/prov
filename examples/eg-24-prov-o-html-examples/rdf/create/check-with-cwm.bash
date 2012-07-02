#!/bin/bash
for f in $(find . -name *ttl) ; do cwm $f > /dev/null || echo -------------- ; done
