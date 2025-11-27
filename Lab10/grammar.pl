% Basic sentence structure: noun phrase + verb phrase
sentence(Sem) --> 
    noun_phrase(Subj),      % Subject of the sentence
    verb_phrase(Subj, Sem). % Action with semantic meaning

% Noun phrase: determiner + noun (e.g., "the cat")
noun_phrase(Subj) --> 
    determiner, 
    noun(Subj).

% Noun phrase without determiner (e.g., "cat")
noun_phrase(Subj) --> 
    noun(Subj).

% Verb phrase: verb + object, builds semantic structure
verb_phrase(Subj, Sem) --> 
    verb(V), 
    noun_phrase(Obj), 
    { Sem =.. [V, Subj, Obj] }. % Creates term like: eats(cat, fish)

% Determiners: articles
determiner --> [the].
determiner --> [a].
determiner --> [an].

% Nouns: basic entities
noun(cat) --> [cat].
noun(dog) --> [dog].
noun(fish) --> [fish].
noun(bird) --> [bird].
noun(mouse) --> [mouse].
noun(person) --> [person].

% Verbs: actions
verb(eat) --> [eats].
verb(see) --> [sees].
verb(chase) --> [chases].
verb(love) --> [loves].
verb(bite) --> [bites].

% Extended noun phrase with adjectives (e.g., "the big angry cat")
noun_phrase_extended(entity(Subj, Mods)) --> 
    determiner, 
    adjectives(Mods),  % List of modifiers
    noun(Subj).

% List of adjectives (can be empty)
adjectives([]) --> [].
adjectives([M|Ms]) --> 
    adjective(M),      % Get one adjective
    adjectives(Ms).    % Get remaining adjectives

% Adjectives: descriptive words
adjective(big) --> [big].
adjective(small) --> [small].
adjective(angry) --> [angry].
adjective(happy) --> [happy].
adjective(fast) --> [fast].
adjective(hungry) --> [hungry].

% Sentence with adjectives
sentence_with_adj(Sem) --> 
    noun_phrase_extended(Subj), 
    verb_phrase_extended(Subj, Sem).

% Verb phrase with extended noun phrases
verb_phrase_extended(Subj, Sem) --> 
    verb(V), 
    noun_phrase_extended(Obj), 
    { Sem =.. [V, Subj, Obj] }.

% ?- phrase(sentence(S), [the, cat, eats, fish]).
% S = eat(cat, fish) .

% ?- phrase(sentence(S), [a, dog, sees, the, bird]).
% S = see(dog, bird) .

% ?- phrase(sentence(S), [the, mouse, chases, a, cat]).
% S = chase(mouse, cat) .

% ?- phrase(sentence_with_adj(S), [a, small, angry, dog, sees, the, bird]).
% S = see(entity(dog, [small, angry]), entity(bird, [])) .

% ?- phrase(sentence(eat(dog, fish)), Words).
% Words = [the, dog, eats, the, fish] .