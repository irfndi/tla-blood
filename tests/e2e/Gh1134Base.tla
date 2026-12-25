---- MODULE Gh1134Base ----
EXTENDS FiniteSets, Integers, TLC

CONSTANT UserIDs
VARIABLE State

StateMachine == INSTANCE Gh1134UserStateMachine
====
