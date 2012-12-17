%% The rules.
%% A decl is of the form
%% decl(Type,N,Name,Rules)
%% where Type is Inference or Constraint
%%       N is the inf/constraint number
%%       Name is the textual name
%%       Rules is the body of the rule.
%% A declaration body is of the form
%% Body ::= rule(Xs,Hyps,Ys,Concls)
%%        | comment(Comment,Body)
%%        | rules([Body1,...,Bodyn])
%% A rule(Xs,Hyps,Ys,Body) is an implication
%% forall Xs. Hyps ==> exists Ys. Concls
%% A comment(Comment,Body) is a body with a surrounding comment
%% A rules(L) is a list of rules, which will be formatted as a list.
%% Nested rules() are not guaranteed to work, but comments within list
%% elements are OK.


%% TODO: Recognize and do correct thing for special predicates
%% (equality, membership, precedes).  Currently we just represent these
%% as atoms.
%% TODO: Allow comments to have multiple representations, depending on the
%% target (HTML, LaTeX/Wiki)

decl('Inference', 5,'communication-generation-use-inference',
     rule([id, a_2,a_1,attrs],
	  [wasInformedBy(id, a_2,a_1,attrs)],
	  [e, gen, t_1, use, t_2],
	  [wasGeneratedBy(gen, e,a_1,t_1,[]), used(use, a_2,e,t_2,[])])).

decl('Inference', 6, 'generation-use-communication-inference',
     rule([gen, a_1, t_1, attrs_1,id_2,a_2,t_2,attrs_2],
	  [wasGeneratedBy(gen, e,a_1,t_1,attrs_1),
	   used(id_2, a_2,e,t_2,attrs_2)],
	  [id],
	 [wasInformedBy(id, a_2,a_1,[])])).

decl('Inference', 7, 'entity-generation-invalidation-inference',
     rule([gen, e, a_1, t_1, attrs_1, id_2, a_2, t_2, attrs_2],
	  [wasGeneratedBy(gen, e,a_1,t_1,attrs_1),
	   used(id_2, a_2,e,t_2,attrs_2)],
	  [id],
	  [wasInformedBy(id, a_2,a_1,[])])).

decl('Inference', 8, 'activity-start-end-inference',
     rule([a, t_1, t_2, attrs],
	  [activity(a,t_1,t_2,attrs)],
	  [start, e_1, a_1, end, a_2, e_2],
	  [wasStartedBy(start, a,e_1,a_1,t_1,[]),
	   wasEndedBy(end, a,e_2,a_2,t_2,[])])).

decl('Inference', 9, 'wasStartedBy-inference',
     rule( [id, a, e_1, a_1, t, attrs],
	   [wasStartedBy(id, a,e_1,a_1,t,attrs)],
	   [gen, t_1],
	   [wasGeneratedBy(gen, e_1,a_1,t_1,[])])).


decl('Inference', 10, 'wasEndedBy-inference',
     rule( [id, a, e_1, a_1, t, attrs],
	   [wasEndedBy(id, a,e_1,a_1,t,attrs)],
	   [gen, t_1],
	   [wasGeneratedBy(gen, e_1,a_1,t_1,[])])).


decl('Inference', 11, 'derivation-generation-use-inference',
     comment('In this inference, none of <em>a</em>, <em>gen<sub>2</sub></em> or <em>use_1</em> can be placeholders -.',
	     rule( [id, e_2, e_1, a, gen_2, use_1, attrs],
		   [wasDerivedFrom(id, e_2,e_1,a,gen_2,use_1,attrs)],
		   [s, t_1,t_2 ],
		   [used(use_1, a,e_1,t_1,[]),
		    wasGeneratedBy(gen_2, e_2,a,t_2,[])]))).
    

decl('Inference', 12, 'revision-is-alternate-inference', 
     comment('In this inference, any of <em>a</em>, <em>g</em> or <em>u</em> may be placeholders.',
     rule( [id, e_1, e_2, a, g,u],
	   [wasDerivedFrom(id, e_2,e_1,a,g,u,['prov:type = prov:Revision'])],
	   [],
	   [alternateOf(e_2,e_1)]))).
	 
decl('Inference', 13, 'attribution-inference',
     rule([att, e, ag, attrs],
	  [wasAttributedTo(att, e,ag,attrs)],
	  [a, t, gen, assoc, pl],
	  [wasGeneratedBy(gen, e,a,t,[]),
	   wasAssociatedWith(assoc, a,ag,pl,[])])).

decl('Inference', 14, 'delegation-inference',
     rule( [id, ag_1, ag_2, a, attrs],
	   [actedOnBehalfOf(id, ag_1, ag_2, a, attrs)],
	   [ id_1, pl_1, id_2, pl_2 ],
	   [wasAssociatedWith(id_1, a, ag_1, pl_1, []),
	    wasAssociatedWith(id_2, a, ag_2, pl_2, [])])).
  
