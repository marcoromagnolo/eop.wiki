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

### Constructor

### Methods

### Sub-Class

### Mixin