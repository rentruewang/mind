# LLM

### Fair evaluation

!!! note

    I have been a hater(?) for the longest time, so here's a fair evaluation after extensive use after a month.

A fair evaluation of LLM below:

LLM's main market seems to be coding, so the evaluation is coding focused.

!!! note

    The analysis below is for **production** code.
    For one off / demo it's amazing.
    For document reading etc it's also great (see **information system**).

Pros:

- It makes coding less painful (remove frustration) because it doesn't make stupid mistake (e.g. off by 1)
- It frees up time for you to do something else in the process.
  Even though I'm faster at the LLM workflow of gen / test / review loop,
  the LLM tasks can be done while I relax (because it runs in cloud),
  which improves long term motivation, honestly my personal bottleneck (cowork).
- Cowork is the killer application for me, as it couples testing and generation.
  Chatgpt free + harness is actually enough with the way I use it.
- It works best when you can supervise every step, and every step is easy.
  If you keep every chunk it generates simple, it can be good.
  But if you prompt it and ask it to generate a lot of code at once it'll be bad.
  Because of the **information system** property (search this document for mentions of this term).
- I use it in a tight way: tight loop where I control every step, tasks are tightly scoped.
  This is cheaper / faster / better (due to reasons below).
- It makes my work less stressful: as perfectionist, now I don't obsess over every detail.
  Cowork (cloud vm) is also 85% of the reason I use it: It runs while I relax, laptop off.

Cons:

- Does not work without supervision: The code it generates are terrible (locally good, globally bad).
  Vibe coding is still not viable at a high level,
  will hit a soft wall due to exponential search space (see below).
- It doesn't actually speed up in code implementation compared to myself,
  though it is less painful and I can do something else in the process.
- Still doesn't work well on green field projects that are novel.
- Frontier models are mostly pointless for my use:
  small models suffice for the small tasks it's good at,
  and regardless of how big the models are, big chunks of vibe coded code will be bad,
  due to the way agents generate (see gen / test section),
  and the way agents are trained (average at best).
  E.g. a 30 line implementation will be the same for any size, even chatgpt free.
- It cannot generate clean code.
  Some say: cleanness doesn't matter in vibe coded project.
  I have yet to see a vibe coded project that is not ridden with hidden bugs / not have constant regressions.
- Does not do novel / high level architecture / problem breakdown well (e.g. `inversql` example below).
  But those parts you can do by hand, and even the most novel code base has boilerplates.

#### Verdict

What I said below is still true: that the novel part is the money maker,
but saving on boilerplate is better for mental and saves times on really low level stuff e.g. refactor.
This WILL NOT improve with the current gen / test + satisficing architecture and training objective.
So, my use case is exactly: using it for generating low level stuff where I do high level.

#### Cowork

Cowork is 85% or more of why I buy Claude, because:

1. It runs in the cloud. I can be hands off and close laptop when it runs,
   and tune on phone if I'm not ready to get back to work. **I can relax.**
2. Unlike e.g. Claude Code, it doesn't use your CPU (for tests etc) and hence power.
3. You can often scope better, providing often the only necessary info.

Relaxing boost my long term productivity.

If I write by hand, it'll run faster, I can develop faster,
but puts massive mental tax, which translates to long term slowness.

Added benefit is security. It doesn't touch your local system.

#### Vibe

I still think vibe coding has very little value, will become tech debt soon,
because vibe coding is opposite of what I do:

