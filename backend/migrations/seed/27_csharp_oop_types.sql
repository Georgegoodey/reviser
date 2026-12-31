INSERT INTO topics (slug, title, path, description) VALUES ('csharp-oop-types', $$C#: object-oriented types, generics and pattern matching$$, ARRAY['Programming', '.NET and C#', 'C#'], $$Classes, interfaces and abstract classes, overriding and hiding, access modifiers, construction order, properties, static members, delegates and events, extension methods, generics and variance, pattern matching, enums, boxing and operator overloading.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shared-state-abstract-class', 'easy',
         $$Several related payment classes must share an instance field, the constructor that sets it and some finished methods, while each supplies its own `Charge` method. Which design fits?$$,
         $$An abstract class can hold instance fields, constructors and finished methods, and can force each derived class to implement an abstract member. An interface can have default method bodies, but it cannot hold instance fields or instance constructors.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/abstract-and-sealed-classes-and-class-members#abstract-classes-and-class-members',
         ARRAY['classes', 'abstract']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An interface that declares the instance field, the constructor and `Charge`$$, false),
  (1, $$A sealed base class that declares `Charge` as virtual for the others to override$$, false),
  (2, $$An abstract base class that declares `Charge` as an abstract method$$, true),
  (3, $$A static class with the field, inherited by each payment class$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'override-runtime-dispatch', 'easy',
         $$`Animal` has `public virtual string Speak() => "...";` and `Dog : Animal` has `public override string Speak() => "Woof";`. What does `Animal a = new Dog(); a.Speak()` return?$$,
         $$A call to a virtual method uses the override that belongs to the object's run-time type, whatever the type of the variable is. The object is a `Dog`, so its override runs.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/knowing-when-to-use-override-and-new-keywords',
         ARRAY['inheritance', 'virtual']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`"Woof"`, because the object is a `Dog`$$, true),
  (1, $$`"..."`, because the variable is declared as `Animal`$$, false),
  (2, $$Nothing, because the assignment needs an explicit cast to `Animal`$$, false),
  (3, $$`"..."`, unless the caller casts the variable to `Dog` first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'internal-library-helper', 'easy',
         $$A helper class in a library project must be usable anywhere inside that project, but not from other projects that reference the library. Which access modifier should the class have?$$,
         $$`internal` limits access to the current assembly, which is normally one project. `protected` is about derived classes, and `public` would make the helper part of the library's API.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/keywords/accessibility-levels',
         ARRAY['access-modifiers']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`protected`$$, false),
  (1, $$`public`$$, false),
  (2, $$`private`$$, false),
  (3, $$`internal`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'init-property-later-assignment', 'easy',
         $$`class User { public string Name { get; init; } }` is used as `var u = new User { Name = "Ann" }; u.Name = "Bo";`. What happens?$$,
         $$An `init` accessor can only be called while the object is being constructed, which includes the object initializer. The later assignment is a compile error, so it never gets as far as running.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/keywords/init',
         ARRAY['properties', 'immutability']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The second assignment throws `InvalidOperationException`$$, false),
  (1, $$The second assignment does not compile$$, true),
  (2, $$The second assignment is ignored and `Name` stays `"Ann"`$$, false),
  (3, $$`Name` becomes `"Bo"`, as `init` only sets a default value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'static-field-shared-count', 'easy',
         $$`class Session { public static int Created; public Session() { Created++; } }`. The program runs `new Session()` three times on one thread. What is `Session.Created`?$$,
         $$Only one copy of a static field exists, however many instances are created, so all three constructor calls increment the same variable.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/static-classes-and-static-class-members#static-members',
         ARRAY['static']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$1, because each instance has its own copy of the field$$, false),
  (1, $$3, because all instances share one copy of the field$$, true),
  (2, $$0, because constructors cannot set static fields$$, false),
  (3, $$1, because a static field is assigned only once per program$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'extension-method-vs-instance', 'easy',
         $$`Report` has an instance method `Print(int copies)`. You add an extension method `Print(this Report r, int copies)` and import its namespace. Which one does `report.Print(2)` call?$$,
         $$The compiler looks at the type's own members first and only searches for extension methods when it finds no match. An extension method with the same signature is never called in this form, so it cannot replace existing behaviour.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/extension-methods#binding-extension-members-at-compile-time',
         ARRAY['extension-methods']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The extension method, because its namespace was imported$$, false),
  (1, $$Neither, because the call is ambiguous and does not compile$$, false),
  (2, $$The instance method first and then the extension method$$, false),
  (3, $$The instance method$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sealed-override-effect', 'easy',
         $$`B` derives from `A` and declares `public sealed override void Save()`. What does `sealed` do here?$$,
         $$`sealed` on an override stops the chain of overriding at that class. `B` itself is not sealed, so other classes can still derive from it and use its `Save`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/abstract-and-sealed-classes-and-class-members#sealed-members',
         ARRAY['inheritance', 'sealed']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Classes derived from `B` cannot override `Save`$$, true),
  (1, $$No class can derive from `B` any more$$, false),
  (2, $$Only code inside `B` can call the `Save` method$$, false),
  (3, $$Classes derived from `B` must provide their own `Save`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'generic-new-constraint', 'easy',
         $$`T Create<T>() => new T();` does not compile. Which change makes it compile and work for any class with a public parameterless constructor?$$,
         $$The compiler must know that every possible `T` has a public parameterless constructor, and `new()` is the constraint that says so. The `class` constraint only says that `T` is a reference type, so `new T()` is still rejected.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/generics/constraints-on-type-parameters',
         ARRAY['generics', 'constraints']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add the constraint `where T : class`$$, false),
  (1, $$Add the constraint `where T : notnull`$$, false),
  (2, $$Add the constraint `where T : new()`$$, true),
  (3, $$Replace `new T()` with `default(T)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'new-modifier-hides-method', 'medium',
         $$`class Car { public string Info() => "Car"; }` and `class Van : Car { public new string Info() => "Van"; }`. What does `Car c = new Van(); c.Info()` return?$$,
         $$`new` hides the base method instead of overriding it, so the compiler picks the method from the variable's declared type, which is `Car`. The `Van` version is only reached through a variable of type `Van`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/knowing-when-to-use-override-and-new-keywords',
         ARRAY['inheritance', 'hiding']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`"Van"`, because `new` replaces the inherited method for every caller$$, false),
  (1, $$`"Van"`, because the object that `c` refers to is a `Van`$$, false),
  (2, $$Nothing, because `new` needs a `virtual` method in `Car` and does not compile$$, false),
  (3, $$`"Car"`, because the call is chosen by the variable's type$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'event-vs-public-delegate', 'medium',
         $$A class exposes `public Action Changed;`. What does changing it to `public event Action Changed;` give you?$$,
         $$With `event`, code outside the class can only add and remove handlers with `+=` and `-=`. With a plain public delegate field, any caller could invoke it or assign `null` and wipe out the other subscribers.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/keywords/event',
         ARRAY['events', 'delegates']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Handlers run on a background thread, so a slow subscriber no longer blocks the class$$, false),
  (1, $$Outside code can only subscribe and unsubscribe, not invoke or overwrite it$$, true),
  (2, $$Each handler runs in isolation, so one exception does not affect others$$, false),
  (3, $$Subscribers are held by weak references, so forgetting to unsubscribe cannot leak memory$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'required-member-omitted', 'medium',
         $$`class Customer { public required string Email { get; init; } }` has no explicit constructor. What happens with `var c = new Customer();`?$$,
         $$Every `required` member must be set in the object initializer, and the compiler enforces this at each place the type is created. It is a compile-time check, so nothing is thrown at run time.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/keywords/required',
         ARRAY['properties', 'required']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It compiles, and `Email` is an empty string$$, false),
  (1, $$It compiles, but the constructor throws `ArgumentNullException`$$, false),
  (2, $$It does not compile, because `Email` is not set$$, true),
  (3, $$It compiles, but the first read of `Email` throws an exception$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'boxing-copies-value', 'medium',
         $$What does this print? `int i = 1; object o = i; i = 2; Console.WriteLine(o);`$$,
         $$Boxing copies the value into a new object on the heap. After that `i` and the boxed value are separate, so changing `i` does not affect `o`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/types/boxing-and-unboxing#boxing',
         ARRAY['boxing', 'value-types']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$1$$, true),
  (1, $$2$$, false),
  (2, $$0$$, false),
  (3, $$Nothing, because an `int` needs an explicit cast to `object`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'flags-remove-one-value', 'medium',
         $$`[Flags] enum Perm { None = 0, Read = 1, Write = 2, Delete = 4 }`. Which statement makes sure `Write` is not set in `p` and leaves the other flags as they are?$$,
         $$`~Perm.Write` has every bit set except the `Write` bit, so `&=` clears only that bit. `^=` toggles the bit, which would switch `Write` on if it was not set, and `&= Perm.Write` clears everything else.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/bitwise-and-shift-operators#enumeration-logical-operators',
         ARRAY['enums', 'flags']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`p &= ~Perm.Write;`$$, true),
  (1, $$`p ^= Perm.Write;`$$, false),
  (2, $$`p &= Perm.Write;`$$, false),
  (3, $$`p |= ~Perm.Write;`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'default-interface-method-access', 'medium',
         $$`interface IGreeter { string Hi() => "hi"; }` and `class Greeter : IGreeter { }`. Which call compiles and returns `"hi"`?$$,
         $$A default interface member is not added to the implementing class. It can only be reached through a reference of the interface type, so the class variable has no `Hi` member.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/advanced-topics/interface-implementation/default-interface-methods-versions#upgrade-with-default-interface-methods',
         ARRAY['interfaces', 'default-members']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Greeter g = new Greeter(); g.Hi();`$$, false),
  (1, $$`var g = new Greeter(); g.Hi();`$$, false),
  (2, $$`IGreeter g = new Greeter(); g.Hi();`$$, true),
  (3, $$`Greeter.Hi();`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'covariance-list-vs-ienumerable', 'medium',
         $$Given `List<string> names`, which assignment compiles?$$,
         $$`IEnumerable<T>` is covariant, because it only hands out values, so a sequence of strings can be used as a sequence of objects. `List<T>` and `IList<T>` are invariant, because otherwise you could add a non-string through the new variable.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/generics/covariance-and-contravariance',
         ARRAY['generics', 'variance']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`List<object> x = names;`$$, false),
  (1, $$`IEnumerable<object> x = names;`$$, true),
  (2, $$`IList<object> x = names;`$$, false),
  (3, $$`List<object> x = (List<object>)names;`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'switch-expression-undefined-enum', 'medium',
         $$`enum Status { Open, Closed }`. A value from an old file is converted with `var s = (Status)42;` and then used in `s switch { Status.Open => "o", Status.Closed => "c" }`. What happens on modern .NET?$$,
         $$Casting a number to an enum is not checked, so `s` simply holds 42. No arm of the switch expression matches that value and there is no `_` arm, so the switch expression throws.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/switch-expression#nonexhaustive-switch-expressions',
         ARRAY['pattern-matching', 'enums']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The cast throws, so the switch expression is never reached$$, false),
  (1, $$The cast gives `Status.Open`, so it returns `"o"`$$, false),
  (2, $$The cast succeeds and the switch expression returns `null`$$, false),
  (3, $$The cast succeeds and the switch expression throws$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'operator-plus-gives-compound', 'medium',
         $$`readonly struct Money` overloads only the binary `+` operator, and `total` and `price` are local `Money` variables. What does `total += price;` do?$$,
         $$When a type has no `+=` operator of its own, `x += y` is evaluated with the binary operator as `x = x + y`. The struct can stay immutable, because the variable is assigned a new value.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/operator-overloading#non-overloadable-operators',
         ARRAY['operators']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does not compile until `Money` also declares a `+=` operator$$, false),
  (1, $$It does not compile, because a `readonly struct` can never be changed with `+=`$$, false),
  (2, $$It assigns the result of `total + price` to `total`$$, true),
  (3, $$It adds to a copy and leaves `total` as it was$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'virtual-call-in-constructor', 'hard',
         $$`Parent`'s constructor calls the virtual method `Init()`. `Child : Parent` has the fields `string a = "field"; string b;`, a constructor that sets `b = "ctor"`, and an `Init()` override that prints `a` and `b`. What does the override see during `new Child()`?$$,
         $$Field initializers of the derived class run first, then the base constructor, then the body of the derived constructor. The override therefore runs before `b` is assigned, which is why calling virtual methods from a constructor is discouraged.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/language-specification/classes#15114-constructor-execution',
         ARRAY['constructors', 'initialization-order']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a` is `"field"` and `b` is `"ctor"`$$, false),
  (1, $$`a` is `null` and `b` is `null`$$, false),
  (2, $$Neither, because `Parent`'s own `Init()` runs instead$$, false),
  (3, $$`a` is `"field"` and `b` is `null`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multicast-delegate-exception', 'hard',
         $$An event has three handlers, attached in the order A, B, C. The publisher raises it with `Changed?.Invoke();` and B throws an exception that it does not catch. What happens?$$,
         $$Handlers in a multicast delegate are called one after another in order. An exception from one goes straight to the caller, and the handlers after it are not called.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/delegates/using-delegates',
         ARRAY['delegates', 'events', 'exceptions']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A and C run, and then the publisher gets B's exception$$, false),
  (1, $$A runs, the publisher gets B's exception, and C never runs$$, true),
  (2, $$A and C run, and B's exception is dropped because events have no caller$$, false),
  (3, $$All three run, and the publisher gets an `AggregateException` that contains B's exception$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'array-covariance-store', 'hard',
         $$What happens when this runs? `object[] items = new string[2]; items[0] = "a"; items[1] = 42;`$$,
         $$Array covariance lets a `string[]` be used as an `object[]`, so the code compiles. The array is still a `string[]` at run time and each store is checked, so putting an `int` in it throws. Generic collections avoid this problem because they are invariant.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/concepts/covariance-contravariance/',
         ARRAY['arrays', 'variance']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The last assignment throws `ArrayTypeMismatchException`$$, true),
  (1, $$All three succeed, and `items[1]` holds a boxed 42$$, false),
  (2, $$The first statement throws `InvalidCastException` before anything is stored$$, false),
  (3, $$The last assignment succeeds, and `items[1]` holds the string `"42"`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'generic-equality-operator-class', 'hard',
         $$`bool Same<T>(T a, T b) where T : class => a == b;` is called with two different `string` objects that both contain `"abc"`. What does it return, and why?$$,
         $$Inside the generic method the compiler only knows that `T` is a reference type, so `==` compares references, even when the actual type overloads the operator. Use `EqualityComparer<T>.Default.Equals(a, b)` to compare by value.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/generics/constraints-on-type-parameters',
         ARRAY['generics', 'equality']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`true`, because `string` overloads `==` to compare the text$$, false),
  (1, $$`false`, because `==` compares references here$$, true),
  (2, $$`true`, because equal strings are always one shared object$$, false),
  (3, $$`false`, because `==` on type parameters always returns `false`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contravariant-comparer', 'hard',
         $$`Dog` derives from `Animal`, and `AnimalAgeComparer` implements `IComparer<Animal>`. You call `dogs.Sort(new AnimalAgeComparer())`, where `dogs` is a `List<Dog>` and `Sort` expects an `IComparer<Dog>`. What happens?$$,
         $$`IComparer<T>` is contravariant, so a comparer for a base type can be used where a comparer for a derived type is expected. This is safe, because something that can compare any two animals can compare two dogs.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/generics/covariance-and-contravariance#generic-interfaces-with-contravariant-type-parameters',
         ARRAY['generics', 'variance']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It compiles and sorts the dogs with the `Animal` comparer$$, true),
  (1, $$It does not compile, because generic interfaces are always invariant$$, false),
  (2, $$It compiles, but throws `InvalidCastException` when `Sort` first compares two dogs$$, false),
  (3, $$It compiles, but ignores the comparer and uses the default order for `Dog`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'static-constructor-throws', 'hard',
         $$The static constructor of `Config` throws because a file is missing. The app catches the error, creates the file and then uses `Config` again in the same process. What happens?$$,
         $$A static constructor is called at most once. If it throws, the type stays uninitialized for the rest of the process and later uses fail with `TypeInitializationException`, so work that can fail and be retried does not belong there.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/static-constructors#remarks',
         ARRAY['static', 'constructors', 'exceptions']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Config` works, because the static constructor runs again on the next use$$, false),
  (1, $$`Config` works, but its static fields keep their default values$$, false),
  (2, $$`Config` still fails, until all of its existing instances have been garbage collected$$, false),
  (3, $$`Config` still fails, because the static constructor is not run again$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'generic-type-static-fields', 'hard',
         $$`class Cache<T> { public static int Hits; }`. A program runs `Cache<int>.Hits++;` twice and `Cache<string>.Hits++;` once. What are the two values?$$,
         $$Each closed generic type, such as `Cache<int>` or `Cache<string>`, has its own copy of the static members. A counter that must be shared by all of them has to live in a non-generic type.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/classes-and-structs/static-classes-and-static-class-members#static-members',
         ARRAY['generics', 'static']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both are 3, because a static field exists once per class declaration$$, false),
  (1, $$Both are 3 here, but value types would each get their own separate copy$$, false),
  (2, $$`Cache<int>.Hits` is 2 and `Cache<string>.Hits` is 1$$, true),
  (3, $$Both are 0, because static fields of a generic type are reset for each use$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'is-not-or-precedence', 'hard',
         $$A developer writes `if (code is not 1 or 2) Reject();` to reject every code except 1 and 2. What does the condition actually do?$$,
         $$`not` binds more tightly than `or`, so the pattern means `(not 1) or 2`. The value 2 matches, since it is not 1, and only 1 is let through. The intended check is `code is not (1 or 2)`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/patterns#precedence-and-order-of-checking',
         ARRAY['pattern-matching', 'precedence']
  FROM topics WHERE slug = 'csharp-oop-types'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is true for every code except 1 and 2, as the developer intended$$, false),
  (1, $$It is true for every code, including 1 and 2, so everything is rejected$$, false),
  (2, $$It is true for every code except 1, so 2 is rejected as well$$, true),
  (3, $$It is true only for the codes 1 and 2, so all of the others are accepted$$, false)
) AS v(position, text, is_correct);
