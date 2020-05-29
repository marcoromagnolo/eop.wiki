### Structure
Controller is an entity container, can operate with that by apply different behaviors, when they works together we can assume it as an OOP class.

_Entity + Controller = Classe_ 

Controller is made of attributes, constructors and methods, exactly as a class, but with some restrictions:
* One controller can operate only with **only one entity**, or its super-class.
* controller **attributes** (called internal attributes) are always **private**
* **constructors** can modify only internal attributes without touching entity fields
* only controller's **methods** can modify **entity state**
* entity fields can be modified only from its controller.

![Entity + Controller](img/Entity+Controller.png)

*Entity + Controller with a class diagram*

### Initialization
Every Controller can initialize a new instance of its well defined entity. Continuing with example of EntityY and ControllerX we can create an instance of EntityY:ControllerX (read as EntityY is used with ControllerX) able to call controller's methods ad use entity fields.
There are some rules related to possible entity inheritance usable from controller, with next example all will be clear.

If we define 2 entities and 2 controllers:
* EntityA
* EntityA1 extends EntityA
* EntityA2 extends EntityA
* ControllerA use EntityA 
* ControllerB use EntityA2

![Entity Costructor](img/EntityConstructor.png)

*Class diagram related to example*

As defined in the picture we can say:
* ControllerA can be initialized only with EntityA
* ControllerB can be initialize with EntityA2 and EntityA
* Both ControllerA and ControllerB cannot be initialized with EntityA1

When we initialize an Entity we do it through the constructor of the respective used Controller. 

![Initialization](img/Initialization.png)

*Initialization process from definition to instance creation*

During the initialization process, paradigm respect all main GRASP patterns:
*Creator: controller constructor has the task of create instance.
*Controller: the controller has the goal to generate behaviors by manage and orchestrate the entity state.
*Low Coupling: a low coupling between data of entities and methods of controllers.
*High Cohesion: high cohesion between controllers sharing same entity
*Polymorphism: behaviors changes related to the pair entity:controller with initialization and reinitialization. 
*Protected Variations: defining the internal attributes of a controller as private the changes made by other controllers are limited.

### Constructor
In OOP the class contains all the definitions necessary to instantiate an object, in EOP instead we need to define an entity, which defines the data and a controller, which defines the behavior, the entity is initialized based on the controller constructor. Dividing into two concepts, however, allows you to use the native mechanisms of the OOP, also favoring a mechanism that entrusts responsibility to those who manage the state and those who manage the behavior respectively.

When we invoke the controller manufacturer, we also initialize the entity, in fact it receives "special powers" that allow it to invoke the public methods of the controller. With the initialization of an entity we can say that it dress like a controller as long as the entity will not be destroyed, or at least until it is reinitialized, therefore dressed with another controller (or with the same, even if it has no sense else for recursion reasons).

Constructor can only modify the internal attributes of the controller (not entity fields), in this way the entity:controller instance is idempotent to the invocation of the constructor, ergo to its initialization, therefore to change the state of the fields we will rely exclusively on the direct invocation of the public methods of the controller.

### Methods
The methods of a controller are the functions that govern the changes of state of an entity. Each method can accept both variables primary (int, float, string...), entity and controller type as data input parameters and output return.

You can create:
* **public methods**: directly callable from instance (like OOP)
* **private methods**: indirectly callable from instance (ex. from public methods), but callable from sub-controller (different from OOP). 

Both can act on the internal attributes of the controller and on the state of the fields of an entity. It is advisable to insert the logic that acts on the internal attributes of the controller into private methods, while changing the entity fields in public methods. This could be a good programmatic division (SoC), also helping to organize the code, but it is not always applicable, so the developer is left freedom for this.

In OOP the **protected** methods of a class are mainly used to share common functions between the hereditary classes without giving the possibility of direct invocation by the instance, useful for the code reuse. In EOP it simplified by a private method that can always be used by the sub-controller like an OOP protected method. If we need to close controller to inheritance changes (even just a method)is better to make the controller non-extensible (in OOP it is indicated with final). EOP has an additional feature that promotes code reuse with Hyper-Polymorphism.

### Sub-Class
Controllers can be organized according to a hierarchy inheritance so that it is always possible to reuse the code contained in the methods as happens in OOP.

In the simplest of the inheritance logic, in the case of single inheritance we can extend a Controller using an Entity equal to or extending the Entity specified in the super-controller. In this way the sub-controller will be able to specify new behaviors for the new fields of an Entity, instead in the super-controller we will limit the use to the known fields of the Entity. Remember that while the internal attributes remain closely linked to the controller and therefore cannot be modified by the controller that extends it, the entity is free, therefore its fields can always be modified by the controllers that manage it (only through the methods, not constructors).

![Single Inheritance](img/ControllerSingleInheritance.png)

*Different case of single inheritance*

In the picture there are 3 types of inheritance, but only 2 are corrects:
A. ControllerA use EntityX, ControllerB can extends ControllerA by using EntityX.
B. ControllerA use EntityX which have no constraints with EntityX, Controller B cannot extends ControllerA and use EntityY.
C. ControllerA use EntityX extends EntityY, ControllerB can use EntityY.

The concept of multiple inheritance follows more or less the same rules defined in the C ++ language but with the addition of some exceptions regarding entities (same rules of single inheritance). Initialization calls the controller constructors according to the order in which they were declared, also in case of equal inherited methods it is necessary to specify a method that overrides in order not to leave the compiler in ambiguous situations.

In the following example we can see three different multiple inheritance implementations that want to clarify the importance of the Entity in a Controller.

![Multiple Inheritance](img/ControllerMultipleInheritance.png)

*Different case of multiple inheritance*

In the picture there are 3 types of inheritance, but only 2 are corrects:
A. ControllerA and ControllerB uses EntityX, we can define a ControllerC use EntityX and extends ConotrollerA and ControllerB.
B. ControllerA and ControllerB uses respectively EntityX and EntityY which have no inheritances constraints, we cannot define a ControllerC that extends ConotrollerA and ControllerB.
C. ControllerA and ControllerB uses respectively EntityX and EntityY which extends EntityX, we can define a ControllerC that extends ControllerA e ControllerB.

### Mixin
The Mixin technique allows you to easily reuse a controller code without specifying inheritance constraints. This programming logic has existed for some time and allows to use an alternative mechanism to multiple inheritance to allow easy reuse of the code, without establishing relationships between the classes (which would also extend unnecessary methods), as already happens in different OO languages ( Common List, Python, Ruby, Javascript, Swift, etc.).
In EOP we cannot modify the instance of an Entity within the Controller that manages it, however we can create a copy and then act on it.
An example:
* if we have the EntityX used by the ControllerA, and we wanted to use only one of the methods of the ControllerB like testB(),
* we could create a method in ControllerA called testA (), inside which we could go to invoke testB () through an instance of ControllerB,
* inside testA (), we make a copy of the internal instance of EntityX (like copying "this" or "self" of an OOP class) and on that we go to initialize with the ControllerB, then we will invoke testB() and we will use it to return in output from testA().

The copy function is always an expensive operation for a software, with this reason, this functionality is recommended in cases where the methods we want to reuse carry out an intense activity on the entity fields.
