

go:
	xsltproc --nonet --output prov.xsd.html xs3p/xs3p.xsl schema/prov.xsd

# http://phantomjs.org/download.html
PHANTOM_JS=$(HOME)/Downloads/phantomjs-1.9.0-linux-x86_64/bin/phantomjs
HTMLDIFF=../model/diff/htmldiff
LAST=WD-prov-xml-20130312
NEXT=NOTE-prov-xml-20130430
DOC=prov-xml.html

stage:
	$(PHANTOM_JS) ../model/respec2html.js $(DOC) releases/$(NEXT)/Overview.html

diff:
	$(HTMLDIFF) releases/$(LAST)/Overview.html releases/$(NEXT)/Overview.html > releases/$(NEXT)/diff.html
