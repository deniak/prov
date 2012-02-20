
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

