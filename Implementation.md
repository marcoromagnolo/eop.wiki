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

### Considerations

### EOP with Java

### EOP with new language