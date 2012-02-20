
HGID.OLD=`hg -q id`
HGID=`hg parents --template='{node|short}'`

make.glossary.js: glossary.html Makefile
	@$(MAKE) documentation
	@$(MAKE) hgid
	@echo "glossary_string= " >> glossary.js
	cat glossary.html | awk '{ print "'\''"  $$0 " '\'' + " }' >> glossary.js
	echo "' ' ;" >> glossary.js

hgid:
	@echo "glossary_hg='http://dvcs.w3.org/hg/prov/file/$(HGID)/model/working-copy/glossary.html';"  >> glossary.js

documentation:
	@echo "//Automatically generated file, don't edit!"  > glossary.js
	@echo "//Include this glossary.js file in your specification"  >> glossary.js
	@echo "//  with <script src=\"glossary.js\" class=\"remove\"></script>"  >> glossary.js
	@echo "//Insert glossary definitions with the following "  >> glossary.js
	@echo "// <div class=\"glossary-ref\" ref=\"glossary-generation\"></div>"  >> glossary.js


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


//	xpath towards-wd4.xhtml //div[@class='anexample']

