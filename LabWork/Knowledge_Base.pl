
% Knowledge Base 1: Facts

boy(ankit).
boy(animesh).
boy(avhaya).

student(ankit).
student(animesh).
student(avhaya).

plays(ankit, football).
plays(animesh, cricket).
plays(avhaya, basketball).

club_member(ankit).
club_member(animesh).


% Knowledge Base 2: Rules and Inference

happy(ankit).
happy(animesh).
happy(avhaya).

listens_to_music(ankit).
listens_to_music(animesh).

plays_music(X) :-
    listens_to_music(X).

enjoys_party(X) :-
    happy(X).


% Knowledge Base 3: AND and OR

club_member(ankit).
club_member(animesh).
club_member(avhaya).

completed_training(ankit).
completed_training(animesh).

won_competition(avhaya).
advanced_training(avhaya).

qualified(X) :-
    club_member(X),
    completed_training(X).

qualified(X) :-
    won_competition(X).

qualified(X) :-
    advanced_training(X).


% Knowledge Base 4: Variables and Unification

woman(ankit).
woman(animesh).
woman(avhaya).

likes(ankit, mango).
likes(animesh, apple).
likes(avhaya, banana).

student(ankit).
student(animesh).
student(avhaya).


% Knowledge Base 5: Variables Inside Rules

loves(ankit, animesh).
loves(avhaya, animesh).
loves(animesh, ankit).
loves(rita, ankit).

jealous(X, Y) :-
    loves(X, Z),
    loves(Y, Z).
