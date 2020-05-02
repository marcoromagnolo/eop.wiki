### Structure
Controller is an entity container, can operate with that by apply different behaviors, when they works together we can assume it as an OOP class.

_Entity + Controller = Classe_ 

Controller is made of attributes, constructors and methods, exactly as a class, but with some restrictions:
* controller attributes always private
* constructors can modify only controller attributes (called internal attributes) without touching entity fields
* only methods can modify entity state
* defining one controller we need to define its entity type
* controller can access to its defined entity fields.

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

### Sub-Class

### Mixin