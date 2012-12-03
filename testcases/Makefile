TXTFILES = rdf-tests.txt provn-tests.txt xml-tests.txt all-tests.txt

all:	$(TXTFILES)

rdf-tests.txt:
	grep -Eo 'http://dvcs.w3.org/hg/prov/raw-file/default/testcases/[a-z]+/[a-zA-Z0-9-]+\.ttl' process.html > $@

provn-tests.txt:
	grep -Eo 'http://dvcs.w3.org/hg/prov/raw-file/default/testcases/[a-z]+/[a-zA-Z0-9-]+\.provn' process.html > $@

xml-tests.txt:
	grep -Eo 'http://dvcs.w3.org/hg/prov/raw-file/default/testcases/[a-z]+/[a-zA-Z0-9-]+\.provx' process.html > $@

all-tests.txt:
	grep -Eo 'http://dvcs.w3.org/hg/prov/raw-file/default/testcases/[a-z]+/[a-zA-Z0-9-]+\.[a-z]+' process.html > $@
