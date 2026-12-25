# How the reconstruction is checked

A record says `matches` only if a test proves it, and CI repeats the test on every push.

`tests/swf/match.py` compiles every file in `src/<build>/` and compares the result byte for byte with every movie that has the
script. A script counts only if all its copies are identical. FFDec just takes the byte code out of the movies; the compiler
is ours ([as2c](as2c.md)).

Two scripts are the same only if both FFDec's text and the byte code are. Some movies hold code that reads the same but was
compiled differently; those are separate scripts, each with a status of its own.

The source comes from our decompiler, so a match proves that it says the same as the original, not that Poptropica's own
source looked like it: names of local variables, types and comments are gone.

Not covered:

- ActionScript 3 (`as3`), which needs another compiler.
- Everything in a movie that is not code: art, sound, timelines, placement.
- Whether the rebuilt code runs. Byte code that is identical behaves the same, but nothing here plays the game.
