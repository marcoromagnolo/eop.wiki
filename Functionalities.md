### Hyper-Polimorfismo

In OOP, polymorphism is a very important feature, in EOP it is expanded to add additional features. Each controller entrusts its entity with the right to use its constructor and all its methods to change the state of the entity instance:controller. The possibility to initialize an instance and then reinitialize the same with another controller allows to obtain different behaviors always acting on the same state variables. Whenever an entity is reinitialized with a new controller, its fields are not initialized again but retain the previous state left by the old controller, this is because re-initialization is always invoked by the constructor who, however, does not work with the fields of the entity, but only with internal controller attributes.

In order to adapt to the logic of hyper-polymorphism, the controller must observe the precise rules:
* The Controller is like a dress that covers the Entity and can change as many times as we want.
* Ogni volta che un controller inizializza un entity, in questa viene aggiunto un riferimento che permette l’utilizzo di metodi e attributi del controller, così da ottenere un comportamento entity:controller analogo a quello di un oggetto in OOP.
* Each time an entity is initialized or reinitialized, the associated controller manufacturer will be invoked, who will act on the internal attributes of the controller and allow it to use its methods, the entity fields will not undergo any change.
* The ability to dress a new controller every time gives the possibility to change the form of the instance (with the controller methods) and to maintain the status (with the entity fields). The entity-controller behavior must be well structured by separating the state variables that we want to always keep alive (entity fields) and the temporary ones (internal attributes of the controller).

Let's imagine defining an EntityX entity used by three controllers that do not have inheritance constraints ControllerA, ControllerB, ControllerC, which have an identical common method, for example test(). 
We create three instances that invoke the test () method respectively:
* EntityX a = EntityX:ControllerA test()
* EntityX b = EntityX:ControllerB test()
* EntityX c = EntityX:ControllerC test()

Three EntityX related instances initialized with three different controllers respectively, can be iterated in a list can invoke the test() method dynamically. If the entities had common inheritance we could increase the dynamism of the behavior by invoking methods that change different entities.
The use of dynamic methods in EOP works differently than in OOP which instead allows the invocation of methods with the same signature on instances of different objects that however share the same superclass.