Vibe coding = loose control, runs locally, slow iteration, low quality.
Token inefficient because of massive search space.
Not novel because most of it is from LLM (which doesn't generate novel things).
=> someone else's bad code, bad context, hard to understand.
=> Incurs tech debt fast, slower and slower generation.

Mine = tight control, runs in the cloud, fast iteration, high quality.
Token efficient because of small search space.
Can be novel because I do the architecture.
=> own code, I have good context, I memorized the design, easy to understand for me.
=> Minimal tech debt, no slowdown.

I do it in a "fill in the blank" way, so search space small, it's faster / better / cheaper.

It's also more resistant to the "sabotages" by LLM providers (in light of recent news).

#### Gen / test

LLM generates code in a generate and test (another way of saying brute force approach) way, guided by learned guesses rather than pure brute force.

Since errors compound at each step,
the attempts needed grow exponentially with the size of the chunk,
this is inefficient by design.

Due to gen / test where it generates -> fix according to errors in tests:
It writes implementation defined tests, the only way around is to have tight control.

- Source: You control the code to be very generic / abstract s.t. implementation specific behavior is non existent.
- Test: You control tests (oracle) to focus on specs and generate the corresponding code.

I do the middle ground: control both and keep the tests simple.

#### Satisficing

This means good enough.

Since clean code / high level design are optimization problems:

- Clean: least code for maximum flexibility.
- High level: least code to capture most meaning.

LLM cannot do it due to satisficing and the prohibitive cost of gen / test.
Bigger chunk: search space grows, model capacity doesn't (with current gen / test process).

And compounding also contributes to inefficiency for large chunks.

This requires **planning**, which humans do over **abstractions**, judging designs against future change.
LLM planning is _shallow and local_, and the gen / test loop optimizes for passing tests,
so it does not ensure amazing optimization, just good enough.

### Note

LLM is really good at enhancing existing workflows, making them more user friendly.

My criticisms below are more against people thinking that it can "move fast and break things" while in reality it is more like "break nothing, make it better", which tbh makes it hard for startup to build businesses around, as "it" is way too diverse.

It's based on inefficiencies of text (the next token prediction having a pattern is proof that it can be further compressed).
Now for more efficient forms of tokens, e.g. math equations, it may not learn as well, because pretty much all symbols can be combined together and form meaningful "sentences".

### Current use

1. LLM is used as a blackbox.
2. LLM is chaotic, hard to compute `dy / dx` where `y` is the output and `x` is the input (not repeatable even for similar inputs).
3. Declarative approach on llm (give answers and find prompts).
4. Very good at natural language and personalization.
5. Generally good as a catch all service / info summarization for normies.
6. Pretraining is popular because right now training is hard.

### What it does great

- Solves the "framgentation" of AI (you have a unified interface to solutions to text / image etc).

- Natural langauge is very flexible (its interface), _but neither reliable nor precise_.

- One off script.

- Exploration. Does not need to be precise (fail ok). Good at aggregating information.

- Demo. Which is:

  1. Simpler
  2. Only needs the happy path working.

- Tests. Often repetitive.

- Configs / cmd line commands. Often simple but annoying.

- It's decent at writing (production) code when:
  1. You read every line of output.
  2. You give maximum requirements, best step by step, and ask for minimal changes.
  3. Finding sloppy and obvious bugs.
  4. Stop it at any part that is not up to spec, those imperfections spiral out of control quickly and will become unreadable.
  5. What you do is similar to what already exists, in your codebase or is common. E.g. a specific design pattern, a refactor.

### Emerging behavior

On a high level (not techinical which is just next token),
agents seem to be able to reason because:

1. Language encodes human knowledge and reasoning / inference.
2. LLM "gets" the most common reasoning and try them one by one, by common occurence.
3. Agent's loop is like a decision step to evaluate whether or not to "backtrack".
4. The "backtracking" mimicks planning in a limited fashion (but shallow, see **planning**).

This has a lot of inefficiencies, especially the growing contexts.

### Why I don't like

1. Use in B2C?

Not really useful or entertaining on its on. Search is good, summarization is good, but those predates LLM.

Students might want to pay, but they are the ones with the least money.

In B2C, users don't care about specifics, so LLM is quite good in use cases like drawing, plotting, writing emails, but these activities don't make money.

Right now the cost of running vs paying is 10x (for $200 plan, compute spends $2000+). Most people aren't willing to pay that.

1. Use in B2B?

Not reproducible enough, which is not compatible with businesses, by definition, reproducible processes. Good at experimenting / prototypes does not mean good at engineering / production.

Unreliable.

3. No technical moat (see **competition** section)

Prompt tuning has a low skill ceiling. Everything you can do I can do too, and vice versa. So you cannot capture value as once value is found, it's spread out.

1 man unicorn is not possible, precisly because if everyone can do it, it lacks scarcity, and is thus worthless.

Low skill level, cannot build too much that the model itself cannot.

4. No path forward

A most common thing to hear is "In 5 years llm would....", but no one actually has a path as to how that would be achieved.

5. For coding / intelligent work??

Llm = maximum likelihood estimation, no creativity / innovation can happen because of how it's trained. Good for writing a demo online that the LLM has seen thousands of times on GitHub on, but no in business. Business needs innovation. LLM use in production? No, use library instead (not new). Good for ad hoc e.g. plotting tho, or for students lazy to write HW, but those don't generate value. Even if llm good for prototype, no money in that.

Not good at maintaining and editing. Good for one time use. Either way, requires heavy human in the loop.
At this time, common patterns in code are all in libraries, which you can trust.

LLM also are bad at generating something new, not just because of lack of optimization, but also it hasn't trained (by definition) on unseen ideas.

Since software is a winner take all industry (especially open source), rebuilding the wheel doesn't really make sense, or create value.

Defining feature of coding is about thinking like a computer, thinking only the necessary things (simplify) and make the process effective, vibe coder who can do that will be able to code as well.

6. Unreliable (fundamental problem of LLM)

**Being unreliable is its fundamental problem**. This means you cannot trust its result, even if it has 90% accuracy, you do not know which part goes wrong, which means it requires human in the loop.

Human in the loop means **no automation**. It also means LLM doesn't save time on valuable thing, but boilerplate and mundane things. Which is important, but at this stage most of them are solved.

Usage of LLM are basically patches to its fundamental problem (unreliable), and is exponentially more expensive.

7. Benchmarks

How, then, are they so good at benchmarks? They cheated. Training testing set leak. As it's at best going to be an average PR 50 human, it simply doesn't solve problems that are PhD level like so many LLM provider claims.

Therefore, it feels bad when you're good, but good when you're bad (e.g. PM's main job is not coding, so it's good for them).

8. Saving cost

Save time in (inefficient) process, not creating value.

9. No creativity

_I believe creativity comes from planning and optimization_. LLM is maximum likelihood estimation so it doesn't create, but follows a well worn path (may follow it well).

Their planning steps are also not tied to a real signal, and this shouldn't work too well.

Same reason that vibe coded projects are nothing of value, because the same project has been done thousands of times.

10. Understanding and usage

If you understand, you can use it (part of plan) to achieve your goals. LLM has shallow understanding, not deep, and cannot use it at will / flexible according to a goal.

Therefore, in coding, it doesn't really use patterns well, but rather it repeats patterns (like fizz buzz enterprise), without considering whether or not it is the right call.
Even if it generates lots of comments, it's not simple enough because it likes to repeat itself and doesn't really make use of abstractions (why would it? it has such good memory!)

11. Bad at collaboration and specification

Natural langauge is not accurate. Everyone uses their own dialect, each differing a little. Therefore, it doesn't scale across individuals, teams even less (like when a novel is continued by another author, it doesn't feel the same).

