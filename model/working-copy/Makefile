
HGID.OLD=`hg -q id`
HGID=`hg parents --template='{node|short}'`

make.glossary.js: glossary.html Makefile
	@$(MAKE) hgid
	@echo "glossary_string= " >> glossary.js
	cat glossary.html | awk '{ print "'\''"  $$0 " '\'' + " }' >> glossary.js
	echo "' ' ;" >> glossary.js

hgid:
	@echo "glossary_hg='http://dvcs.w3.org/hg/prov/file/$(HGID)/model/working-copy/glossary.html';"  > glossary.js

