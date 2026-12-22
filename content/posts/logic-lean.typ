//#import "/src/util.typ": img

#let post = (
  slug: "logic-lean",
  title: "Fun with Logic (in Lean)",
  date: datetime(year: 2026, month: 12, day: 21),
  tags: ("formal methods", "logic"),
  summary: "Why didn't I do this earlier?",
  body: [

I took my proof / mathematical rigour coursework in the wrong order.

At the end of my first year, I took my Computer Science department's introductory Discrete Mathematics course. I didn't really understand what was going on or why we needed to do things in the way we were. In my second year, going through graph theory then algorithms, I started to get a better understanding and appreciation. However, it was only at the end of second year where I took my Theory of Computation course and the Math department's Mathematical Reasoning class that I really started to appreciate the beauty, but also get an inkling of what was actually going on. Now at the start  of third year, I finished my Philosophy department's upper division FOL course and I feel like I did it all backwards. This should have been the first course I took, giving me an unshakeable foundation upon which the rest of the knowledge would have so easily slid in.

This revelation only came to me after doing the NNG4 Lean4 intro to logic game. After having an underlying understanding of TFL and FOL proofs in the Fitch system from my philosophy coursework (and Carnap.io for actually practicing them), making the jump to lean was way easier because I was no longer tripping over myself on proof structure, and had room to absorb how currying together proofs and programs were equivalent!

It also allowed me to appreciate the sheer expressivity of Lean's methods over the Fitch TFL in (let alone FOL) Carnap. Here's an example side-by-side of two proofs of the same theorem: $((P ∧ Q) ↔ (R ∧ Q)) ↔ (Q → (P ↔ R))$

```lean
example (P Q R : Prop): (P ∧ Q ↔ R ∧ Q) ↔ Q → (P ↔ R)  := by
  have h1 : ((P ∧ Q) ↔ (R ∧ Q)) → (Q → (P ↔ R)) :=
    fun (b1 : (P ∧ Q) ↔ (R ∧ Q)) => fun (q1 : Q) =>
      ⟨fun p1 => and_left (b1.mp (and_intro p1 q1)),
      fun r1 => and_left (b1.mpr (and_intro r1 q1))⟩
  have h2 : (Q → (P ↔ R)) → ((P ∧ Q) ↔ (R ∧ Q)) :=
    fun (b2 : (Q → (P ↔ R))) =>
      ⟨fun (c1 : P ∧ Q) => and_intro ((b2 (and_right c1)).mp (and_left c1)) (and_right c1),
      fun (c2 : R ∧ Q) => and_intro ((b2 (and_right c2)).mpr (and_left c2)) (and_right c2)⟩
  exact ⟨h1,h2⟩
```

```carnap
∅ ⊢ ((P ∧ Q) ↔ (R ∧ Q)) ↔ (Q → (P ↔ R))

 1 │ │ (P ∧ Q) ↔ (R ∧ Q)       :AS
 2 │ │ │ Q                      :AS
 3 │ │ │ │ P                    :AS
 4 │ │ │ │ P ∧ Q                :∧I 2 3
 5 │ │ │ │ R ∧ Q                :↔E 1 4
 6 │ │ │ │ R                    :∧E 5
 7 │ │ │ --
 8 │ │ │ │ R                    :AS
 9 │ │ │ │ R ∧ Q                :∧I 2 8
10 │ │ │ │ P ∧ Q                :↔E 1 9
11 │ │ │ │ P                    :∧E 10
12 │ │ │ P ↔ R                  :↔I 3-6 8-11
13 │ │ Q → (P ↔ R)              :→I 2-12
14 │ --
15 │ │ Q → (P ↔ R)              :AS
16 │ │ │ P ∧ Q                  :AS
17 │ │ │ Q                      :∧E 16
18 │ │ │ P ↔ R                  :→E 15 17
19 │ │ │ P                      :∧E 16
20 │ │ │ R                      :↔E 18 19
21 │ │ │ R ∧ Q                  :∧I 17 20
22 │ │ --
23 │ │ │ R ∧ Q                  :AS
24 │ │ │ Q                      :∧E 23
25 │ │ │ P ↔ R                  :→E 15 24
26 │ │ │ R                      :∧E 23
27 │ │ │ P                      :↔E 25 26
28 │ │ │ P ∧ Q                  :∧I 24 27
29 │ │ (P ∧ Q) ↔ (R ∧ Q)        :↔I 16-21 23-28
30 │ ((P ∧ Q) ↔ (R ∧ Q)) ↔ (Q → (P ↔ R))  :↔I 1-13 15-29
```

It provides such a nice bridge to functional programming since it's all about partial application and arranging the inputs in the right way.

Doing https://adam.math.hhu.de/g/trequetrum/lean4game-logic/ really drives home the fact that in Lean4 proof terms are just functions; proof = program. The negation world is really nice for this since you're entirely reliant on partial application and currying functions together to build your proof terms. I feel like other approaches which are tactics first (Lean's specialty, after all) did not help me grok the necessary intuition.
Knowing that it's just a matter of type-checking, etc. is greatly helpful for my paper-and-pencil proofs too!

I need to get around to reading books like PROOF=PROGRAM because I want to get more into automated theorem provers that rely on proof terms rather than tactics. Still, seems like the overwhelming force of popularity, thanks to billions in VC-funded RL hours, have favoured Lean4 as the verification engine. Dunno how well Anthropic's new rust-like language will fare, though again that's more for performant correct code rather than proving theorems.

Repeatedly typing `exact fun _ => ...` is quite fun; a lot more than just trusting the proofs an AI gives you (even if the kernel says it is worthy).

The forced use of tactics in the redux worlds is rather off-putting to me. It's a lot less satisfying and I feel like I'm reaching around for `intro`'s and `rw`'s in the dark rather than stringing together the functions I need myself.
]
)
