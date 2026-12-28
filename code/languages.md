## What languages are you interested in working on?

I'm only interested in Python, and Modern C++/C/CUDA. [Any performant system comes down to algorithms and engineering](https://stackoverflow.com/a/4911818), and programming languages is just a small part of engineering (e.g. less than architecture design).
These are more than enough to cover my use cases (I do not build too much frontend).

##### Focus

**I will focus on smallest set of languages that cover the most ideas.**
With Python and C++ and OCaml, that covers pretty much everything in the backend side, and some frontend (Qt, CLI) stuff.

Personally, I treat all other languages as domain specific and use them from time to time, but those aren't my focus. **Languages are the same anyways, so they can be picked up easily**.

## What do I write?

I write Python / C++ / OCaMind

Python is my favorite, C++ is my first language, OCaml is current favorite.

Python / C++ have big communities, OCaml is niche.

Python is infested with vibe coders (vibe coders write Python / JS / Rust / Shell), C++ / OCaml is free from them.

So if I want to make GitHub stars, nowadays C++ is my first pick (previously Python).

#### 🐍 Python:

Simple and beautiful, it's **my favorite language**. Besides, it's an awesome glue language that exposes lots of C / C++ libraries, especially in machine learning. Really no alternative. My favorite scripting language.

Usage:
- Prototyping
- Machine learning / numeric / scientific
- Scripting
- Glue language for C++ libraries
- Not-so-performant solution for quick and easy tools / services

#### 🛠️ Modern C++ (Old C++, C, Cuda):

Complicated but useful, **my first language**. Super fast (basically the 1x on benchmarks). Preferred when **performance** is needed. Modern C++ is also much more secure and pleasant, (contracts exist to reduce templates errors,). Modern C++ also makes

Since modern C++ is really expressive, I can write it at a higher level than Java / Go,
while being faster, more flexible, having more compatibility (with C -> with everything),
more diverse community (for stars) (Java / Go are more internet / enterprise),
same mental load (when I write Java / Go I optimize for perf as well),
so I notice myself never trying to reach for those languages.

Usage:
- High performance computing
- Desktop UI
- Games
- Improve Python performance
- Computing bound CLI tools
- Performant libraries
- Any sort of low level stuff (device level / asm)

!!! note

    Python and C++ are ubiquitous and don't have a lot of [deficiencies](https://softwareengineering.stackexchange.com/questions/329728/are-design-patterns-frowned-upon).
    They also don't have very few overlapping use cases.

#### 🐫 OCaml

Functional but practical, **my current favorite**. Good trade off of fast and high level. Fast FFI. Great type system.

Usage:
- For fun.
- Trading systems.
- For agents to write (fast compile, purity is encouraged even if not enforced), yet runs fast with optimization.
- Performant applications (limited compatibility with world)

!!! info

    OxCaml adopts a rust-like system for borrow checking, which solves data races.
    Interestingly, the checker rules are way less strict compared to rust,
    because OCaml has a GC, so its data race engine only handles multi threaded code.

    E.g. rust's mut ref means all your ref are invalidated (because you may invalidate the local ref),
    since variables clean up after themselves, this is needed.
    Not an issue in OCaml, becasue NO single threaded change has data race, and there is GCg.

## Since when do languages of a project matter?

**It doesn't**. [Any performant system comes down to algorithms and engineering](https://stackoverflow.com/a/4911818), and programming languages is just a small part of engineering (e.g. less than architecture design).
Users care about the end product, rather than how things are written.

Still, some languages are better at certain things than others.
For me, I would like the minimum possible to be able to do everything I want to do. This is why I use these.

## Languages I have written in the past, and why I stopped loving them

##### Java

Java is my intro to data structures and algorithms, and is a very simple clean language (language itself, not the culture). But, I hate its tooling. Very difficult to get around and very clunky.

I'll also reach for C++ if I were to write Java.

##### Rust

!!! note

    It won't replace C++ but it did become popular (I was wrong)... through agents.
    It's one of the "blessed" vibe coding language (alongside shell / python / JS).
    And there are 100x (?) more vibe coders than coders.

I like the language. But the community isn't too likable (lots of cocky but ignorant people).
Furthermore, since it will never replace C++ because it has no killer application, while being mostly overlapping in the same domain and style (both are kitchen sink languages), and as there exists very few pure rust libraries, incompatibility with C++ means it could not leverage the existing sea of libraries.

> Programming in rust bogged down to thinking about language features rather than solving problems.

Since the type system must be compatible with native code to some extent, a lot of template boiler plate is used to represent the adhoc intermediate representation, and compile time suffers from that.
There are also `trait`s all over the place, making it difficult to trace where the functions come from.

Also it's [incompatible](https://www.reddit.com/r/rustjerk/comments/1l6c94p/_/) and [impedance mismatch causes rewriting](https://www.reddit.com/r/rust/comments/1uxgvqc/comment/oxr4uxd/).

More dev attention than adoption.
"There are 5 games written in rust, and 50 game engines".

##### Go

I love the language, but simply have no use for it. It shines in building web backends / goroutines, but is outclassed by python / c++ in other areas, in terms of availability of tools / libraries and features.
It's also too verbose for my liking (for non trivial problem).

I'll also reach for C++ if I were to write Go.

##### JS/TS

My first PR was actually for TS, and the language is nice. But I don't enjoy doing frontend, and there are better alternatives for backend.

## Successful language

Excellent quote on [reddit](https://www.reddit.com/r/ada/comments/twv7je/comment/i3kqdf4/)

> Languages don't fail or succeed based on technical merits. We can lecture all day on the benefits of Ada over what's currently in use, but in the end that barely matters.

> In my experience, the success of a language depends on:

> Momentum. If something is already widely used, it will continue to be used even if something better exists. C continues to be used because it's used everywhere. Far better options have promised to replace it, but absolutely nothing has actually managed to do so to this day, and it's not because we can't figure out a better language.

> Environment. This includes the compiler, debugger, editor, package manager, and most importantly, libraries that are available for use. I won't choose the perfect language of it a different, imperfect language already has that top-grade audio library (especially if I just add one line to my build system to get it).

> Available workforce. Most companies won't choose a language that current or potential employees don't already know. Are schools teaching it? How many applicants have it on their resume? It's far easier to justify using what they already know than take the risk of training the workforce yourself.

> Value match. What I mean is, does the values of the language match what I value in a programming language. There is no single language that works for all needs. Speed, portability, development time, reliability, etc.

> Community. What's the wider community like? Support forums, literature, conferences, code sharing, etc. Some communities are helpful in getting beginners up to speed, others are downright toxic or elitist.

> Availability. This is where licensing, compiler pricing, open source adoption, variety of supported architectures, support by big-name vendors, etc. come in.
