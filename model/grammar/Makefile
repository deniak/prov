
lr.provn:
	cd yack; PERL5LIB=perl/modules perl/modules/W3C/Grammar/bin/yacker -stubs -short -lang perl -o prov_n prov-n.bnf 
	cd yack; $(MAKE)

ll.provn:
	cd yack; PERL5LIB=perl/modules perl/modules/W3C/Grammar/bin/yacker -stubs -short -lang perl -o prov_n_LL prov-n-LL.bnf 
	cd yack; $(MAKE)

man.provn:
	cd yack; perldoc prov_n.pm

run.provn:
	cd yack; perl -Mprov_n -e test < sample.in 3> sample.trace

go.turtle:
	cd yack; PERL5LIB=perl/modules perl/modules/W3C/Grammar/bin/yacker -stubs -lang perl -o turtle turtle.bnf 
	cd yack; $(MAKE)

html:
	export QUERY_STRING="uploads/prov_n_LL/lang=perl&markup=html"; cd yack; PERL5LIB=perl/modules perl/modules/W3C/Grammar/bin/yacker DEBUG 10


do.ll.html:
	echo "<!DOCTYPE table [<!ENTITY nbsp   \"&#160;\">]> " > ll.html
	cat yack/prov-n-LL.bnf.html >> ll.html
	xpath ll.html .//a[@id]/../../..
	xpath ll.html .//a/@id
	xpath ll.html .//a[@id \<\> "term-prov_n_LL-PASSED_TOKENS"]/@id


run1:
	cd yack; perl -Mprov_n -e test < sample2.in 3> sample2.trace


run2:
	cd yack; perl -Mprov_n -e test < sample3.in 3> sample3.trace



