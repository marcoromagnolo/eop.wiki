EOP is a paradigm that tidies up, without introduce a new way of thinking, but simply aims to improve software development. *Sometimes tidying up we rediscover lost things.*

Imagine you have class in OOP and you can separate attributes from methods by creating two containers linked between them without lose functionalities. EOP (Entity Oriented Programming) uses two main concepts:  
* **Entity:** who contains the attributes of the class which maintain the instance state. When it is initialized acquire controller's methods and work as an object.
* **Controller:** who manage the methods of class and change instance behaviors. It can contains also attributes but they will not be linked to entity instance, so not accessible outside.

Entity and controller work together like an object created with class, it is possible to create a new instance, use methods, access attributes but with some precautions. Each Entity-Controller instance can be initialized one or more time by changing behaviors but not the state.
One entity can work with its controller or another, the importance stay on controllers definitions, also both entities and controllers can be extend using inheritance. 
The inheritance of an instance can change by generating dynamic inheritance, as if we could change class hierarchy of an initialized object.

Thanks to these functionalities EOP optimizes code reuse, error limitation, separation of concerns, memory savings.
If we could assign a dimensional order for the programming paradigms:
* Structured Programming is 1D because the instance of data structure can change by functions. 
* OOP is 2D because the instance of an object can change by class type and methods.
* EOP is 3D because the instance of an object can change by entity, controller and methods.

To learn carefully the EOP details you need to know the main paradigms of software programming: imperative and structured programming, thus object oriented programming, in fact we can considerate this paradigm as a direct OOP descendant, which use the main functionalities as inheritance, polymorphism, encapsulation but seen from entity point of view, under a controller government, no more an object belonging to a class.

_"Make everything as simple as possible, but not simpler" - Albert Einstein_

**EOP principle == [KISS principle](https://en.wikipedia.org/wiki/KISS_principle)**

EOP tries to give less freedom to the programmer avoiding a thousand ways of doing one thing, the way is one only, but expandable and reusable, letting the imagination not be limited by technical impositions.
