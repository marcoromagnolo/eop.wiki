EOP (Entity Oriented Programming) is a paradigm for software development based on Separation of Concerns: it make difference between the state of an object and its behavior with first purpose of expand the functionalities of Object Oriented Programming.

_Author: Marco Romagnolo - Email: <romagnolo.marco@gmail.com> - Web: [marcoromagnolo.it](http://marcoromagnolo.it)_

## Download

If you want to download EOP document:

* [Download PDF in English](pdf/Entity-Oriented-Programming.pdf)
* [Download PDF in Italiano](pdf/Entity-Oriented-Programming_ita.pdf)

## Abstract
EOP take the concept of a class and separate attributes from methods by creating respectively a container of state variables called Entity and a container of functions called Controller. Entity and Controller works together into a unique instance but they are born respectively in two different containers, this allow you to low coupling and high cohesion by acts from low level. It want to take advantage of the already consolidated Object Oriented Programming to simplify some programming aspects by allowing: 
* have small object as possible with useful minimum behaviors
* create simple class inheritance but reusable and expandable
* do not force inheritance just to obtain reusable methods
* achieve dynamism and static when necessary

To achieve these goals EOP introduce these concepts: dynamic typed instance, hyper polymorphism, dynamic inheritance, instance recycling.

## Index

* [Introduction](https://github.com/marcoromagnolo/eop/wiki/Introduction)
* [Entity](https://github.com/marcoromagnolo/eop/wiki/Entity)
  - [Structure](https://github.com/marcoromagnolo/eop/wiki/Entity#Structure)
  - [Fields](https://github.com/marcoromagnolo/eop/wiki/Entity#Fields)
  - [Controller Link](https://github.com/marcoromagnolo/eop/wiki/Entity#Controller-Link)
  - [Sub-Type](https://github.com/marcoromagnolo/eop/wiki/Entity#Sub-Type)
* [Controller](https://github.com/marcoromagnolo/eop/wiki/Controller)
  - [Structure](https://github.com/marcoromagnolo/eop/wiki/Controller#Structure)
  - [Initialization](https://github.com/marcoromagnolo/eop/wiki/Controller#Initialization)
  - [Constructor](https://github.com/marcoromagnolo/eop/wiki/Controller#Constructor)
  - [Methods](https://github.com/marcoromagnolo/eop/wiki/Controller#Methods)
  - [Sub-Class](https://github.com/marcoromagnolo/eop/wiki/Controller#Sub-Class)
  - [Mixin](https://github.com/marcoromagnolo/eop/wiki/Controller#Mixin)
* [Functionalities](https://github.com/marcoromagnolo/eop/wiki/Functionalities)
  - [Dynamic Typed Instance](https://github.com/marcoromagnolo/eop/wiki/Functionalities#Dynamic-Typed-Instance)
  - [Instance recycling](https://github.com/marcoromagnolo/eop/wiki/Functionalities#Instance-recycling)
  - [Hyper polymorphism](https://github.com/marcoromagnolo/eop/wiki/Functionalities#Hyper-polymorphism)
  - [Dynamic Inheritance](https://github.com/marcoromagnolo/eop/wiki/Functionalities#Dynamic-Inheritance)
* [Implementation](https://github.com/marcoromagnolo/eop/wiki/Implementation)
  - [From OOP to EOP](https://github.com/marcoromagnolo/eop/wiki/Implementation#From-OOP-to-EOP)
  - [Example](https://github.com/marcoromagnolo/eop/wiki/Implementation#Example)
  - [Considerations](https://github.com/marcoromagnolo/eop/wiki/Implementation#Considerations)
  - [EOP with Java](https://github.com/marcoromagnolo/eop/wiki/Implementation#EOP-with-Java)
  - [Native EOP Language](https://github.com/marcoromagnolo/eop/wiki/Implementation#Native-EOP-language)
* [Conclusion](https://github.com/marcoromagnolo/eop/wiki/Conclusion)

## References
Subject-oriented programming: a critique of pure objects (William Harrison, Harold Ossher)
