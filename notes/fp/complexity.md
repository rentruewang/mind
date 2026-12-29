# FP's simplification on complexity

## What is code:

Code are fixed. So it must process things of (constant) structure.

Data = things code processes on, 0th order.
Function = things that processes data, 1st order.

## Interfaces are big and complex

Interfaces in OOP can be thought of as a fixed way of (behaviors) interacting with data that can be changing.

In FP, the only constant thing is data.
Functions are 1 method interface, but different functions are not bundled together,
so you don't think of them as 1 object unless explicit dictionary passing.

Therefore, as a style, FP is usally simpler,
since it does not involve OOP's opaque, moving objects (interfaces),
only plain and static ones.

## Immutability (purity) makes it easy

When something is pure, you only looks at its input and output,
and no need to look at its internals.

This is why even though FP's functions are basically type erased,
you don't worry about them because their opacity is still safe.

Whereas an opaque object in OOP can do copmlex behavior on its own,
you might also need to track state changes due to lack of purity.

When global data are immutable, every change is local,
making reasoning about logic easy, since the state of the application doesn't matter.
This is another reason why FP can be easier than OOP.

You can still pass in massive records in FP, but unlike OOP / imperative,
it's easy to spot (hidden global state modification can happen anywhere).

## Simple, transparent data makes less coupling

In OOP, objects (types) bundle (multiple) behavior and data.
If your function handles a type that means it must handle every sub type.
Therfore, OOP functions are often very abstract (or else you have to define many classes).
To make a class generic, you make its behavior generic (but not too generic).
This makes the type system complex because of the sheer number,
and your functions must be defensive (abstract) because you don't know what's underneath.

In FP, data are usually directly exposed to user, everything knows each other's concrete types.
or stored in simple immutable records, and complexities are in functions (opaque but pure -> safe).
And since "bundling" data + behavior is not a thing in FP, the transformation from underlying data is obvious (blessing and curse).
Because FP have simpler types, the functions are sipmler,
you can still do dynamic dispatch, but it's opt in (module passing, record passing).

If you want bundled, opaque "interface"s like OOP, you have to do dictionary passing in FP (opt in),
making it a choice that you can take (it's also clunckier so people do it less).

The transparent immutable data does make it difficult to change representation in FP.

## Records are not necessarily transparent

OOP bundles objects and behavior together, so even if the object itself is transparent (records) and immutable,
so long as it hides behind an interface, it's opaque (without type cast),
because there may be a subtype that modifies, who knows?