decl('Inference', 15, 'influence-inference',
     rules([rule( [id, e, a, t, attrs],
		  [wasGeneratedBy(id, e,a,t,attrs)],
		  [],
		  [wasInfluencedBy(id, e, a, attrs)]),
	    rule( [id, a, e, t, attrs],
		  [used(id, a,e,t,attrs)],
		  [],
		  [wasInfluencedBy(id, a, e, attrs)]),
	    rule( [id, a_2, a_1, attrs],
		  [wasInformedBy(id, a_2,a_1,attrs)],
		  [],
		  [wasInfluencedBy(id, a_2, a_1, attrs)]),
	    rule( [id, a_2, e, a_1, t, attrs],
		  [wasStartedBy(id, a_2,e,a_1,t,attrs)],
		  [],
		  [wasInfluencedBy(id, a_2, e, attrs)]),
	    rule( [id, a_2, e, a_1, t, attrs],
		  [wasEndedBy(id, a_2,e,a_1,t,attrs)],
		  [],
		  [wasInfluencedBy(id, a_2, e, attrs)]),
	    rule( [id, e, a, t, attrs],
		  [wasInvalidatedBy(id, e,a,t,attrs)],
		  [],
		  [wasInfluencedBy(id, e, a, attrs)]),
	    rule( [id, e_2, e_1, a, g, u, attrs],
		  [wasDerivedFrom(id, e_2, e_1, a, g, u, attrs)],
		  [],
		  [wasInfluencedBy(id, e_2, e_1, attrs)]),
	    comment('In this rule, <em>a</em>, <em>g</em>, <em>u</em> may be placeholders -.',
	    rule( [id, e, ag, attrs],
		  [wasAttributedTo(id, e,ag,attrs)],
		  [],
		  [wasInfluencedBy(id, e, ag, attrs)])),
	    comment('In this rule, <em>pl</em> may be a placeholder -.',
	    rule( [id, a, ag, pl, attrs],
		  [wasAssociatedWith(id, a,ag,pl,attrs)],
		  [],
		  [wasInfluencedBy(id, a, ag, attrs)])),
	    rule( [id, ag_2, ag_1, a, attrs],
		  [actedOnBehalfOf(id, ag_2,ag_1,a,attrs)],
		  [],
		  [wasInfluencedBy(id, ag_2, ag_1, attrs)])])).

decl('Inference', 16, 'alternate-reflexive',
     rule([e],
	  [entity(e)],
	  [],
	  [alternateOf(e,e)])).

decl('Inference', 17, 'alternate-transitive',
     rule([e_1, e_2, e_3],
	  [alternateOf(e_1,e_2), alternateOf(e_2,e_3)],
	  [],
	  [alternateOf(e_1,e_3)])).

decl('Inference', 18, 'alternate-symmetric',
     rule([e_1, e_2],
	  [alternateOf(e_1,e_2)],
	  [],
	  [alternateOf(e_2,e_1)])).

decl('Inference', 19, 'specialization-transitive',
     rule([e_1, e_2, e_3 ],
	  [specializationOf(e_1,e_2), specializationOf(e_2,e_3)],
	  [],
	  [specializationOf(e_1,e_3)])).

decl('Inference', 20, 'specialization-alternate-inference',
     rule([e_1, e_2],
      [specializationOf(e_1,e_2)],
      [],
      [alternateOf(e_1,e_2)])).

decl('Inference', 21, 'specialization-attributes-inference',
     rule([e_1, attrs, e_2],
	  [entity(e_1, attrs), specializationOf(e_2,e_1)],
	  [],
	  [entity(e_2, attrs)])).

%% Constraints.  Most of these remain to do.

decl('Constraint',56, 'membership-empty-collection',
     rule([c,e],
	  [hasMember(c,e),'prov:EmptyCollection \\in typeOf(c)'],
	  [],
	  ['False'])).




% rule(vars,hyps,vars,concl)

emit(X,Y,Z) :- atom(X),atom_concat(Y,X,Z).
emit(X,Y,Z) :- number(X),number_codes(X,Xc),atom_codes(X2,Xc),atom_concat(Y,X2,Z).

emitListSep(_Sep,_Emit,[]) --> [].
emitListSep(_Sep,Emit,[P]) --> call(Emit,P).
emitListSep(Sep,Emit,[P,Q|Ps]) -->
	call(Emit,P),
	emit(Sep),
	emitListSep(Sep,Emit,[Q|Ps]).


latexPred(A) --> {atom(A)},emit(A).
latexPred(T) -->
	{T =.. [F|Ts], Ts \= []},
	emit(F),
	emit('('),
	latexPreds(Ts),
	emit(')').

latexPreds(Ps) --> emitListSep(',', latexPred, Ps).

latexConj(Ps) --> emitListSep(' \\wedge ', latexPred, Ps).

