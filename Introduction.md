EOP is not an innovation, it doesn't introduce a new way of thinking, it simply wants to tidy up and to point out that  there is a simpler way to improve software development.
Imagine you have class in OOP and you can separate the states variables from functions in two containers but maintain a link between them without lose functionalities. 
* We call Entity who contains the attributes of the class which maintain the instance state 
* We call Controller who manage the methods of class and change instance behaviors.

Entity and controller work together like an object created with class, it is possible to create a new instance, use methods, access to attributes but with some precautions. Each Entity-Controller instance can be reinitialized more and more time changing behaviors but not the state.
One entity can work with its Controller or another, the importance stay on Controllers definitions, also both Entities and controllers can be extend using inheritance. 
The inheritance of an instance can change by generating dinamic inheritance, as if we could change class hierarchy of an initialized object.

Thanks to these functionalities EOP optimizes code reuse, error limitation, separation of concerns, memory savings.
If we could assign a dimensional order for the programming paradigms:
* Structured Programming is 1D because the instance of data structure can change by functions. 
* OOP is 2D because the instance of an object can change by class type and methods.
* EOP is 3D because the instance of an object can change by entity, controller and methods.

To learn carefully the EOP details you need to know the main paradigms of software programming: imperative and structured programming, thus object oriented programming, in fact we can considerate this paradigm as a direct OOP descendant, which use the main functionalities as inheritance, polymorphism, encapsulation but seen from entity point of view, under a controller government, no more an object belonging to a class.

_"Make everything as simple as possible, but not simpler" - Albert Einstein_

**EOP principle == [KISS principle](https://en.wikipedia.org/wiki/KISS_principle)**

EOP tries to give less freedom to the programmer avoiding a thousand ways of doing one thing, the way is one only, but expandable and reusable, letting the imagination not be limited by technical impositions.
