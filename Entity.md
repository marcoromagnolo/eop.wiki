### Structure
Entity is a structure well defined intended to contain only data: primitive vars or reference to other entities.

![Entity](img/TestEntity.png)

*Entity as OOP class*

It is a simple container that contains only fields, as a simple class with only attributes. Next we will see how to use an entity as argument in controller methods input.

### Fields
In OOP classes we can find visibility attribute specifiers used for limit public access on these like public, protected and private key words. In the entity it is not necessary to specify limitations because the fields should be always accessible directly without calling methods because entity do not support functions in its structure. So we can say that entity fields are always public.
In fact when a controller will chose to work with an entity, no fields can be added or removed from the structure through its methods, but only changes the already defined fields.

### Controller Link
Entity is the main actor on this paradigm, because it maintain the instance related to its fields state and contains a link with the controller that using it. The entity is made to be used from controller and not the other way around, this behavior permit to separate concerns but maintain the same functionalities of an object in OOP, by calling methods and access attributes. When an entity is initialized so it was been "influenced" from a controller work as an object after.
On the next chapters when we speak about "entity is initialized with controller" or more simply "entity is initialized", it means that (with and example): 
1. a well defined EntityX is instantiated with ControllerY
2. the instance created can access to EntityX fields and use the ControllerY methods
3. EntityX is  linked to ControllerY

### Sub-Type
An entity can be extended with one or more entities to favor sub-typing according to the principles of inheritance. Being a component consisting of only fields, the final result of more extensions will be a sub-class with all attributes defined on super-classes as in a union operation between sets. Even in the case of cyclic redundancy, there will be no problems as the repeated field will be included only once. It is not possible to delete fields from an entity but only add them with its extension.

![Entity Inheritance](img/EntityInheritance.png)

*Multiple and Single Entity inheritance*