# CtCI in Ruby

Cracking the Coding Interview, 6th edition, worked as a rotation rather than a
checklist. Forty-eight problems, three encounters apiece, drawn across chapters
so that the problem arrives without its label.

## Running things

```sh
rake                  # everything: lib is green, unwritten problems are red
rake focus[4.5]       # just that problem's tests, which is the sitting
rake plan             # the rotation, and where each problem stands
rake stub[1.7]        # solution stub + test skeleton for a new problem
rake retire[4.5]      # attic the current solution, leave an empty stub
```

`rake test` across the whole repo is meant to look like work outstanding: a
stub raises `NotImplementedError`, minitest reports it as an error, and an
unwritten problem is red rather than skipped. During a sitting, use `focus`.

Problem numbers with two solutions take a suffix — `rake stub[16.25-dll]`.
Passing the bare number (`16.25`) acts on both.

## Session mechanics

Twenty-five minutes on the clock. Then the hint index in the back of the book.
Then the solution. The outcome — clean, hint, solution, dead — goes in
`log.md`, and loop 4 onward is composed from that file.

A re-run starts from a red suite and an empty solution file. `rake retire`
enforces it: the old attempt moves to `attic/loopN/` and a stub with the right
class and method signatures takes its place. Reading a prior solution and
nodding at it is the failure mode this whole structure exists to prevent.

## Layout

```
lib/ctci/       plumbing: heap, trie, node classes, graph, bit helpers
solutions/chNN/ disposable, rewritten every encounter
test/           permanent, committed, the contract for each problem
test/lib/       tests for the plumbing, green from the start
attic/loopN/    prior attempts, moved rather than deleted
problems.yml    the rotation as data; the rake tasks read it
log.md          what happened, and therefore what loop 4 looks like
```

The line between `lib/` and `solutions/` is the line between plumbing and the
question. The heap, the trie, the node classes and the bit helpers are written
once and never re-derived. Anything that *is* the problem gets rewritten from
scratch every time.

The attic exists because the diff between attempt one and attempt three is the
most interesting artifact this exercise produces.

## Chapters

In rotation: 1 (Arrays and Strings), 2 (Linked Lists), 3 (Stacks and Queues),
4 (Trees and Graphs), 5 (Bit Manipulation), 8 (Recursion and DP), 10 (Sorting
and Searching). 16 and 17 enter at loop 3 as the difficulty tier.

Out: 12 and 13 are language trivia; 15 is a strange exercise under the GVL;
11 and 14 are an evening's reading for a Rails engineer, not a rotation slot;
6 is nostalgia; 7 is worth one sitting. 9 is read, not solved — its system
design material is thin against what a staff loop actually asks.

## Ruby-specific friction

There is no heap in the stdlib and about six problems want one, so `lib/ctci/heap.rb`
is a fixed cost paid in loop 1's first session.

`Array#shift` is amortized O(1) in MRI via the shared-buffer offset, so a naive
queue needs no apology.

Chapter 5 is the real mismatch. `Integer` is arbitrary precision: no 32-bit
wraparound, `>>` sign-extends forever, no unsigned shift operator.
`lib/ctci/bits.rb` puts the book's premises back with `& 0xFFFFFFFF` and an
explicit `ushr`. Having to reach for it deliberately is arguably more
instructive than getting the semantics for free.

## Conventions the tests assume

- Solutions live in `CTCI::`. Pure functions are modules with `module_function`;
  problems that are really an object are classes.
- Linked list questions take a `CTCI::LinkedList` when the list is the subject
  and a bare `CTCI::Node` chain when the head is.
- 4.5 grades `left <= current < right`, so equal values live on the left. The
  `TreeNode.bst` helper inserts the same way.
- Where the answer is not unique (a magic index, the order of a power set), the
  test asserts the property rather than one particular output.
