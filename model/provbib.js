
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
               "http://www.w3.org/TR/2012/WD-prov-mention-20121211",
	       "http://www.w3.org/2011/prov/wiki/FormalSemanticsStrawman",
	       "http://lists.w3.org/Archives/Public/public-prov-comments/" ];

var provReferences = {

        "PROV-DM":
          "Luc Moreau and Paolo Missier (eds.) Khalid Belhajjame, Reza B'Far, James Cheney, Sam Coppens, Stephen Cresswell, Yolanda Gil, Paul Groth, Graham Klyne, Tim Lebo, Jim McCusker, Simon Miles, James Myers, Satya Sahoo, and Curt Tilmes "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-dm-20121211/\"><cite>PROV-DM: The PROV Data Model</cite></a>. "+
          "2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-dm-20121211/\">http://www.w3.org/TR/2012/CR-prov-dm-20121211/</a>",

        "PROV-SEM":
          "James Cheney. "+
          "<a href=\"http://www.w3.org/2011/prov/wiki/FormalSemanticsStrawman\"><cite>Formal Semantics Strawman</cite></a>. "+
          "2011, Work in progress. "+
          "URL: <a href=\"http://www.w3.org/2011/prov/wiki/FormalSemanticsStrawman\">http://www.w3.org/2011/prov/wiki/FormalSemanticsStrawman</a>.",

        "PROV-PRIMER":
          "Yolanda Gil and Simon Miles (eds.) Khalid Belhajjame, Helena Deus, Daniel Garijo, Graham Klyne, Paolo Missier, Stian Soiland-Reyes, and Stephan Zednik. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-primer-20121211/\"><cite>Prov Model Primer</cite></a>. "+
          "2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-primer-20121211/\">http://www.w3.org/TR/2012/WD-prov-primer-20121211/</a>.",

        "PROV-O":
          "Timothy Lebo, Satya Sahoo and Deborah McGuinness (eds.) Khalid Belhajjame, James Cheney, David Corsar, Daniel Garijo, Stian Soiland-Reyes, Stephan Zednik, and Jun Zhao. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-o-20121211/\"><cite>Provenance Formal Model</cite></a>. "+
          "2012, Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-o-20121211/\">http://www.w3.org/TR/2012/CR-prov-o-20121211/</a>.",

        "PROV-CONSTRAINTS":
          "James Cheney, Paolo Missier, and Luc Moreau (eds.), Tom De Nies. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-constraints-20121211/\"><cite>Constraints of the PROV Data Model</cite></a>. "+
          "2012, Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-constraints-20121211/\">http://www.w3.org/TR/2012/CR-prov-constraints-20121211/</a>.",

        "PROV-N":
          "Luc Moreau and Paolo Missier (eds.) James Cheney, Stian Soiland-Reyes. "+
          "<a href=\"http://www.w3.org/TR/2012/CR-prov-n-20121211/\"><cite>PROV-N: The Provenance Notation</cite></a>. "+
          "2012, Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/CR-prov-n-20121211/\">http://www.w3.org/TR/2012/CR-prov-n-20121211/</a>.",


        "PROV-XML":
          "Hook Hua, Curt Tilmes, and Stephan Zednik (eds.) Luc Moreau. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-xml-20121211/\"><cite>PROV-XML: The PROV XML Schema</cite></a>. "+
          "2012, Candidate Recommendation. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-xml-20121211/\">http://www.w3.org/TR/2012/WD-prov-xml-20121211/</a>.",

        "PROV-OVERVIEW":
          "AUTHORS TBD. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-overview-20121211/\"><cite>PROV-OVERVIEW: The PROV Family of Documents</cite></a>. "+
          "2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-overview-20121211/\">http://www.w3.org/TR/2012/WD-prov-overview-20121211/</a>.",

        "PROV-AQ":
          "Graham Klyne and Paul Groth (eds.) Luc Moreau, Olaf Hartig, Yogesh Simmhan, James Meyers, Timothy Lebo, Khalid Belhajjame, and Simon Miles. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-aq-20120619/\"><cite>Provenance Access and Query</cite></a>. "+
          "2012, Working Draft. "+
	"URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-aq-20120619/\">http://www.w3.org/TR/2012/WD-prov-aq-20120619/</a>.",

        "PROV-MENTION":
          "Tim Lebo and Luc Moreau. "+
          "<a href=\"http://www.w3.org/TR/2012/WD-prov-mention-20121211/\"><cite>MENTION</cite></a>. "+
          "2012, Working Draft. "+
          "URL: <a href=\"http://www.w3.org/TR/2012/WD-prov-mention-20121211/\">http://www.w3.org/TR/2012/WD-prov-mention-20121211/</a>.",

        "PROV-LAYOUT":
          "W3C PROV Working Group. "+
          "<a href=\"http://www.w3.org/2011/prov/wiki/Diagrams/\"><cite>PROV Graph Layout Conventions</cite></a>. "+
          "2012. "+
          "URL: <a href=\"http://www.w3.org/2011/prov/wiki/Diagrams/\">http://www.w3.org/2011/prov/wiki/Diagrams/</a>.",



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

