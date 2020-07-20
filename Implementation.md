### From OOP to EOP

EOP must start from the OOP approach and apply a logical separation between data and behaviors:
* A class is made up of attributes that must be reported in the entity and methods that must be included within the controller.
* the data belonging to the state of an object and do not need to be exposed publicly, or which does not have to persist for more than one initialization, must be used as internal attributes within the controller. These attributes are strictly connected to the controller instance and not to the entity.
* We have to build an inheritance hierarchy for data formed by entities and a hierarchy for behaviors made up of controllers.

Once the above concepts are applied, we must take into account the fact that we can rely on the main functions: recycling of instances, hyperpolymorphism and dynamic inheritance.

### Example

The best way to better clarify how to approach the EOP paradigm is a practical example. It starts from a class diagram that shows a college management software that allows you to monitor learners and tutor during school and sports activities.
So let's analyze the classes and apply the main rules presented previously to switch from OOP to EOP. Of course with practice this exercise will become easier and easier.
In this case we want a Learner as super-class of Student with study() method and Athlete with exercise() method. The Tutor who can be either Professor or Coach both with the common teach() method.

![Example College](img/ExampleCollege.png)

* Class diagram of a college*

We will proceed in EOP by creating the following entities:
* PersonEntity
* LearnerEntity
* TutorEntity

And then we create the following controllers:
* StudentController which manages Student
* AtheleteController which manages the Athlete
* ProfessorController that manages the Professor
* CoachController which manages Coach

We managed to avoid forced inheritance by applying a content separation, allowing the reuse of the code.
We can at any time initialize the instance of Learner with Student to use the study() method and reinitialize the instance with Athlete using the recycling of instances, to invoke the exercise() method but always keeping the fields "identifier" and "preparation ". Moreover in a list iteration of Tutors can call the teach() method, on different instances (Professor and Coach types) without super-class common method.

### Memory management

What happens in memory when an initialization occurs?
In the following picture there is an example of how the initialization operations are managed in memory, in detail we have a ControllerA which manages the EntityY and the ConotrollerB which extends ConotrollerA.

![Slice Layout](img/SliceLayout.png)

*Memory management*

The EntityY instance can be initialized both with ControllerA and with ControllerB. To simplify the explanation, imagine that there is an instance related to the entity that has a **pointer to the controller instance** (controller_ptr *), not directly accessible, which is appropriately updated with the reference of the controller instance that initialized it or reinitialized, so that is managing it at that time. Each instance of the controller in turn keeps a **pointer to the instance of the entity** (entity_ptr *) that is managing it at that time.

Then we perform the following operations as shown in the picture:

1. Let's initiate EntityY with ControllerA: controller_ptr* of EntityY points to ControllerA while entity_ptr* of ControllerA points to EntityY.
2. Re-initiate EntityY with ControllerB: controller_ptr* of EntityY points to ControllerB while entity_ptr* of ControllerB points to EntityY.
3. Go Back by use EntityY with ControllerA like as the first point, without loss of the acquired status from fields, we can continue to use the functions of the ControllerA.

This favors the minimum consumption of memory thanks to the recycling of the instances to maintain the status according to the desired behavior.

### EOP with Java

Using EOP means applying a paradigm to our favorite programming language, or creating a language that guides us directly towards the obligatory use of this solution.
In this case, we choose to apply the EOP paradigm to Java to obtain the 3 main functions: instance recycling, hyper-polymorphism and dynamic inheritance. Java, however, has very precise rules and must be respected in order to compile its own source code, therefore it is necessary to adapt the EOP logic to the Java syntax.
To implement EOP only 2 Java classes are needed:

* Entity.java extends this class to create an entity.
* Controller.java extends this class to create a controller.

You can found the project here: [EOP-Java](https://github.com/marcoromagnolo/eop/tree/master/eop-java)

Just extend these two classes respectively to create entities and controllers. So to initialize an entity: controller we create an entity instance and then use the init() method passing the controller instance to use:

`EntityX entityX = new EntityX();`

`entityX.init(new ControllerY(1, 2, 3));`

If you want to re-initialize:

`entityX.init(new ControllerZ("foo"));`

If instead you want to go back to using the instance created by the previous controller:

`entityX.getController(ControllerY.class).getStr();`

If we want to use a controller method by using *Dynamic Typed Instance* we must necessarily use the invoke () method which uses Java reflection:

`String str = entityX.invoke("getStr", String.class);`

It turns out that we are able to apply EOP on Java in an articulated way, forcing the use of certain features in our code, complicating development in the presence of other frameworks. So it is recommended to introduce EOP on an existing project only to take advantage of the functions at a specific point, without distorting the entire project.
Much more interesting is the use of EOP with a new language ...

### Native EOP language

To take full advantage of the power of the EOP paradigm and use the main features natively, managing memory exactly as recommended by the paradigm, we would need to create a new programming language. Below is an example of what could be a possible writing that facilitates the use of the following properties:

**Dynamic Typed Instance**: the entity that is initialized via the controller can call the controller methods without specifying the type of controller.

`EntityX x = new EntityX:ControllerY()`

`x.test()`

Alternatively, static typing can always be used.

`x:ControllerY.test()`

**Instance Recycling**: to recycle the entity with a new controller just call it back through its constructor directly from the entity previously instanced.

`x:ControllerZ()`

**Hyper Polymorphism**: recycling the instances with different controllers promotes this functionality.

`x:ControllerJ()`

`x:ControllerK()`

**Dynamic Inheritance**: reinitializing an entity with a new controller we also move its inheritance hierarchy. Controllers can have the same names to manage different entities.

`ControllerY use EntityY`

`ControllerZ use EntityY extends ControllerY`

`EntityY y = new EntityY:ControllerY()`

`y:ControllerZ()`

This is a sample project [Ecommerce Example](https://github.com/marcoromagnolo/eop/tree/master/eop-new-language/example-ecommerce):

![Example](img/new-lang-example1.png)