
HGID.OLD=`hg -q id`
HGID=`hg parents --template='{node|short}'`
OUT.JS=glossary.js
IN.HTML=glossary.html

make.glossary.js: glossary.html Makefile
	@$(MAKE) OUT.JS=$(OUT.JS) documentation
	@$(MAKE) OUT.JS=$(OUT.JS) hgid
	@echo "glossary_string= " >> $(OUT.JS)
	cat $(IN.HTML) | awk '{ print "'\''"  $$0 " '\'' + " }' >> $(OUT.JS)
	echo "' ' ;" >> $(OUT.JS)

hgid:
	@echo "glossary_hg='http://dvcs.w3.org/hg/prov/file/$(HGID)/model/working-copy/glossary.html';"  >> $(OUT.JS)

documentation:
	@echo "//Automatically generated file, don't edit!"  > $(OUT.JS)
	@echo "//Include this $(OUT.JS) file in your specification"  >> $(OUT.JS)
	@echo "//  with <script src=\"$(OUT.JS)\" class=\"remove\"></script>"  >> $(OUT.JS)
	@echo "//Insert glossary definitions with the following "  >> $(OUT.JS)
	@echo "// <div class=\"glossary-ref\" ref=\"glossary-generation\"></div>"  >> $(OUT.JS)


# uses html2xhtml
# http://www.it.uc3m.es/jaf/html2xhtml/downloads/html2xhtml-1.1.2-2.tar.gz


xsl:
	html2xhtml -t 1.1 towards-wd4.html -o towards-wd4.xhtml
	grep -v mdash towards-wd4.xhtml | grep -v "/html" > towards-wd4-2.xhtml
#	xsltproc transform-examples.xsl towards-wd4-2.xhtml
	csplit -f out towards-wd4-2.xhtml /body/
	echo "<html>" > all-divs.html
	xpath out01 .//div[@class] >> all-divs.html
	echo "</html>" >> all-divs.html

make.all-divs.js: all-divs.html Makefile
	$(MAKE) OUT.JS=all-divs.js IN.HTML=all-divs.html make.glossary.js



//	xpath towards-wd4.xhtml //div[@class='anexample']