It also doesn't really do what you want it to do. Think of it this way: since LLM is a function / **information system**, the complexity of what it does is at best how complicated your command is (it is at best a 1 to 1 function); to do something exactly how you want, you would need to have so many instructions (maybe even more than code), or else LLM is going to follow whatever is in the training data (maybe some terrible random OSS code). Only as accurate as you describe it to be.

12. Scaling issue

From what I see, pure vibe coded projects usually range in 400k - 600k LOC, regardless of domain and complexity.

This seems to suggest that beyond which it has a scalability issue.

Also, under that size it seems to want to push to that size.

Note: this is similar to **rule based AI**.

13. Wide problem surface, not deep

Since LLM is pitched like AGI, it suffers the same problems as AGI in monetization: it doesn't solve 1 problem 10 times as well, but rather improve **every** problem by a tiny margin. It is difficult to monetize this kind of stuff, as the **value** created is not strong enough (humans are satisficing so may not notice).

14. Coding speed

Coding speed is never the bottleneck. If so, programmars would have all had to type at least 100 WPM.

Reality is, before this "vibe coding norm", coders write < 1000 lines per day.

15. Regression

LLM likes to write tests that "mold" to the implementation, and not the specs.

This is perhaps due to the code generation process of agents.

Hence, vibe coded projects tend to have regressions often, because both reviewer power and tests do not catch up to LLM's coding speed.

