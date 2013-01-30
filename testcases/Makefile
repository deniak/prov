TXTFILES = rdf-tests.txt provn-tests.txt xml-tests.txt all-tests.txt
BASE_URL = https://dvcs.w3.org/hg/prov/raw-file/default/testcases/

XML_SCHEMA = ../xml/schema/prov.xsd

all:	$(TXTFILES)

rdf-tests.txt:
	grep -Eo '[a-z]+/[a-zA-Z0-9-]+\.[ttl|trig]' process.html | sed "s|^|$(BASE_URL)|" >> $@

provn-tests.txt:
	grep -Eo '[a-z]+/[a-zA-Z0-9-]+\.provn' process.html | sed "s|^|$(BASE_URL)|" >> $@

xml-tests.txt:
	grep -Eo '[a-z]+/[a-zA-Z0-9-]+\.provx' process.html | sed "s|^|$(BASE_URL)|" >> $@

all-tests.txt:
	grep -Eo '[a-z]+/[a-zA-Z0-9-]+\.[ttl|provn|provx|trig]+' process.html | sed "s|^|$(BASE_URL)|" >> $@

run-xml-tests: xml-tests.txt
	# for each record in xml-tests.txt
	for i in `cat xml-tests.txt`; do \
	j=`echo $$i | sed "s|$(BASE_URL)||"` ; \
	xmllint --noout --schema $(XML_SCHEMA) $$j ; \
	done
