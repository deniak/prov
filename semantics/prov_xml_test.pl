
test1(J):-
	provx_load('constraint_test_provx/unification-usage-s2-PASS-c23.provx',J).

% Test and report on directory of .provx files
% - only tests whether the mapping completes, 
%  not whether result is correct,
test2(File,Files,J):-
	Dir='constraint_test_provx',
	directory_files(Dir,Files),
	sort(Files,Files1),
	member(File,Files1),
	\+memberchk(File,['.','..']),
	absolute_file_name(File,AbsFile,[relative_to(Dir)]),
	exists_file(AbsFile),
	succeeds(provx_load(AbsFile,J),PassOrFail),
	write(PassOrFail),write(' '),write(File),nl,nl.

test_all:-
	test2(_,_,_),
	fail.
test_all.
	
succeeds(Goal,pass):-
	call(Goal),
	!.
succeeds(_Goal,fail).
