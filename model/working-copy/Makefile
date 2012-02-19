
HGID.OLD=`hg -q id`
HGID=`hg parents --template='{node|short}'`

make.glossary.js: glossary.html Makefile
	$(MAKE) hgid > glossary.js
	echo "glossary_html='\\ " >> glossary.js
	cat glossary.html | awk '{ print $$0 "  \\" }' >> glossary.js
	echo "'" >> glossary.js

hgid:
	echo "glossary_hg='http://dvcs.w3.org/hg/prov/file/$(HGID)/model/working-copy/glossary.html';"