E.g. I paid for readest, which is vibe coded. Dev is super nice and responds within 3 hrs on discord. Still, regressions are often.

16. Anecdotes

> Unfortunately the reality of LLM-based contributions has been mostly negative for us, from an increase in background noise due to worthless drive-by PRs full of hallucinations (that wouldn’t even compile, let alone pass CI), to insane 10 thousand line long first time PRs. In-between we also received plenty of PRs that looked fine on the surface, some of which explicitly claimed to not have made use of LLMs, but where follow-up discussions immediately made it clear that the author was sneakily consulting an LLM and regurgitating its mistake-filled replies to us.

### Vibe coding

It actually can only handle simple things.
Beyond that you are bruteforcing a solution by trial and error.

It comes up solutions by constant patching which is why the result is a mess.

#### Good at

Vibe coding is only great at solving problems that have been solved thousands of times before on github.

For a new problem that is never before solved (search online for same solution and not found),
it is terrible at grasping what exactly is being solved.

For frontend / testing I think it's great.

Note: this augments the idea that it is bad at creativity.

#### Example

It works only if you know what you are doing,
or when the task is super simple but have a lot of chores.

This is an **information system** after all.

e.g. rewriting ebook metadata, lots of chores, but conceptually simple.

e.g. writing tests. You already have all the info.

e.g. writing an implementation when we already have the specs of interface.
More dubious but most of the time works.

e.g. during `inversql` (May 2026) developement we used agent (vibe coded, in one go) to help write frontend,
but it keeps getting confused about what our backend does and can't generate frontend accordingly.
And then I reverted to free chatgpt, and give precise requirement for function,
asking it to follow my exact steps (search this library, use this function etc),
and was able to generate a streamlit app, though ugly, in 90 lines.

#### Productivity paradox

Why people claim that LLM gives them 10x productivity,
but as of writing, the output of the industry doens't seem too different?

Developers may generate code 10x as fast, while also take 9x the detours, which does not translate to 10x productivity.

Note: LOC, as well as PR count, are implementation details.
More does not mean development is faster.

Perception gap can exist: a research show that a group of developers claimed 20% speedup while in reality they slowed down 20%.
Research show that devs close 2x as much PR, but perhaps compensated by more bugs.

Research show that AI productivity gain is 0%-20% realistically.

In my experience, it's roughly 15%, mostly in searching and exploring initial solutions.

For rewrites, you can sometimes one shot.
But for new code, unless you walk it step by step, it usually generates slop (working but unmaintainable).

For frontend, perhaps it's amazing (personally I don't care about frontend so it can be slop).

#### Frontend

Frontend = optimize for reading / viewing.

Backend = everything else.

Hence, in backend, elegance / simplicity = fast = best.

In frontend, simplicity does not translate to prettier.

Frontend, by nature, can be buggier than backend (display error is fine, crashing DB etc is not).

So even the best frontend code is ugly => best for LLM.

#### Activity

Why vibe coded software has so much activity?

1. It has no direction.
   I, a person, may generate more activity, but those are squashed into higher level PR.
2. It is not made to be maintainable.
   The software needs a lot of constant tweaks because the codes are not flexible or generic.
   It is usually done by more if else than actual abstract design.

## Unicorn where?

