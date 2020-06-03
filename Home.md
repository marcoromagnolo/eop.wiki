**EOP (Entity Oriented Programming)** is a paradigm for software development based on Separation of Concerns: it make difference between the state of an object and its behavior with first purpose of expand the functionalities of Object Oriented Programming.

Author: Marco Romagnolo - Email: <romagnolo.marco@gmail.com> - Web: [marcoromagnolo.it](http://marcoromagnolo.it)

## Abstract
EOP take the concept of a class and separate attributes from methods by creating respectively a container of state variables called Entity and a container of functions called Controller. Entity and Controller works together into a unique instance but they are born respectively in two different containers, this allow you to low coupling and high cohesion by acts from low level. It want to take advantage of the already consolidated Object Oriented Programming to simplify some programming aspects by allowing: 
* have small object as possible with useful minimum behaviors
* create simple class inheritance but reusable and expandable
* do not force inheritance just to obtain reusable methods
* achieve dynamism and static when necessary

To achieve these goals EOP introduce these concepts: dynamic typed instance, hyper polymorphism, dynamic inheritance, instance recycling.

## References

* *[Subject-oriented programming: a critique of pure objects - William Harrison, Harold Ossher](http://ivizlab.sfu.ca/arya/Papers/SW/SOP.pdf)*
* *[Object Oriented Programming is Bad](https://youtu.be/QM1iUe6IofM)*
* *[Object Oriented Programming is Inherently Harmful](http://harmful.cat-v.org/software/OO_programming/)*
* *[Why OO Sucks by Joe Armstrong](http://harmful.cat-v.org/software/OO_programming/why_oo_sucks)*
* *[Pitfalls of Object Oriented Programming - By Tony Albrecht of Sony Computer Entertainment Europe, Research & Development Division](http://harmful.cat-v.org/software/OO_programming/_pdf/Pitfalls_of_Object_Oriented_Programming_GCAP_09.pdf)*
* *[The Common Sense of Object Oriented Programming - Trygve Reenskaug](https://folk.uio.no/trygver/2009/commonsense.pdf)*
* *[Design Patterns - The "Gang of Four", Erich Gamma, Richard Helm, Ralph Johnson, John Vlissides](https://www.grch.com.ar/docs/unlu.poo/Gamma-DesignPatternsIntro.pdf)*
* *[KISS principle](https://en.wikipedia.org/wiki/KISS_principle)*
* *[GRASP (General Responsibility Assignment Software Patterns)](https://it.wikipedia.org/wiki/GRASP)*
