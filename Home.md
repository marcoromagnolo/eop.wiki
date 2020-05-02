EOP (Entity Oriented Programming) is a paradigm for software development based on Separation of Concerns: it make difference between the state of an object and its behavior with first purpose of expand the functionalities of Object Oriented Programming.

@Author Marco Romagnolo <romagnolo.marco@gmail.com>

## Abstract
EOP take the concept of a class and separate attributes from methods by creating respectively a container of state variables called Entity and a container of functions called Controller. Entity and Controller works together into a unique instance but they are born respectively in two different containers, this allow you to low coupling and high cohesion by acts on a microscopic level. It want to take advantage of the already consolidated Object Oriented Programming to simplify some programming aspects by allowing: 
* have small object as possible with useful minimum behaviors
* create simple class inheritance but reusable and expandable
* do not force inheritance just to obtain reusable methods

To achieve these goals EOP introduce these concepts: hyper polymorphism, dynamic inheritance, object recycling.

* Index
* Introduction
* Entity
  - Structure
  - Fields
  - Sub-Type
* Controller
  - Structure
  - Initialization
  - Constructor
  - Methods
  - Sub-Class
  - Mixin
* Functionalities
  - Hyper-Polymorphism
  - Dynamic methods
  - Multiple inheritance
* Implementations
  - Memory management
  - From OOP to EOP
  - Example
* Extra
  - Cross Template
