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
*Polymorphism: behaviors changes related to the pair entity:controller with initialization and reset. 
*Protected Variations: defining the internal attributes of a controller as private the changes made by other controllers are limited.

### Constructor

### Methods

### Sub-Class

### Mixin