latexQuantify(_Q,[]) --> [].
latexQuantify(Q,Xs) --> {Xs \= []},
	emit(Q),
	emitListSep(',', emit, Xs),
	emit('.~').

latexRule(Xs,Hyps,Ys,Concls) -->
        latexQuantify('\\forall ',Xs),
	latexConj(Hyps),
	emit(' \\Longrightarrow '),
	latexQuantify('\\exists ',Ys),
	latexConj(Concls).

latexInference(Xs,Hyps,Ys,Concls) -->
        emit('\\begin{array}[t]{l}\n'),
	latexQuantify('\\forall ',Xs),
	latexConj(Hyps),
	emit('\n\\\\\n\\Longrightarrow\n\\\\\n'),
	latexQuantify('\\exists ',Ys),
	latexConj(Concls),
	emit('\n\\end{array}').
	

latexRules(rule(Xs,Hyps,Ys,Concls)) -->
	emit('<math>\n'),
% Change this to change from logical formula to inference rule format
	latexRule(Xs,Hyps,Ys,Concls),
	emit('\n</math>').

latexRules(comment(Comment,Rules)) -->
	emit(Comment),
	latexRules(Rules).
latexRules(rules(L)) -->
	latexRuleList(L).

% only handles one nesting level
latexRuleList([]) --> [].
latexRuleList([R|Rs]) -->
	emit('\n#'),
	latexRules(R),
	latexRuleList(Rs).

latexWiki(Type,Num,Name,Rules) -->
	emit('=== '),
	emit(Type),
	emit(' '),
	emit(Num),
	emit(' ('),
	emit(Name),
	emit(') ===\n'),
	latexRules(Rules),
	emit('\n').



%% HTML stuff

%% Todo: Recognize subscripts and translate to <sub>

emitVar(A) --> {split('_',A,X,I), !},
	emit(X),
	emit('<sub>'),
	emit(I),
	emit('</sub>').
emitVar(A) --> emit(A).

split(C,A,A1,A2) :- atom(A),
	atom_chars(A,L),
	append(L1,[C|L2],L),
	atom_chars(A1,L1),
	atom_chars(A2,L2).

htmlPred(A) --> {atom(A)},
	emitVar(A).
htmlPred(T) -->
	{T =.. [F|Ts], Ts \= []},
	emit(F),
	emit('('),
	htmlPreds(Ts),
	emit(')').

htmlPreds(Ps) --> emitListSep(',', htmlPred, Ps).

htmlConj(Ps) --> emitListSep(' &#8743; ', htmlPred, Ps).

htmlQuantify(_Q,[]) --> [].
htmlQuantify(forall,Xs) --> {Xs \= []},
	emit('&#8704; '),
	emitListSep(',', emitVar, Xs),
	emit('. ').
htmlQuantify(exists,Xs) --> {Xs \= []},
	emit('&#8707; '),
	emitListSep(',', emitVar, Xs),
	emit('. ').

htmlRule(Xs,Hyps,Ys,Concls) -->
        htmlQuantify(forall,Xs),
	htmlConj(Hyps),
	emit(' &#10233; '),
	htmlQuantify(exists,Ys),
	htmlConj(Concls).

	

htmlRules(rule(Xs,Hyps,Ys,Concls)) -->
	emit('<span class="math">'),
	htmlRule(Xs,Hyps,Ys,Concls),
	emit('</span>').

htmlRules(comment(Comment,Rules)) -->
	emit(Comment),
	htmlRules(Rules).
htmlRules(rules(L)) -->
	emit('<ol>'),
	htmlRuleList(L),
	emit('</ol>').

% only handles one nesting level
htmlRuleList([]) --> [].
htmlRuleList([R|Rs]) -->
	emit('<li>'),
	htmlRules(R),
	emit('</li>'),
	htmlRuleList(Rs).

htmlDecl('Inference',_Num,Name,Rules) -->
	emit('<div class="inference" id="'),
	emit(Name),
	emit('">'),
	htmlRules(Rules),
	emit('</div>\n').
htmlDecl('Constraint',_Num,Name,Rules) -->
	emit('<div class="constraint" id="'),
	emit(Name),
	emit('">'),
	htmlRules(Rules),
	emit('</div>\n').


writeEach(_Target,_Out,[]).
writeEach(Target,Out,[Num|Nums]) :-
	decl(Type,Num,Name,Rules),
	call(Target,Type,Num,Name,Rules,'',X),
	write(Out,X),
	flush_output(Out),
	writeEach(Target,Out,Nums).

		
main(Target,F) :- open(F,write,Out),
        findall(X, decl(_,X,_,_),Xs),
	writeEach(Target,Out,Xs),
	close(Out).

main :- findall(X, decl(_,X,_,_),Xs),
	writeEach(htmlDecl,user,Xs).

