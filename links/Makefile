

# http://phantomjs.org/download.html
PHANTOM_JS=$(HOME)/Downloads/phantomjs-1.8.1-linux-x86_64/bin/phantomjs


stage.links:
	$(MAKE) DOCUMENT_TO_STAGE=prov-links.html  RELEASE_DIR=releases/WD-prov-links-20130312 stage.document.html
	../model/diff/htmldiff  releases/WD-prov-links-20121211/Overview.html releases/WD-prov-links-20130312/Overview.html  > diff.html
	cp diff.html releases/WD-prov-links-20130312/


stage.document.html:
	$(PHANTOM_JS) respec2html.js $(DOCUMENT_TO_STAGE) $(RELEASE_DIR)/Overview.html
