# Stories

Here we focus on fantasies, mostly on books / longer stories.

## No more updates

On the eve of turning 28,
I have more or less quit (serious) reading,
so I won't be updating this (frequently) anymore.
Will only update when I have some realizations.

I only read non-serious work like movies / light novel now, for stress relief.

This is because:

0. I won't do it for a living.
1. Time consuming.
2. Understanding the craft makes it less fun.
3. Can find flaws easily, and those annoy me.
4. My ability to analyze has plateaued.
5. No clear target for me to hit (unlike games).
6. Has become a source of stress, not relief.

Interestingly, it's easy to find flaws because baseline exists and is accessible (real life),
and that novel writing is essentially simulating many people by 1 person's imagination,
you either lack computation to do so, or lack the clean state separation (prevent global info), amongst other reasons.
Also, stories have to be interesting, naturally making some choices unrealistic.

This is true even for GOAT writer (JY), where there are numerous flaws.

In comparison, music is only good or better, never bad. Where book flaws can be bad or cringe.

## Brain

People like stories because it's a simulation (it's like memory) that lets us explore an alternative world / mind of people.

It satisfies your brain's prediction engine for some action / reward data, for exploration / exploitation with good pacing.

Exploration: Unexpected outcome, new states

Exploitation: It's the "realism" part, that makes you feel attached. You track the character's states and feel like its yours

Pacing: Shapes your mind's inference engine allow inference (reasonable), but not too well (unexpected).

So a story is good when it can walk down a unworn path, yet that path turns out to be compelling.

Attention: A story feels natural if the information delivered is well suited to attention, making info absorbing easier (e.g. camera pan, order of character actions).

## Framework

Atoms: Characters with traits and tendencies and correlated / conflicting objectives, world

Inference: unexpected but reasonable, forming events (lines / threads), mostly from character actions (low level).

Plot: then, you have the story woven from those lines (high level).

Engagement: Stakes (uncertainty) are the dense parts.

Climax: The densest part

Pacing: How it's delivered to readers

Realism: It affects readers' mental (atmosphere)

## How writing happens

### Simulation

Generate the game-script tree many ways (initial condition is the characters and their nature).
Each node is a decision / event.

### Planning

Highlight interesting paths in the game-script tree (plan out the story and the events).

### Assembly

Linearize the tree.
Adjust and select important events to present in ways natural to humans (pacing and storytelling).

### Delivery

The way words are fed to the reader, is a form of communication (good = clear).
Good delivery has good emphasis and is less tiring to read. Shows, don't tell.

**Emphasis**: techniques like contrasting, projection of mental state to environment.

**Pacing**:

Using various techniques, different angles / events to describe the same thing,
surprise the readers, while keeping the reader attention (by not being too predictable).

Tightly related to **info density**. Overly high: overwhelming / annoying, not high enough: boring / predictable.
A good writer can keep it high, but only when readers dig deep (my GOAT **Jin Yong** of course),
so each level of understanding has an managable but good info, but gets uncovered when you dig deeper.

Telling things readers already know can hurt pacing, but if done well and not over, can have good emotion resonance / embellishment (emotion is a form of info).

**Attention**:

Enumerating concrete instances to defining behaviors abstractly
(e.g. describe in detail about the first few people passing by,
and then said there are several groups passing by, which is how the brain works).
This helps lessen cognitive load.

## When stories are good

Unexpected, but reasonable (requires creativity).
Amusing = not predictable (creative). This is an optimization problem.

Emotion vs logic (good stories make you learn about humans)

Something new (creative, surprising)

Writing = ability to describe with ease,
and to convey what's going on to the reader (info density).

Good writing = effortless, disappears into the background
(I think it serves the plot, not the other way around).

Engaging (keeps you thinking, suspense).

Pacing:
too fast: exhausting, no meaningful connection;
too slow: dull, boring, non engaging.

