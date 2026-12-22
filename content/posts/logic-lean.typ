//#import "/src/util.typ": img

#let post = (
  slug: "logic-lean",
  title: "Realisations with Logic (in Lean)",
  date: datetime(year: 2026, month: 12, day: 21),
  tags: ("formal methods", "logic"),
  summary: "Why didn't I do this earlier?",
  body: [

    Coming home for winter break, I decided to play #link("https://adam.math.hhu.de/g/trequetrum/lean4game-logic")[A Lean Intro to Logic] for fun. I really enjoyed it, and it made me realise that I took my proofs / logic / mathematical rigour coursework in the wrong order.

#quote(block: true)[At the end of my first year, I took my Computer Science department's introductory 'Discrete Mathematics' course. I didn't really understand what was going on or why we were so obsessed with "showing both directions". In my second year, going through graph theory then algorithms, I started to get some idea of what was going on on, and liked it.

However, it was only at the end of second year where I took my Theory of Computation course and the Math department's 'Mathematical Reasoning' class that I really started to appreciate the beauty of really proving something, though still somewhat stumbling around. Now partway through my third year, I've finished my Philosophy department's upper division logic coursework and I feel like a wizard summoning truth through weird incantations like _modus tollendo ponens_.]

Maybe it shouldn't have taken a random Lean4 game to realise it, but I feel like I did it all backwards. How to reason about proofs in Logic should have been the first course I took in this cluster, building sturdy foundations upon which the rest of this knowledge would have slotted in. It certainly didn't help that I was pretty lost on what I actually wanted to do for the first couple of years.

After having an underlying understanding of TFL and FOL proofs in the Fitch system from my philosophy coursework (and #strike[practicing] procrastinating on #link("https://carnap.io")[Carnap], the Haskell-based proof assistant for teaching introductory logic), making the jump to Lean was way easier because I was not tripping over myself on proof structure but just enjoying figuring out how to supply the proof terms.

It also drives home the ideas of completeness and soundness of proof systems since I can compare two systems I know side by side! Here are two proofs of the same theorem: $((P ∧ Q) ↔ (R ∧ Q)) ↔ (Q → (P ↔ R))$. You might notice that the structure of the Lean one and the Fitch one match quite closely.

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
--------------------------------------------
 1 │ │ (P ∧ Q) ↔ (R ∧ Q)        :AS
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

One thing I didn't expect is that the game provides such a nice segue to functional programming since it's all about partial application and currying functions to construct the right proof term! That implications can be represented as functions made me laugh when I realised I was just chaining functions. It was nice to be able to do type annotations too, like I can in pencil and paper proofs.

//Doing https://adam.math.hhu.de/g/trequetrum/lean4game-logic/ really drives home the fact that in Lean4 proof terms are just functions; proof = program. The negation world is really nice for this since you're entirely reliant on partial application and currying functions together to build your proof terms. I feel like other approaches which are tactics first (Lean's specialty, after all) did not help me grok the necessary intuition.
//Knowing that it's just a matter of type-checking, etc. is greatly helpful for my paper-and-pencil proofs too!

//I need to get around to reading books like PROOF=PROGRAM because I want to get more into automated theorem provers that rely on proof terms rather than tactics. Still, seems like the overwhelming force of popularity, thanks to billions in VC-funded RL hours, have favoured Lean4 as the verification engine. Dunno how well Anthropic's new rust-like language will fare, though again that's more for performant correct code rather than proving theorems.

Repeatedly typing `exact fun _ => ...` is quite fun; a lot more than just trusting the proofs an AI gives you (even if the kernel says it is worthy).

On that note, I didn't like the redux worlds as much because overreliance on tactics is rather off-putting to me. It's a lot less satisfying and I feel like I'm just reaching around for `intro`'s and `rw`'s in the dark rather than stringing together the functions I need myself.  I'm sure there's a better middle-ground but the redux worlds want to emphasise the power of tactics so they drag you away from it.

On that note, I'll be working my way through some of the other games on the same server (luckily its open source so I have a backup way of playing them) as a means of procrastinating on other work I should be doing, like what initially put me onto Lean in the first place -- formalising weird automata from my Theory of Computation class.
]
)
