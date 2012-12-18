
// to enable PROV references, add addProvReferences to preProcess in respec.js preamble

var addProvReferences = function() {
    for (var k in provReferences)
	berjon.biblio[k] = provReferences[k];
};

var provURLs= ["http://www.w3.org/TR/2012/CR-prov-dm-20121211/",
               "http://www.w3.org/TR/2012/CR-prov-o-20121211/",
               "http://www.w3.org/TR/2012/CR-prov-n-20121211/",
               "http://www.w3.org/TR/2012/CR-prov-constraints-20121211/",
	       "http://www.w3.org/TR/2012/WD-prov-primer-20121211",
	       "http://www.w3.org/TR/2012/WD-prov-xml-20121211",
	       "http://www.w3.org/TR/2012/WD-prov-overview-20121211",
               "http://www.w3.org/TR/2012/WD-prov-aq-20120619",
               "http://www.w3.org/TR/2012/WD-prov-dc-20121211",
               "http://www.w3.org/TR/2012/WD-prov-xml-20121211",
               "http://www.w3.org/TR/2012/WD-prov-links-20121211",
               "http://www.w3.org/TR/2012/WD-prov-dc-20121211",
	       "http://www.w3.org/2011/prov/wiki/FormalSemanticsED",
	       "http://lists.w3.org/Archives/Public/public-prov-comments/" ];

var provReferences = {

        "PROV-DM":
          "Luc Moreau; Paolo Missier; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-dm-20121211/\"><cite>PROV-DM: The PROV Data Model</cite></a>. "+
          "11 December 2012, W3C Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-dm-20121211/\">http://www.w3.org/TR/2012/CR-prov-dm-20121211/</a>",

        "PROV-SEM":
          "James Cheney; ed. "+
          "<a href=\"http://www.w3.org/2011/prov/wiki/FormalSemanticsED\"><cite>Formal Semantics of PROV</cite></a>. "+
          "2011, Work in progress. "+
          "URL: <a href=\"http://www.w3.org/2011/prov/wiki/FormalSemanticsED\">http://www.w3.org/2011/prov/wiki/FormalSemanticsED</a>.",

        "PROV-PRIMER":
          "Yolanda Gil; Simon Miles; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-primer-20121211/\"><cite>PROV Model Primer</cite></a>. "+
          "11 December 2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-primer-20121211/\">http://www.w3.org/TR/2012/WD-prov-primer-20121211/</a>",

        "PROV-O":
          "Timothy Lebo; Satya Sahoo; Deborah McGuinness; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-o-20121211/\"><cite>PROV-O: The PROV Ontology</cite></a>. "+
          "11 December 2012, W3C Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-o-20121211/\">http://www.w3.org/TR/2012/CR-prov-o-20121211/</a>",

        "PROV-CONSTRAINTS":
          "James Cheney; Paolo Missier; Luc Moreau; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-constraints-20121211/\"><cite>Constraints of the PROV Data Model</cite></a>. "+
          "11 December 2012, W3C Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-constraints-20121211/\">http://www.w3.org/TR/2012/CR-prov-constraints-20121211/</a>",

        "PROV-N":
          "Luc Moreau; Paolo Missier; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-n-20121211/\"><cite>PROV-N: The Provenance Notation</cite></a>. "+
          "11 December 2012, W3C Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-n-20121211/\">http://www.w3.org/TR/2012/CR-prov-n-20121211/</a>",


        "PROV-XML":
          "Hook Hua; Curt Tilmes; Stephan Zednik; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-xml-20121211/\"><cite>PROV-XML: The PROV XML Schema</cite></a>. "+
          "11 December 2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-xml-20121211/\">http://www.w3.org/TR/2012/WD-prov-xml-20121211/</a>",

        "PROV-OVERVIEW":
          "Paul Groth; Luc Moreau; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-overview-20121211/\"><cite>PROV-OVERVIEW: An Overview of the PROV Family of Documents</cite></a>. "+
          "11 December 2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-overview-20121211/\">http://www.w3.org/TR/2012/WD-prov-overview-20121211/</a>",

        "PROV-AQ":
          "Graham Klyne; Paul Groth; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-aq-20120619/\"><cite>Provenance Access and Query</cite></a>. "+
          "19 June 2012, Working Draft. "+
	"URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-aq-20120619/\">http://www.w3.org/TR/2012/WD-prov-aq-20120619/</a>",

        "PROV-LINKS":
          "Luc Moreau; Timothy Lebo; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-links-20121211/\"><cite>Linking Across Provenance Bundles</cite></a>. "+
          "11 December 2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-links-20121211/\">http://www.w3.org/TR/2012/WD-prov-links-20121211/</a>",

        "PROV-LAYOUT":
          "W3C PROV Working Group. "+
          "<a href=\"http://www.w3.org/2011/prov/wiki/Diagrams\"><cite>PROV Graph Layout Conventions</cite></a>. "+
          "2012. "+
          "URL: <a href=\"http://www.w3.org/2011/prov/wiki/Diagrams\">http://www.w3.org/2011/prov/wiki/Diagrams</a>",
          
  "PROV-DC":
          "Daniel Garijo; Kai Eckert; eds. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-dc-20121211/\"><cite>Dublin Core to PROV Mapping</cite></a>. "+
          "11 December 2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-dc-20121211/\">http://www.w3.org/TR/2012/WD-prov-dc-20121211/</a>",


}

function checkLinksToW3CReports () {
    $('a').each(function(index) {
        var myRef=$(this).attr('href');
        if (myRef!=undefined) {
            if (myRef.startsWith('http') && myRef.contains('prov-')) {
                var check=false;
                for (var k in provURLs) {
                    if (myRef.startsWith(provURLs[k])) { check=true; }
                }
                if (!check) {
                    console.log( "links " +  myRef);
                }
            }
        }
    })
}

