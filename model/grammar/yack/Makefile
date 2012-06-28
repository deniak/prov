PARSERS = prov_n.pm

parsers: $(PARSERS)

$(PARSERS): %.pm: %.yp
	yapp -v -s -o $@ $<

