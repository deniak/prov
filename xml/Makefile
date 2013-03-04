

go:
	xsltproc --nonet --output prov.xsd.html xs3p/xs3p.xsl schema/prov.xsd

# http://phantomjs.org/download.html
PHANTOM_JS=$(HOME)/Downloads/phantomjs-1.8.1-linux-x86_64/bin/phantomjs


stage.xml:
	$(MAKE) DOCUMENT_TO_STAGE=prov-xml.html  RELEASE_DIR=releases/WD-prov-xml-20130312 stage.document.html
	../model/diff/htmldiff  releases/WD-prov-xml-20121211/Overview.html releases/WD-prov-xml-20130312/Overview.html  > diff.html
	cp diff.html releases/WD-prov-xml-20130312/


stage.document.html:
	$(PHANTOM_JS) ../model/respec2html.js $(DOCUMENT_TO_STAGE) $(RELEASE_DIR)/Overview.html
