### Dynamic Typed Instance

The entity is the key component of the paradigm that allows you to diversify your behavior with respect to OOP and one of the key concepts on which EOP is based is applied to it. Thanks to the dynamic typing of the instances, it is possible to initialize an entity with one of the designated controllers and to be able to invoke the methods of a controller without specifying its type. For example, if we initialize EntityX with the ControllerA, we can invoke the entity's methods without specifying controller type.

![DynamicTypedInstance](img/DynamicTypedInstance.png)

*Entity and Controller definitions*

Create an entity instance:
`EntityX x = EntityX ← ControllerA`

The results are the same:
`x.test() = ((ControllerA) x).test()`

### Instance Recycling

In OOP, polymorphism is a very important feature, in EOP it is expanded to add additional features. Each controller entrusts its entity with the right to use its constructor and all its methods to change the state of the entity instance:controller. The possibility to initialize an instance and then reinitialize the same with another controller allows to obtain different behaviors always acting on the same state variables. Whenever an entity is reinitialized with a new controller, its fields are not initialized again but retain the previous state left by the old controller, this is because re-initialization is always invoked by the constructor who, however, does not work with the fields of the entity, but only with internal controller attributes.

In this way we can reuse the instance to use it with any controller that can support this entity.

### Hyper Polymorphism

In order to adapt to the logic of hyper polymorphism, the controller must observe the precise rules:
* The Controller is like a dress that covers the Entity and can change as many times as we want.
* Every time a controller initializes an entity, a reference is added to it that allows the use of methods and attributes of the controller, so as to obtain an entity: controller behavior similar to that of an object in OOP.
* Each time an entity is initialized or reinitialized, the associated controller constructor will be invoked, who will act on the internal attributes of the controller and allow it to use its methods, the entity fields will not be touch.
* The ability to dress a new controller every time gives the possibility to change the form of the instance (with the controller methods) and to maintain the status (with the entity fields). The entity-controller behavior must be well structured by separating the state variables that we want to always keep alive (entity fields) and the temporary ones (internal attributes of the controller).

Let's imagine defining an EntityX entity used by three controllers that do not have inheritance constraints ControllerA, ControllerB, ControllerC, which have an identical common method, for example test(). 
We create three instances that invoke the test () method respectively:
* EntityX a = EntityX ← ControllerA
* EntityX b = EntityX ← ControllerB
* EntityX c = EntityX ← ControllerC

Three EntityX related instances initialized with three different controllers respectively, can be iterated in a list can invoke the test() method dynamically, thanks to *Dynamic Typed Instance* it don't care about specifying controller type:
* a.test()
* b.test()
* c.test() 

If the entities had common inheritance we could increase the dynamism of the behavior by invoking methods that change different entities.
The use of dynamic methods in EOP works differently than in OOP which instead allows the invocation of methods with the same signature on instances of different objects that however share the same superclass.

### Dynamic inheritance

Inheritance is determined by two components:
* the entity is defined only once with specific fields, it can be extended but in that case we would define a new type of entity.
* The controller can be defined using the same name but with different entities. In short, we could have a ControllerA for EntityX and a ControllerA for EntityY, with completely different methods since the entities are different and there are no inheritance constraints.

But we want to give a useful and real example, so let's imagine we have two controller hierarchies that are based respectively on two entities, one extension of the other.

![Dynamic Inheritance](img/DynamicInheritance.png)

*Example of dynamic inheritance*

In the picture we see the two main Entities which are Person and Professional from which we start with the management of two respectively different Controller hierarchies. So we can initialize an instance of Professional and use it with one of the Person Controllers, for example Reseller, without breaking the operating logic explained previously. In the case of Person, Reseller extends Supplier, while in the case of Professional, Reseller extends Agent. By re-initializing the Professional instance with the Reseller extending the Agent, we will have made a change to its entire hierarchy, always maintaining the previous state contained in its fields. This movement of controllers allows you to change the associated inheritance constraints whenever we want, hence the name dynamic inheritance.
