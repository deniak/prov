
% Rudimentary import of PROV-XML
% stephen.cresswell@tso.co.uk
%
% Uses SWI-Prolog XML parser
%
% Issues:
%
% - Doesn't handle bundle
%
% - Using dialect(xmlns) option causes namespace expansion to
%    the form URI:LocalName. Namespace prefixes within attribute 
%    values and content are preserved are prefixes - but the
%    prefix mappings are not preserved in the output.
%

ns(prov,'http://www.w3.org/ns/prov#').

% Read XML from Filename and
% bind J to a list of Prolog terms like
%  [activity('ex:a1',_,_,[]), ... ]
provx_load(Filename,K):-
	load_structure(Filename,X,[dialect(xmlns),space(remove)]),
	provx(X,J),
	postprocess(J,K).

provx([],_).
provx([element(Prov:document,_,Contents)|Elements],J):-
	ns(prov,Prov),
	provx_expressions(Contents,J),
	provx(Elements,J).

provx_expressions([],[]):-!.

% This doesn't handle the case of alternate and specialization correctly,
% since they don't have an id or attributes
provx_expressions([element(Prov:Name,Attrs,Contents)|Elements],[Expression|J]):-
	ns(prov,Prov),
	template(Name,TArgs),
	attribute_value(Prov:id,Attrs,ID),
	provx_args(TArgs,Contents,Args),
	Expression=..[Name,ID|Args],
	!,
	provx_expressions(Elements,J).
provx_expressions([E|_],_):-
	write('Failing on '),write(E),nl,
	fail.

provx_args([],Elements,[Attrs]):-
	% Additional attributes
	!,
	provx_attributes(Elements,Attrs).
provx_args([Name|TArgs],[element(Prov:Name,Attrs,Contents)|Elements],[Value|Values]):-
	% obligatory argument
	ns(prov,Prov),
	!,
	arg_value(Attrs,Contents,Value),
	provx_args(TArgs,Elements,Values).
provx_args([+Name|TArgs],[element(Prov:Name,Attrs,Contents)|Elements],[Value|Values]):-
	% optional argument present
	ns(prov,Prov),
	!,
	arg_value(Attrs,Contents,Value),
	provx_args(TArgs,Elements,Values).
provx_args([+_|TArgs],Elements,[_|Args]):-
	% optional argument absent
	!,
	provx_args(TArgs,Elements,Args).
provx_args([-Name|TArgs],[element(Prov:Name,Attrs,Contents)|Elements],[Value|Values]):-
	% optional argument present
	ns(prov,Prov),
	!,
	arg_value(Attrs,Contents,Value),
	provx_args(TArgs,Elements,Values).
provx_args([-_|TArgs],Elements,[null|Args]):-
	% optional argument absent
	!,
	provx_args(TArgs,Elements,Args).
provx_args(TArgs,Elements,_):-
	write('Failing on args'),write(Elements),nl,
	write('Expected '),write(TArgs),nl,
	fail.

provx_attributes([],[]).
provx_attributes([element(Key,Attrs,Contents)|Elements],[Key=Value]):-
	Contents=[Value|_], % Expecting Contents single element list containing atom
	provx_attributes(Elements,Attrs).

% If no Name=Val pair in Attrs, succeed anyway with Val unbound
attribute_value(Name,Attrs,Val):-
	memberchk(Name=Val,Attrs),
	!.
attribute_value(_,_,_).
	
arg_value(Attrs,_,ID):-
	% Find an ID
	ns(prov,Prov),
	memberchk(Prov:ref=ID,Attrs),
	!.
arg_value(_,[Content|_],Content).
	% Find content


% Arguments for each type of expression
% '+' prefix indicates optional argument
%   - we need a placeholder in Prolog term, but value might not be provided
template(entity,[]).
template(activity,[+startTime,+endTime]).
template(agent,[]).

template(wasGeneratedBy,[entity,+activity,+time]).
template(used,[activity,entity,+time]).

template(wasInformedBy,[informed,informant]).
template(wasStartedBy,[activity,+trigger,+starter,+time]).
template(wasEndedBy,[activity,+trigger,+ender,+time]).
template(wasInvalidatedBy,[entity,+activity,+time]).

template(wasDerivedFrom,[generatedEntity,usedEntity,-activity,-generation,-usage]).
template(wasAttributedTo,[entity,agent]).
template(wasAssociatedWith,[activity,+agent,-plan]).
template(actedOnBehalfOf,[delegate,responsible,+activity]).
template(wasInfluencedBy,[influencee,influencer]).
template(specializationOf,[specificEntity,generalEntity]).
template(alternateOf,[alternate1,alternate2]).

expand(X,Y) :- (X == null -> Y = _; Y = X).

postprocess([],[]).
postprocess([specializationOf(_,E1,E2,_)|J],
	    [specializationOf(E1,E2)|K]) :-
	!,postprocess(J,K).
postprocess([alternateOf(_,E1,E2,_)|J],
	    [alternateOf(E1,E2)|K]) :-
	!,postprocess(J,K).
postprocess([wasDerivedFrom(ID,E2,E1,A,G1,U1,Attrs)|J],
	    [wasDerivedFrom(ID,E2,E1,A,G2,U2,Attrs)|K]) :-
	!,
	(A == null
	-> (G2 = G1, U2 = U1)
	; (expand(G1,G2),expand(U1,U2))),
	postprocess(J,K).
    
postprocess([A|J],[A|K]) :- postprocess(J,K).
	    