Simple exercise, where are the unicorns? SV unicorns become a unicorn on average in 3 years.
As of moment of writing, no unicorn created with prompts exists (companies that rely on being LLM platform are not themselves reliant on prompt tuning, and companies just using LLM as autocompletion API I wouldn't count as well, specifically copilot as codex predates GPT 3.5).

1. Perhaps because if everyone can do it, no one can do it? (Money is measure of scarcity).

2. Or maybe because, it doesn't do anything new, but rather copy existing libraries well (which doesn't make money, as you pay for novel solutions).

## Potential avenue

Since human in the loop is necessary, maybe tooling like CAD can be good? Other than that I can't think of anything else. Even CAD is stretching it.

## Why other ML algorithms like table missing values filling is more valuable.

LLM predicts texts.

Texts are used for communication, do not on its own guide your other money generation system (e.g. stock trading, logistics etc).
Predicting numbers is more valuable at that.
Texts are more for human reading. Therefore, fundamentally, LLM isn't really positioned to be valuable in business context. But can wow people (what gpt did in 2022).

Maybe you can convert text to numbers to make it valuable. However, for regression tasks, there are simpler and cheaper models. For complicated tasks, texts are a bad form to convert to numbers, as:

1. Rough value surface: the text meaning can change too much with little change in tokens.

2. Ambiguity: Text cannot be interpreted reliably.

3. Reproducibilty: LLM itself cannot be easily predicted. E.g. on documents, you need to run to see if it works on a specific type of docs (like a sorting algorithm that needs to be run and verified with human eyes to see if it works, would be less useful).

## Not AGI!

In 1960s, when people started doing AI, they do planning / games / tree search / symbolic computation, which resulted in today's computers. They are goal oriented.

Today, deep learning (including LLM) captures more of an animal intelligence. Impressive yes, but there is a gap between reasoning and animal intelligence.

Precisly this is the reason reasoning models won't work, it's like asking a dog to learn calculus by memorizing!

Familiar = can use to plan.

LLM cannot plan, therefore they cannot understand.

It stores data yes, but it doesn't perform planning, so it doesn't compute like a human.

## Black box

A system with objective function is controllable (control the goal, goal oriented).
It itself does not need to be a white box for it to work flawless, as the goal converges / collapses the behavior of the system.

Creativity = surprise + good. Surprise that is bad is not creative (e.g. randomness), good that is not surprising can't be called creative either.

Creativity is a byproduct of optimization (randomization is the most surprising, but we don't call it creative. It needs to be good to be creative, which is an optimization problem).

Usually, smaller models do not need tuning for the most part, and are very stable. Big models would.

These are the reasons LLMs are very difficult to control, and a better alternative might be simple to achieve.

## Competition

LLM is the hottest topic in tech right now.

### Providers

LLM suffers from the fact that its frontend is not tied to its backend:
this means I can switch models very easily.

The providers therefore has very fierce competition.

#### Claude

The best UI out of all of them (LLM is good at writing this).

Has good integration / best QOL with its tools
E.g. cowork updates project contexts easily.
E.g. files display directly in browser no download needed you can copy.

#### Deepseek / Qwen

!!! note

    I think these are the future of LLM: cheap & open source.

- They are a fraction of prices compared to Claude / OpenAI.
- They are only a couple months behind.

As of writing (2026/12/05): there are news that Qwen 4 (Qwen4-35B-A3B) matches Opus 4.8 (released in 2026/05) and can run on consumer GPU.
That's a 6 month gap, and notice that it's a small model.

### Use cases

Like what I say above in _moat_ section, there's a low skill ceiling to prompt tuning.

This means: all the values you created with this can be integrated by the providers / copied easily.

True that some of those companies use LLM to do something not before seen.

_But_ I can do it too without too big of an issue,
all while the core product from the providers catch up and make those startups obsolete.
e.g. Claude code gets better (lots of startup in this space) and there are few incentives to try a 3rd party one building on this.

The good tools can be quickly integrated into agents (moat again!) because of its flexiblity.
=> Only the few providers are the ones that are needed.