Having threads to connect the plots
(s.t. the stories aren't too modular and are connected),
and keep the readers engaged and focused.

Relatable characters (make you care)

Mimics how humans acquire information in real life (realism)

**Show don't tell**

Being too straightforward and linear (no branching) can be too predictable and simple, because it is not how a person's attention shifts.

## Personally

_I personally use this metric: Do I want to read it a second time?_

## Story architecture

### Adventure vs Mystery

**Adventure** = open ended, divergent, no ending.

The story starts from a fixed place and gets wider.

**Mystery** = close ended, convergent, must end.

The story starts with a lot of possibilities and narrow.

Other genres e.g. romance, horror are just flavors.

### Story telling

For a single plot line, event system + filtering (how many details e.g. only record changes in mindset / reactions and ofc. dialogue)

### Connections

Clues are cross component (long range, weakly connected) link.

2 types of connections: spatial (across people) vs temporal (time, sequential)

### Plot lines

Plot lines = many things happening at once.

Multiple threads from a single POV is possible, because each "thread" is caused by the "world" reacting, evolving, and forming **unintended** / non obvious consequences from one thread's POV.

Of course that is if it is tracable. Sometimes author simply had a mind change and retrospectively added settings, which doesn't count.

This is a different metric from how "long" / "deep" the thread is, which is quantified by the new "state" (irreversible state change) the thread is in.

#### Types of threads

Both expand the world size. Both make the world more complicated. Both test memory.

But true multithreading is the one that makes it truely unpredictable.

1. Threads affecting each other.

True multi-threaded. Can only be simulated sequentially because each event can affect each other. World size scale by binomial coefficient `C(n, k)` (interleaving).

2. Threads not affecting each other.

Fake multi-threaded. Can be simulated in parallel (fork). World size scale linearly.

E.g. Expanding a fantasy world with parallel set of people.

E.g. Slice of life: events can be recurring but no **irreversible** state change happens. Stories interleave with self.

#### Spacial connections: Connected characters.

The more the merrier.

If multiple peoples fate are connected together, things happening at one place cannot be _modular_, affecting only itself.
Each story / plot line will not be self contained, but far reaching in terms of effect.

Lots of clues that get picked up later, which causes further changes in other characters' behaviors.

#### Temporal connections: Decision making.

The more the merrier.

One scene affects the outcome on a person / plot line heavily.
If a person's decisions have meanings, it is highly coupled in temporal dimension.

Chain effect: one thing causes the next.

Actions have meanings, where they affect outcome.

#### Ablation study

We can study connections with ablation study; remove one component and observe the difference.

Remove 1 scene in a tight plot -> many changes needed elsewhere
leaky: change needed for connected components,
sequential: time dependence requires changing the following scenes,
whereas a removal of a chapter in a loose plot may not even be noticeable in plot.

### Engaging stories (human mechanism)

Human brains are a bunch of neurons, so let's discuss with regards to how good stories optimize reward functions in our brain.

#### Attention

Pull model / lazy evaluation. If a story follows natural order of the way attending to things, it's easier to consume.

Don't show the world at once, from the god viewpoint (too plain and straight forward) makes the story boring.
But rather, follow the characters' attentions.
Showing the events (from characters) as they become relevant both streamlines the storytelling and is more realistic.

Stories should have good pace (arrange the infos / reveal in what order?) and keep the readers engaged. Quick pace may be overwhelming, slow pace may be underwhelming.

#### Exploration & Exploitation

**Unexpected, but reasonable**. New aspect revealed, new potential uncovered.

Reasonable = exploitation

Unexpected = exploration

Good stories keeps you guessing due to having lots of options, just like real life.

Having twists and turns (perhaps caused by conflicts or revealing new info).
Without twists, it would be linear, and would be predictable.
This also keeps the state of the story complex,
and each character would have more flexibility in performing actions (less predictable, more exploration).

A good twist survives re-read, because both sides are **reasonable**.
A cheap one is not reasonable (unearned, thin, hides too much info) or expected (predictable).

#### Action & Reward

A character in the book makes a decision, you get to observe how good it is (how much reward is received).

This requires very a lot of memory s.t. characters behave like themselves.

Having _conflicts, tension, and stakes_. Without conflicts, it would just be a linear story. This makes the stories exciting (decision has meanings). Without stakes, it's someone else's story.

Climax and conflicts: Exploiting multiple plot lines' decision points.

Right place, right time, right character: This coupled with chain effect makes the plot interesting yet realistic. Characters shouldn't be overly lucky. Some luck is OK.

#### Immersion & Realism

##### Show, don't tell. (delivery)

Show = concrete

Tell = abstract

**Show, don't tell means to give readers a concrete example rather than an abstract account of events.**

**Dramatization** means to reveal information from creating an event. So it's show don't tell again.

##### Following some underlying logic. (world building)

Reveal the world little by little from details and characters' behaviors, makes it more more realistic rather than forced.

Their decisions have to move you: you need to feel attached, and there are stakes.

Realistic: Consistent with the world you built (underlying logic).

This allows readers to get emotionally invested (you are eliciting emotion simply becasuse readers are immersed and believe they get affected by the plot).

This is the ultimate goal.

#### Narration

What the story is made out of:

1. Scene
2. Dialogue
3. Actions
4. Mental activity
5. Biased narration (from a character's viewpoint)
6. Unbiased narration (from a neutral viewpoint)

### Entities management

Regarding entities management, there are 2 types: people and events.

People should drive events, not the other way around (would be too coincidental).

#### Event management / transmission system (pacing).

Pacing = event filtering system. Plot = connections of the events.
Good pacing = good filter.

How many events to write?

Too many: Too exhausting.

Too few: Too boring, predictable.

Good pacing alternates between fast and slow, s.t. your mind's inference engine won't get too adapted (too slow, nothing to update) or feeling lost (too fast, overwhelmed).

#### People management (scaling)

How many people to write?

Too many: Attention is split, no time to feel attached, taxing.

Too few: As novels already depict fewer people than in real life, it would be unnatural and predictable and too simple if there are too few people involved.

Since people drive events, too few events can be generated.

#### Balance

Number of events and number of people should scale with the length of the story.
This keeps individual threads simpler and in check (easier for readers to understand),
as well as introducing many more various elements to keep readers engaged.

If too many events happen to a too small subset of people (non main character), it can feel tiring, soapy, and would be difficult to convince readers of the back and forth change of mindset.

As well as being predictable.

## Good characters

Realistic character depiction involves a lot of subtext, requiring readers to be actively involved, and characters cannot be monotonous (3D).

Does not have the view of god (reader). This includes: talking "out of character" to tell the plot, revealing their own mind (in an out of character way) to tell readers what they are thinking.

Main character should evolve / develop, and side characters should react (both avoid being monotonous, but evolving side characters may be hard to show, and also we don't know their mental states).

### Plot device

I think plot devices stem from bad character writing (un-reasonable),
this is opposite to slice of life (expected, non memorable).

Each character should be optimizing for their own goals (with their own view, history, experience, and story).

Should not be a plot device (plot would have to be good despite each character making the most "obvious" choice from their own view).

Plot device usually stems from flat characters, that characters make a decision that is oversimplified and feels convenient.

They serve the plot's / main character's need rather than themselves (world spinning around MC). Or, conflict for the sake of conflict (still serving the plot's needs).

Or changing the minds of characters when it suits them (character behaves inconsistently or not using all of their tools). This still falls under over-simplification.

### 3D characters

3D = more depth = not flat
= multi objective / conflicts / layered emotions / motives / faceted / agenda
= more real, complex

This makes the character subtle and less granular, because it's no longer "black and white", the No. 1 tell of over-simplification.

Note that each objectives and conflict have to have weight / be costly. Or else the decisions are "trivial" not "costly" or "hard".

Decision is deep when cost (_stakes_) is high. Each decision is costly because each “aspect" is important

### Plot driven

= not character driven.

The characters' personalities do not influence the plot (only roles / events).

Role = actions predictable from a label (being conflicted and layered makes its role ambiguous -> character driven).

- You can substitute any character of same role and the plot would be the same (role driven not personality).
- Stock characters (type cast) that serve nothing other than to drive the plot.
- Shallow characters (characters exist for 1 purpose).

### Character driven

The layers in a character drive events. If character is complex but events ignore it, it's just flavors.

The layers should conflict (or some way to keep options open). If not, it's just flavors (no ambiguity).
Or, a very unique combination of labels. Conflicting is just a very simple way of making unique labels (via decision thresholds).

Assume consitent writing, the character have ambiguous role, but in hindsight makes the right / obivous choice.

Story completely changes with a different character (swap test again).

### Partial information

If you know more than character: dramatic irony.

If character knows >= you know: plot (maybe mystery).

## Climax

**By definition, the most emotional part.**

_A convergence point (time) of a lot of previous threads (subplots / characters), or diverge into many points._
To sum up, _the part that is tightly connected to other plot lines_. Densely packed with info.

Tension (that are built up) breaks in an explosive way, or a major turning point (info revealed).

A lot of times, is a conflict that can be internal (mindset change for main character, or major shift in opinions), or external (fights). High(est) stakes (between character / events you care about).

If I define a story as a graph, where events are nodes, edges are consequences.
Then climax is where the sum of edges is the highest, weighted by reader's perception / attention.

## Show don't tell

Make readers figure out themselves the characters' motivations etc, more realistic,
give lots of details so readers can run their own imagination and hence **more immersion**.

When all is laid out, it becomes boring and robotic.
(Too simplistic, predictable, non repetitive, "not that deep", pretentious)

Immersion, realistic writing: long, complex scenes that resonate with readers

Telling includes "meta" characters, where characters discuss events to let readers know.
This is overdone a lot, and unless what they are telling is so "different" and "creative"
(different from the norm of real life), it can and will be boring.

**Style over substance** (more techniques than material, opaque narration) is a form of tell don't show: story is obstructed by the words. Same as criticism to Liszt composition: You notice the techniques before the notes; too much techniques, not always beautiful.

### Mechanism

Tell = class of actions
Show = single action

Tell is more _efficient_ (saves compute) at telling an entire class of actions / emotions.

#### Compute

Tell -> show: infer
Show -> tell: induce / deduce (ambiguous)

Infer is cheaper than deduce.

But because showing requires simulation on reader, thus is more immersive,
IRL you need compute to figure out other peoples intentions,
that compute results in better memorization, and less questioning (because no more compute).

#### Category

Show means that there is a layer below
Tell is an entire class of actions ("show"s).

Therefore, telling is leaves, and showing is internal nodes (which eventually has to go to leaves).

Showing is more believable because they only need to know 1 thing happend,
where for telling to be convincing entire category needs to happen.

When presented with an abstract idea, more things can go wrong (it's a class, wider attack surface),
paired with being less taxing on the reader, reader has more compute to attack.

##### Compare with layering in character.

Note: This layering (depth) != layering (depth) in character.
Layering in character = **conflicts**.
Showing = telling with styles / tendencies.

## Examples

Most of these I consumed more than 1 times or having consumed the entire collection.

This list is in the ranking of greatness IMO.

### Jin Yong (**GOAT**)

- Good architecture (very **demanding** and **tight** (sequential + leaky) plots (weaved together), but distributed world building),
  _good pacing_, _good exploration_, good writing, _balanced narration_ (easy to digest), **realistic** characters, nonlinear (having twists) and engaging plots, lots of info everywhere, shows but not telling.

- **Full of very dense information**. **Very many connections.**
  Realistic scenes. Seamless transition of scenes.
  Keeps you guessing and on the edge of your seat.
  Overall just feels **real**.
  He likes to narrate (tell) a good amount of context to reduce cognitive load for readers, for things that cannot be shown (e.g. in the past).

- Good world building allows people to create lots of theories. **3D characters**, using indirect, varied angles and events to depict characters' personality (**show**), making them realistic.
  Characters don't act in a single obvious way, but much more complex based on their situation (multi dimensional / faceted).
  This allows potential branching of the story line, the hidden motivation, or hidden lines.
  Hidden lines and backstories have to be inferred (from characters' subtle actions) rather than told.
  Complicated enough that you can explain in the ways you prefer.

- Subtlety. Subtlety in character actions, responses to events, internal conflicts / motivations, and thought processes (monologue / free indirect discourse) show the characters' personality / reactions, and changes in emotional states.
  Lots of attention to details.
  Lots of foreshadowing and clues (still natural, only you'll connect the dots during second read after knowing characters' intentions).
  Lots of things happening simultaneously.
  Characters don't just do "what is needed for this chapter", but act like a human with real interest.
  Re-reading doesn't feel boring due to having lots of details (that look insignificant at first), and both sides feel **reasonable**.
  This means that plot density is high (anywhere can have a clue with lasting effects).

- Transient, detailed, unique reactions / voices
  Duration: minuate, transient, in the moment
  Types: Reactions, plans, actions, decisions, emotions, monologue, dialogue
  Text wise: Lasting a couple of sentences or paragraphs.
  These details make the characters lively and more human like, and you get to see the immediate reactions (revealing personalities).
  These allows small twists (= surprise reveal) and plot to be made and keep them engaged.
  Coupled with different characters having different tendencies (angles), this makes it very memorable.
  This is also **attention** based.
  This makes his "fillers" also dramatic and interesting, because they reveal personalities.
  E.g. Xu Zhu dining in the restaurant.
  E.g. Wei Xiaobao telling a story to Mao 18.
  Note: Sometimes same event + different angle => surprise => different (new) conclusion => reveal,
  and this causes the characters to react to it differently, showing their personality.
  On small transient things (short lasting) tho or else it's different idealogies (long lasting), which is not what we're discussing in this bullet.

- Spring & Autumn Brushwork: Hide subtlety in (many) details.
  1. Show you real events, but related clues (connected e.g. contrast, contradict) can be scattered over great distances (chapters apart).
  2. _Details_ can be 1 word short, or in **what is omitted** (not just what they did, but also what they did not do).
  3. _Deduct_ implicit / indirect info (as context) to reveal **hidden motivation / hidden emotions** after digging deep into a character's avaiable information and **how** they make decisions / what they say.
  4. Omit inferrable information / emphasize the parts and excuses he wants you to focus on (sampling bias) / behavior not the same as biased narration / dialogue (which makes you empathetic, but don't get fooled).
  5. Partial information (don't include global info in each character's function input).
  6. **You must think in a character's shoes**, think of the options they can take, why and how they get info. Importance to you != to character. Don't take dialogue at their face value (sarcasm or misjudgment due to partial info).
  7. Use _contrast_ on outcomes (compute "advantage" and disregard "baseline" to reveal delta in rewards), filter by similar events.
  8. Use _contradiction (irony)_ on outcomes (shows that their must be extra factors at play), filter by character. Treat the story as _no author error_ to reveal.
  9. Use _common sense_ (static contexts) to infer events' contexts (inputs) and whatifs (outputs).
  10. You need to create "threads" by filtering events by characters (to reveal state change) / pairs of characters (to reveal relations), to isolate and analyze.

  E.g. selfish acts of Ling Huchong portraited as flexibility / honor.
  E.g. the spark between Yang Guo and Guo Fu told as hate (but shown).

- Using contrasting (similar input, different output), contradiction (same input, different output), and common sense (hidden context) to showcase personality (here treated as a deterministic function), to reveal tendencies, hidden motivations etc.

- Lots of (insignificant at first) details.
  Those details through butterfly effect, can have big impacts.
  This is due to those details may not be important at first to the MC, but can be important to others (narrative from MC's viewpoint).
  These details fill and move each single plot lines forward (each nodes in the architecture) making it immersive.
  Lots of small plot lines yet interconnected.
  Critical, plot deciding information is scattered around and spread out throughout the text (the anchoring / plot twist is spread out, many links, making transition natural and smooth and robust).
  Those details can also make hidden plot lines as they allow more deduction to happen, if they are consistent (his are very consistent).
  He introduces you gently at the start, then progressively all the details match up.

- Characters make "natural" decisions (not stupid / oversimplified ones),
  driving plots (not the other way around).
  They are driven by their own unique motivations (not external plots).
  The plots are not really "unpredictable", but there are too many things and options to predict, s.t. it ends up being difficult to predict.
  Lots of fan theories. Realism also comes from being multifaceted (many options).
  The plot reveals the parts that reader and the characters naturally focuses on very smoothly, not always linearly, with interesting and "new" events.
  Their dialogue is layered (e.g. everything Chen Jinnan said in public (esp in the haunted house) / Zuo Lengchan's congrats),
  this layering causes high density, and reveal motivations under the hood, allowing for re-read.

- Actions have consequences amplified, making small decisions causing large impact through chain (butterfly) effect.
  With ablation study, it shows that the plot is tight and one removal of a scene can change everything after.
  Consequences can be quantified in terms of depth (how important the affected event is to the reader) and width (how many other events are affected through ripple effect).

- Characters have many many different personalities and flaws and motivations, and are unique (motivations / reactions / voices).
  Shows character growth and change well, and are built and managed well (no out of character moves or silly motives etc). Make you care about the characters.
  Reveals character motivations through showing how they think and behave, not telling. These kinds of non formulaic characters allow for complex stories.
  Good characterization, realistic (motivation / situation driven, not plot driven) yet memorable characters even for one off sidecast (distinguished with just a few strokes).
  Memorable, distinct, and **lively**, likable characters (protagonist, antagonist, and side all have unique charms).
  He is so good at dramatization that he makes plot out of thin air (following characters' everychanging thought processes and see it respond to each event is fun and **immersive** enough on its own, when there are no "bigger plots", e.g. when eating).

- Plots are natural, and caused by different characters' behaviors, habits, and ideologies. Multi-threaded (e.g. characters misjudge due to judging others from themselves) (e.g. characters' going through fights that aren't smart to take).
  Events can spin out of control, caused by butterfly effects, yet every step is natural and intuitive. **The stories just flow effortlessly**.
  Designs plots to showcase a character's tendencies and nature, yet the plots flows are driven by characters' motivations.
  Yet, good cathartic moments and keep the readers hooked.

- Often write from 1 main character's viewpoints (quite clean), making it realistic as you learn about the world over a character's partial world view 1 step at a time.
  This means information gap (partial information) is possible, which creates interesting situations, and make the world much more deep and realistic (keeps you guessing, creating suspense).

- Creative and exciting fights. Does not repeat himself in terms of abilities.

- Each monologue / dialogue is easy to distinguish.
  Because each word reflects how each character thinks and process events, and each think in an unique way, as each personality is distinct (reveal motives and personalities).
  Does not repeat himself in terms of character mind.
  E.g. a slow character monologues in a slow way, and a vulgar one is vulgar.

- Good at writing things as a whole:
  Depicts scenes that reflects characters' emotions and the nature and upbringing of a character, writing reactions shows characters' tendencies, habits, and temper.
  Everything is inter-connected. Picturesque, vivid, and atmospheric scene depiction.
  Very objective.
  Good at writing objects; His writing is scenic / stage like, it's easy to picture;
  direct readers attentions into his best aspects of writing, using approachable words to describes things like music, chess, art etc, to show a varied and diverse world while keeping them feeling real.

- Resonate with readers: Characters, plot lines, world building are realistic, making it easy to resonate.
  **Realism**, gets you _emotionally invested_, but each plot thread maintains their own integrity (non messy, easy to follow).
  **Immersion** (uses character view s.t. it doesn't feel linear).
  Use some events at the start to get you curious, and keep the story going with a thread.
  Using _meaningful_ events (danger / conflict that affects the MC) to get you hooked.
  Knows how you think, making it as if you are living out the fantasy.

- Good pacing / delivery.
  Uses **varied** techniques / angles / describe different things to avoid repeating (in words) himself to avoid tiring the readers (good distribution of demanding (main) and light (sub) sentences / paragraphs).
  Very good mix of main / sub parts, where main = detailed / urgent / tight pacing, and sub = abbreviate / relaxed / loose pacing.
  Know how to use words to direct readers' attentions. Gets you curious.
  Compress info s.t. fewest words have the largest impact.
  Filter out useless information (s.t. emphasis is not lost).
  Does trim down on unnecessary information making density high (this was not present in his earliest works), which makes the pacing quicker (not verbose). The dialogue / actions of characters all move the plot forward.

- Dense information (delivery):
  Transparent narration, his writing is invisible to readers. Readers can't notice the writing, which is focused on events. This is true except in specific flashback chapters (closer to info dump, too emotional).
  Achieved by dense, concrete information and no overdoing emotional embellishment / amplification / lamentation, and show, don't tell. Functional words for story, not showing off writing.
  Being too emotional (lamenting, non concrete) is naturally against dense information, because strong emotions are simpler (nuanced emotion is where 1 emotion does not dominate), and using many words on emphasizing it is not dense.
  Lamenting = too many thoughts out of too little concrete events, mostly from authors not from characters.

- Approachability:
  Balance of narration and commentary / explanation (when necessary).
  Explanation + deliberate omissions make the story good at all levels (light readers can read the explanation, heavy readers can find out the conflicts / inconsistencies / analyze motives that isn't the "surface" reason).
  On each level, the logic is consistent, motivations realistic, so it's easy to memorize.

- **Attention** based (pull info when needed).
  This paired with good one off / recurring characters make the stories very memorable.
  Sometimes a summarization / recap by character mouth or narrator to sum up events.
  Using **mirror neurons** to simply and make more engaging storytelling, by showing the mind of the characters (rather than wordy boring explanation of the motives etc, e.g. frown rather than annoyed because of A/B/C), not overdoing explanation yet make it easy for readers to grasp how they are thinking.
  Uses character thoughts to help you understand motive (but if you analyze more, characters usually has deeper / "meta" thoughts driving those thoughts, called their characters).
  Kind of like following the "stream of conciousness" (of readers, sometimes POV's), but largely chronological,
  follows what your mind follows (allowing a little jump in time but not too much),
  and this is very screenplay like.

- Having characters so lively and multi layered and charming,
  it's difficult (for some readers) to see some characters as bad.
  Those readers would argue that it's JY's writer error not intention,
  before they would admit the characters (who act bad in a consistent way) are not written to be perfect.
  Fans of said character would argue specific parts are wrong (no other authors' fans are this emotional).
  Caused by JY narrates from their viewpoints, justifying everything they did, and overlooking their faults,
  packaging / branding them as the good guys (and if you disagree, its a you problem, but with full context they are bad).
  E.g. Xiao Longnv, Ling Huchong (check zhihu)

### ASOIAF

_Most of the points are in comparison to Jin Yong_

Great fantasy world building and setting, obviously.

Multiple POV compared to the 1 main camera JY has.

Likes to front load you with information / back story. A character is tied to its bloodline, whereas in JY is usually not the case (sometimes bloodline discovery is part of the plot).

Has more logical and (high level) political incentives, less luck involved.

More description about economics and world building.

Less unique characters (especially side line characters).

Lower info density (more play by play less dramatized) than JY.

Less beilivable character interactions (feel like a teen's novel, with oversimplified dynamics, actions / dialogue, social nuance, and what people care about).

Less attention to detail to actions / relationships (like the minuate emotion / plan change).

Some chapter-apart reveals but not as much.

More details in scene setting (objects).

No hidden / background plotlines (all get revealed), less clues and details (in actions made), because the thoughts are revealed more liberally.

Worse pacing (especially in "down time").

Most (important) characters have unique voices.

Characters are less realistic / more shallow / 1D / less depth than JY but good enough (like Gu Long),
more predictable and having fewer (internal) conflicts, overall less complex.
Sometimes they are too "plot-device"-y (in terms of actions / dialogue to move plot forward, speech to disclose past events, their world spinning around POV, serving POV needs rather than their own stances, etc).

Case study on aspects:

- Character mind often jumps from extreme to extreme, no conflict state.
  E.g. when Jon thinks Tyrion is wise after 2 setences (rather he is more witty),
  Jon got convinced by Sam to happily be steward,
  Catelyn worrys and be strong for Robb in 2 stages: a normal parent would be strong on the surface but leaks worry.
  Dontos has no honor but real knights do (even I would have mixed feeling for being made a fool)?

- Or plot device-y (instrumental):
  E.g. Lysa should have hired the clans (bound by honor, must do it secretly), who got hired easily by Tyrion, but instead, she let Tyrion live because she is stupid.
  The clans should perhaps be poor farmers as well, not anti social crazy people.
  They also never went back to take Eyrie, despite what they said, maybe because they were only after money, making hiring even more lucrative.
  JY characters do this scheme all the time (Wu Sangui, Zuo Lengchan), staying smart, and the opposing characters stay alive due to their impressive ability (not some cheap soliciting).

- Global info.
  Sometimes character act for global info, not from their place from their experience.
  This is another form of plot device, but makes the dialogue not really believable
  E.g. Stannis narrating his jealousy (sharing info with someone who already knows).
  Yoren is bitter, and that he chats with Arya (not being used to his role after 33 yrs).

- Less deep characters / motivations / thinner plots:
  Characters should be goal driven, not plot driven.
  E.g. Ned never considered naming Joffery's father (would cause war),
  even in the throne room when his men all died (this info = last ditch effort, maybe turn tides).
  Deeper writing: he told, but others are either cowards or profit driven.
  Or he try to tell but thought of his daughters (cost).
  Motivations are not consistently written, or change too quickly.

- Less layered relationships / decisions.
  Usually either friend and foes, and therefore dialogues are binary, you can find the motivations behind the dialogues less nuanced.
  Lacks sharp / incicive dialogues, lots of pretense and threatening non important things like teenagers do.
  Politics feels like child pay and oversimplified with everyone announcing the intentions,
  and no tact in interactions, relying much on honor,
  and making decisions based on emotions / _surface level_ reasons and logic.

- Certain characters with no tact nor social skills get rewarded
  - Tyrion: Supposedly one of the smart ones, but is only witty with no vision / EQ.
    Seriously, is this guy supposed to be a good politician?
    His sarcasm is often times just that without deeper meaning or incision.
    - Quarrel with Tywin like a teenager
    - Striking Joffery in public and not controlling anger.
    - Insulting Ser Alliser. I thought he is a friend of the guy who sent him, Mormont?
    - Sacking GM Pycelle, which only alerted Cercei. Alternative choices:
      - Knowing this, feed GM wrong info down the road.
      - Absorb into double agent (like with Lancel).
      - Blackmail GM into cooperating (GM poisoned too many people).
    - Seizing Tommen and put in the same place. What does this even do? Showing off?
    - Threatening and insulting every one, political circle or not.
  - Daenarys: Pretty much everything she does is stupid and "she knows best" when her motivation is bleak.
  - Jon: The wall arc in general is the world spinning around Jon and it's annoying.

Less subtle, less refined in plot twist anchor (e.g. the blade, "the seed is strong"), not spread out or smooth (the anchoring is weaker and more abrupt as it relies on smaller number of transition, more fragile, less linked).

Likes to use edgy dialogue / sarcasm / philosophical debate to portrait a character as smart.
In that case it's very much like Gu Long. E.g. littlefinger, imp.

A couple of characters like to "mutter" their "rhetorical, philosophical question" (talk back / lament), which IMO is not serving any purpose.
Those info readers already know, so they only serve to amplify the emotions, overdoing such hurts immersion and pacing.
Worst offender:

- Imp likes to talk back, but not to others faces.
- Catelyn likes to ponder on the smallest thing in certain chapters. IMO this is GRRM running out of material to write, and herhaps should scrap those chapters and distribute to other chapters (like other mentions "Lady Stark did abc").

More info dump type (biography) plot device (especially back story, e.g. when littlefinger is first mentioned, Catelyn is telling Ser Rodrick who knows the back story already).
JY would not make this mistake as he usually shows events / interact with the new character and then when needed reveal info / drop the back story.

More reliable narration compared to JY (his _neutral_ narration is always right).

The plot does not follow a single thread like JY (who is more camera like).

The plot are thinner and less realistic than JY's (perhaps due to having to run many lines).

Less good at _dramatizing events_. More plot device.
e.g. instead of Catelyn trying to state what is right,
she should directly argue, then, finally, after all else failed, state what she thinks is right.

Non-POV is completely silent (JY will use monologue from time to time).

Tells more than JY (JY is more camera / stage play like):

- Traits (JY uses action / monologue to reveal)
- Intention ("He said deliberately" instead of "He paused in thoughts... and said...")
- POV mind / thoughts (JY uses monologue for POV, and monologue + mirror neurons for others).
- Back story.
- Relationship (part of backstory).
- Internal conflicts. His conflicts = told, not dramatized, not shown (characters don't sweat in moments of decisions only in memory).

### JOJO

- Very bizzare.

- Very creative. Sometimes quite random. Maybe too creative (mainly in fighting). Crazy in terms of long simulation (exploring deep into concepts), and wide options (many possibilities).

- Good characters through showing how they interact with their world.

- Strong exaggeration, very extreme, and honestly a little crazy. Crazy in terms of character intentions and actions and possibilities.

- Good atmosphere building, mood swings. Good cathartic moments. Appeals to emotion well.

- Histrionic characters by being self centered ("I told you so" / "You are nothing to me" kind), and being proud / arrogant.

- Theatrical characters / dialogue / reactions / plot / scenarios. Crazy memorable characters.

- Humorous at the right parts while keeping you stunned.

- Sometimes have the flaw of characters having information of God, but it helps making the pace fast (and s.t. we can see more of Araki's creativity by seeing more events / sequences of moves in fights).

- Stand / power system is excellent. While others level up, JOJO's requires unique circumstances allowing creative use of plain abilities, and countering by outsmarting.

### Sherlock Holmes

- Good character building.

- Very good at suspense / mystery.

- Stories may be a little predictable due to being a classic.

- Deep character behavior as well as deep character back story.

### Gu Long

- Tell don't show (talks a lot about internal mind and philosophy), characters can be quite unrealistic and 1D (compared to Jin Yong).
  But his plots are creative, non traditional, and edgy, which is interesting.

- Uses dialogues to tell readers the plots and state of mind. But his dialogue are quite edgy (very different / creative dialogue to be the edgiest possible).

- Architecture wise, his stories are more shallow and modular and linear (single threaded) than JY, not as complete.
  His stories are looser as well, smaller scope, and more modular between components, but still sequential.

- Good plot.

- Good character portrait (maybe not realistic), lots of memorable characters (albeit somewhat similar), good atmosphere.

- Characters tho, is somewhat deep (internal conflicts for some MC) but plot devicey (e.g. love flexing),
  and predictable (non unique), due to him writing the same characters over and over.

- Flexing = doing things ordinary people won't, only cool people will. Includes:
  - Status over substance (and over exaggerate this aspect).
  - Showing off their "philosophy".
  - Caring about friendship more than money or love.
  - Can't keep a secret (must show off their superior intelligence by announcing the smart plans).

- Also have global info and spin their world around the POV (plot devicey) most of the time (having POV / reader's info, not partial info).
  E.g. Hua Wuque asking J to let him kill F: "Please think twice about it."
  Context: He needs to kill F, but F is disguised as J's nephew, J hates F, but was tricked to vow to protect him (or lose face).
  Therefore, for readers, this makes sense, because J and F are foes not friends, asking this is fine.
  But from Hua Wuque's POV, he doesn't know that. He just asks to kill someone's family, acting as if other is making a rash decision saying no.

- Surface level logic and motivations.

- Histrionic characters (different from JOJO) by being "deep", "unfathomable" (likes to show off their philosophy).

- Somewhat similar to Qiong Yao in style, in atmosphere building.

- Kind of like light novels in that regard?

### Qiong Yao

- Simple plot line, usually single threaded. Stakes are relatively low.

- Tells a lot more than show, during emotional narration and embellishment, by emphasizing and giving you the conclusion.

- Lower density, because:
  - Tells more (showing has more info because of layering)
  - Emphasizes small moments and dedicate her words to _detail_ "small things / moments" (where JY would use < 5 character sentence).
    Expands on small dilemmas / moment by moment transient reactions, so fewer events.

- Using narration heavily to do conclusion / replay events / embellishment. Hence, low density in events.

- Great at building atmosphere and lamenting.

- Decent details and realistic character actions, e.g. subtext.

- Great at attention / info delivery / build up.

- JY has better inference and better pacing.

### Yusuke Kishi

- Usually a mystery story, good at building the world / world settings.

- Amazing atmosphere building.

- Somewhat multithreaded, but have a main "stem".

- Less memorable (unremarkable) characters and plots (even if realistic).
  Usually deliver on settings. Characters are somewhat flat / 1D.

### Movies / short stories / web, light, kids, teen novels

These are less great, as they target ease of consumption rather than depth.

Consuming them over a 2nd time rarely finds anything new, but may still are enjoyable.

- Usually fast paced / humorous to some extent.

- No unique characters: Characters all respond the same way and there is little difference in terms of personality.

- Always global info for the characters.

- Always surface level motivation because there is no 2nd layer.

- Very modular stories (small pieces of individual stories) designed to quickly grab attention, very little overhead due to limited scope of each chapter or book, and quite modular (no lasting effects).

- Furthermore, characters' motivations are, for the most part, simplified and "childlike", which is to say, no long term planning.

- Very straightforward and there is no ambiguity to the character's action (1D + plot-devicey).
  Suitable for skimping not deep analysis. Light cognitive load.

- Often times like to be funny by throwing logic out of the window.

- Predictable due to formulaic (the greater ones less so).

- Single threaded.

These are not to say they are bad, but they are a form of story where you won't find nuance.

#### Story Telling BK

Compared to similar channels like Xdiaocha (who is more log like):

- Less chronological, more attention based (don't frontload information).

- Follow people's POV (partial information),
  and therefore more dramatic (present the decision process of people).
  And more arbitrary info / details (that are important to POV), so more realistic / immersive.

- More subjective (to people in the story) and adds adjective liberally.
  Thus: Engaging. Humorous. Lively.
  Puts himself in POV's shoes.

- Present the info in twists (e.g. instead of "A and B", he does "not just A, but also B").
  This keeps you engaged yet reduces mental load (because "A" usually is the obivous answer, and "B" keeps you guessing).

- Uses a "thread" to keep the story going, every part is connected.

#### Child's play / Chucky movies

- Always a new way to kill.

- Fun personality.

#### Percy Jackson

- Fast paced, humorous (mostly Percy is witty but also some events).

- I read it like 5 times, very relaxing.

- Multiple small, modular adventures combined usually.

- Characters are bland outside of Percy (what's Annabeth's personality again?).

#### RL Stine

Goosebumps > Fear Street (explained below).

- Fast paced, humorous occasionally.

- Multiple small, modular mysteries combined usually.

- Vivid depiction of common children situations.
  e.g. sibling rivalry, school pressure, parents / children dynamics etc.

- Relies on characters not making the most effective decision (e.g. telling adults).
  Likewise for motivations / intentions (e.g. risking lives for a party / grades).
  Works for paranormal / elementry school children (Goosebumps), but not serial killers (Fear Street).

- Often a mystery type. Characters uncover information by dialogue.
  Likes to use misunderstanding / refusal to to engage / other people are "busy" to keep the plot going.
  Also characters likes to skip the most obvious option / decision.
  Without these the plot probably ends in 10 pages.
  This highlights a big issue: the plot is "fabricated" not natural / inevitable (or children).

- Plot driven actions (characters aren't always consistent). Shallow / 1D characters + tell don't show.

- Plots are linear.

- But, easy to consume and follow as the POV's decision process is laid out.
  Despite the plot holes, most of those still make sense, making it easy to echo.
  Even if those thoughts are "told" not "shown" pretty much all of the times.

#### Konosuba

- Modular / episodic adventures, fast paced, essentially a sitcom.
  Each chapter is self contained, and consists of "scenes".
  Within a scene the time is continuous, between scenes not. A scene is almost self contained.
  These all seem to be style of TV sitcoms (chapter = episode).

- Sitcom:
  - You watch for the character dynamics.
  - Characters are "old friends", they are brutal to each other but all are harmless jokes, and they have each others' backs in critical moments.
  - Creative setting, memorable characters, by virtue of being crazy / broken, defying social norms.
  - Not always the most reasonable (humor leans on absurdity).
  - Low stakes, reversible plot (even deaths).
  - Running gags.

- Flat (1D) characters: people aren't selfish enough. Also formulaic personalities (type cast, common types of crazy amongst light novels).
  But surprisingly character driven (mostly slice of life by isekai standards, you read for character dynamics).
  A "fairy tale" like setting where it's low stakes.
  (Compared to JY, which is child friendly but subtext allows more analysis and more layers).

- Interesting and different isekai. Even if it lacks depth and consistency.

- Tell most of the times.
  But sometimes shows in famous scenes (mostly subtext from one of the characters).

#### Others

These are ranked IMO below, because they target an older audience but can be hard to read a second time, due to being gimicky.

Of course, anything on this list is still good.

- Attack on titan: Characters can be linear, but they don't take up pages they don't chew (a lot of characters with relatively few episodes), so overall good diversity.

- Memento: watchers spend a big amount of brain power to piece together information and to predict events (mainly which character is good / bad).

- 3 body problem:
  - The (passive) POV drives plot like it's quests (as if in a game script).
  - Flat characters, idea driven (no internal consistency of event + internal state change / character).
  - Thin motivations (no real dilemma / stakes involved), thin dialogue (no layering), no texture.
  - Tell don't show.
  - Big chunks of **exposition** rather than **dramatization** which is (mostly) static context / back story, and didn't even involve characters.
  - Missing smaller scale intricacy. E.g. nothing pays off except the big idea.
  - Best enjoyed as a Wikipedia summary.

- Valentine book:
  - Plot driven, characters are 1D and bland, realistic but not memorable.
    1st antagonist should love MC (like movie), which makes him deeper and conflicted.
    Passive MC with no personality.
  - Decent plot but the ending ruins it. Movie's ending is a much better pay off.
    The 2nd antagonist goes out of his way to make the deception happen + coincidence (plot device).
  - Low information density, fillers: the dialogue is detailed and realistic,
    but is inconsequential and doesn't reveal info (e.g. personality), it's more slice of life feel (and then writing).
    Same issue with plots; how many subplots end with the verdict: he could be anyone?
    Things happen -> discuss / reaction (not character driven, and most don't change the plot, so it's filler).
  - Likes to frontload backstory by monologue.
    Working it into dialogue would be better (JY does this best ofc).

### Literary fictions

I don't really like them, because they emphasize techniques over the stories / plots.
Lots of them aren't plot driven, and have low plot density.

https://www.reddit.com/r/RSbookclub/comments/1m2yibm/genuinely_why_is_most_newer_literary_fiction/

https://www.reddit.com/r/writing/comments/pkxhxd/really_though_what_is_literary_fiction_and_why_is/

> It's considered more serious because the kinds of people who give out literary awards and write reviews for prestigious publications prefer that kind of thing and they get to say what is and isn't serious fiction.
>
> The distinction is made up. Literary fiction/genre fiction isn't a dichotomy. "Literary fiction" just means fiction with a strong focus on more advanced literary techniques and not just using prose as a vehicle for plot and character. The kind of thing you analyse in an english class.
>
> But lots of that is genre fiction. Frankenstein is treated as literary fiction but it's clearly also genre fiction, both horror and sci fi. Same with Dracula. Same with lots of modern works where literary authors like Marlon James and Kazuo Ishiguro have tried their hands at fantasy.
>
> It's funny to see the reactions when critics used to reading only non-genre works suddenly have to read fantasy or sci fi and make fools of themselves. I saw a few critics compare Black Leopard Red Wolf--a book with gratuitous sex and violence, set in ancient Africa, and with absolutely no elves, dwarves, orcs or dragons--to The Hobbit, because they just saw fantasy and think "The Hobbit" because that's all they know.
>
> In short, the kind of people who see all fantasy or sci fi or horror as "commercial fiction" don't actually know anything about it so they aren't in any place to comment on its artistic merits.
>
> Somebody says fantasy isn't literatacy, it'll just sit there being literature, and they'll be wrong. They're not worth worrying much about.
>
> Fantasy is one of the oldest types of story there is. Beowulf is fantasy, all the old greek stories like the Iliad and the Odyssey are fantasy, the oldest works of fiction we know of are fantasy. The idea that fantasy and other genres can only be "commercial fiction" not worthy of serious analysis is nonsense
>
> Or, as Terry Pratchett put it:
>
> “Stories of imagination tend to upset those without one.”
>
> A similar nonsense dichotomy exists in music with the awfully named "art music"

BTW, JRR Tolkien never got a Nobel prize either, despite revolutionize the fantasy genre.

### Deux ex machina

This is a property of the reader, unless readers can prove that no reasonable explanation exists.

There are 3 possibilities:

1. Readers don't understand.
2. The explanation is not apparant.
3. The explanation does not exist.

2 is the case where there may be different interpretations, and should keep open mind and accept challenges.

---

###### Translations

Jin Yong = 金庸 / JY
Qiong Yao = 瓊瑤
Yusuke Kishi ＝ 貴志祐介
Gu Long = 古龍

Zuo Lengchan = 左冷禪
Chen Jinnan = 陳近南
Wu Sangui = 吳三桂
Xiao Longnv = 小龍女
Yang Guo = 楊過
Guo Fu = 郭芙
Ling Huchong = 令狐沖
Xu Zhu = 虛竹
Wei Xiaobao = 韋小寶
Mao 18 = 茅十八

Hua Wuque = 花無缺
StoryTellingBK = 老k奇譚
Xdiaocha = X調查
