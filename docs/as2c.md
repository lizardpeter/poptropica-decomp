# Compiler and decompiler for the Flash code

The classic client is ActionScript 1 and 2, nearly all of it compiled by Macromedia's and Adobe's Flash. Two tools from
`ub-funkeys-decomp` undo and redo that exactly:

- `tools/swf/as2d.py` turns byte code into source. It knows only the patterns Macromedia's compiler writes; anything else
  is an error, not a guess.
- `tools/swf/as2c.py` turns source into the same bytes. `tests/swf/match.py` compares them with the originals.
- `tools/swf/avm1.py` lists byte code, for looking at differences.

FFDec's text stays in `analysis/swf/`, for everything not covered here. It cannot be compiled back: it loses `switch`, `else`
after `return`, casts and some assignments.

## What the source looks like

It is ActionScript 2 with a few additions where the byte code holds something the language does not show:

| Written | Meaning |
|---|---|
| `_loc3_` | A local variable in register 3. Its name is not in the movie. |
| `function f(a, b) /*: 5 3 0 */` | 5 registers, `a` in 3, `b` in none. Only where the usual order does not give the original. |
| `<Type>(x)` | A cast. Flash writes `Type(x)`, which looks like a call of a function. |
| `var a:B /*: name */` | The variable is called `a:B`, from Flash 5 syntax. |
| `this.__set__p(this.__get__p()++)` | `this.p++`, where `p` is a property of the class with a getter and a setter. |
| `#linkage "Id" Class` | Added by Flash to connect a library symbol with its class. |

Types of variables and parameters are not in the byte code, so they are missing. Class variables that are never given a
value are missing too.

## Rules of the original compiler

- Zero is written as a double, other whole numbers as integers.
- If any string is used twice, all strings go to a table, up to 64 KB; the rest is written in place.
- `x = x + 1` and `x++` are different code.
- In `a ? b : c`, `c` comes first.
- Two negations in a row in a condition are left out.
- Registers: `this`, `arguments`, `super`, `_root`, `_parent`, `_global` if used, then parameters and variables.
- A function that uses `eval()` or `with`, or needs no register, has its variables by name.
- Flash 6 has no register functions. A function that uses registers saves them first and puts them back at the end.
- Leaving a `for..in` early takes the remaining names off the stack.
- Inside `with`, `_x` and the like are ordinary variables.
- A class of more than 32 KB is jumped over in two steps.
- A setter returns the value of its getter.
- `catch(e:Type)` tests the type by a cast, and throws again if no type fits. `catch(e)` has its variable in the instruction
  itself. `finally` does not occur in the game and is not supported.
- `loadVariablesNum(url, 0)` is not the same code as `loadVariables(url, "_level0")`.

## What does not match yet

38 scripts of `as2` and 10 of `as3`; `match.py promote <build>` lists them with the reason. For `as2`:

- **Other compilers:** `SteamBattery.swf`, `Clawgame.swf` and `bridgeTangramGame.swf` have code that Flash would not write
  (integer zeros, unmerged pushes, functions without registers). They hold 28 of the 38.
- **Rules not found yet:** assignments joined by a comma (`BumperCars.swf`, `Squirrel.as`), the order of registers in one
  function (`sceneCatch.swf`), and single cases in the rest.
