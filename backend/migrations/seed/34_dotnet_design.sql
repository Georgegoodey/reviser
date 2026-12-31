INSERT INTO topics (slug, title, field, category, description)
VALUES ('dotnet-design', $$Design and architecture$$, '.NET and C#', 'Design and testing', $$SOLID principles in C# code, dependency inversion, injection and service locators, common patterns such as strategy, observer, decorator, adapter, factory, mediator, repository and unit of work, clean architecture, feature folders, monoliths and microservices, bounded contexts, entities, value objects and aggregates, domain events, CQRS, anaemic models and when not to use a pattern.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'srp-too-many-reasons-to-change', 'easy',
         $$An `InvoiceService` class calculates tax, builds the PDF layout and sends the email. Which SOLID principle does it break most clearly?$$,
         $$The single responsibility principle says a class should have one reason to change. This class changes when the tax rules, the layout or the way of sending email change, so those jobs belong in separate classes.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/modern-web-apps-azure/architectural-principles#single-responsibility',
         ARRAY['solid', 'single-responsibility']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Single responsibility$$, true),
  (1, $$Liskov substitution$$, false),
  (2, $$Interface segregation$$, false),
  (3, $$Open/closed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ocp-growing-type-switch', 'easy',
         $$A `Draw` method holds a long chain of `if (shape is Circle)`, `if (shape is Square)` checks, and each new shape means editing it. Which principle suggests giving every shape its own renderer behind a common interface?$$,
         $$The open/closed principle asks for code that is open to extension but closed to modification. With one renderer per shape, a new shape is a new class and the code that loops over the renderers stays as it is.$$,
         'https://learn.microsoft.com/en-us/archive/msdn-magazine/2014/may/csharp-best-practices-dangers-of-violating-solid-principles-in-csharp#the-open-closed-principle',
         ARRAY['solid', 'open-closed']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Open/closed$$, true),
  (1, $$Single responsibility$$, false),
  (2, $$Dependency inversion$$, false),
  (3, $$Interface segregation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'isp-not-supported-members', 'easy',
         $$`IMachine` declares `Print`, `Scan` and `Fax`. `SimplePrinter` implements it by throwing `NotSupportedException` from `Scan` and `Fax`. What does the interface segregation principle suggest?$$,
         $$The larger an interface is, the more likely it is to hold members that some implementers cannot support. With small interfaces, a class implements only what it can do, and callers ask only for what they need.$$,
         'https://learn.microsoft.com/en-us/archive/msdn-magazine/2014/may/csharp-best-practices-dangers-of-violating-solid-principles-in-csharp#the-interface-segregation-principle',
         ARRAY['solid', 'interface-segregation']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Make `IMachine` an abstract class whose methods do nothing by default$$, false),
  (1, $$Return `null` or `false` from `Scan` and `Fax`, so that nothing is thrown$$, false),
  (2, $$Merge `SimplePrinter` into the class that supports all three operations$$, false),
  (3, $$Split `IMachine` into smaller ones, such as `IPrinter`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'observer-pattern-recognise', 'easy',
         $$A `StockTicker` keeps a list of subscribers and tells each of them when a price changes, without knowing what they do with it. Which design pattern is this?$$,
         $$In the observer pattern, observers register with a provider and are notified when its state changes. In .NET, events and the `IObservable<T>` and `IObserver<T>` interfaces express it.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/events/observer-design-pattern',
         ARRAY['patterns', 'observer']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Decorator$$, false),
  (1, $$Adapter$$, false),
  (2, $$Strategy$$, false),
  (3, $$Observer$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clean-architecture-interface-location', 'easy',
         $$In Clean Architecture as Microsoft's web app guide describes it, where do `IOrderRepository` and its EF Core implementation belong?$$,
         $$The Application Core defines the abstractions it needs, and Infrastructure implements them. The dependency then points inwards, so the business code does not depend on the database code.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/modern-web-apps-azure/common-web-application-architectures#clean-architecture',
         ARRAY['clean-architecture', 'layers']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The interface in the Application Core, and the implementation in Infrastructure$$, true),
  (1, $$The interface in Infrastructure, and the implementation in the Application Core$$, false),
  (2, $$Both in Infrastructure, because an interface has to sit next to the class that implements it$$, false),
  (3, $$Both in the UI project, because that is where the services are registered$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'entity-or-value-object', 'easy',
         $$In domain-driven design, what separates an entity from a value object?$$,
         $$An entity, such as a customer, stays the same one while its attributes change, because it is tracked by identity. A value object, such as an amount of money, has no identity and is defined entirely by its values.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/implement-value-objects',
         ARRAY['ddd', 'value-objects', 'entities']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An entity is stored in the database, while a value object exists only in memory during a request$$, false),
  (1, $$An entity holds only data, while a value object holds only behaviour$$, false),
  (2, $$An entity has a lasting identity, while a value object is defined by its values$$, true),
  (3, $$An entity is a class, while a value object has to be a struct$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monolith-first', 'easy',
         $$What does Martin Fowler's article "Monolith First" advise for a new application, even one likely to suit microservices later?$$,
         $$Good service boundaries are hard to know at the start, and moving functionality between services is much harder than inside a monolith. Starting with one application lets you learn the boundaries without paying the extra cost of distribution. Fowler calls advice on this topic tentative, and he also describes the case for starting with microservices.$$,
         'https://martinfowler.com/bliki/MonolithFirst.html',
         ARRAY['microservices', 'monolith']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Start with one microservice for each database table, and merge the ones that turn out too small$$, false),
  (1, $$Build one application first, and split services out when the need and the boundaries are clear$$, true),
  (2, $$Build the monolith and the microservices side by side, and keep the one that performs better$$, false),
  (3, $$Start with microservices that share a database, and give each its own database later$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'yagni-speculative-plugin', 'easy',
         $$A developer wants to add a plug-in system now, because the application might need plug-ins next year. Which argument does the YAGNI principle make?$$,
         $$A feature built on a guess costs time to build now, delays other work and makes the code harder to change in the meantime. The guess may also turn out to be wrong. Keeping the code easy to change is the better preparation.$$,
         'https://martinfowler.com/bliki/Yagni.html',
         ARRAY['yagni', 'simplicity']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Build it now, because adding a feature later always costs more than adding it early$$, false),
  (1, $$Build only its interfaces now, because interfaces cost nothing to maintain$$, false),
  (2, $$Leave it out, and also skip refactoring, because both are work for an unknown future$$, false),
  (3, $$Leave it out until it is needed, because the guess may be wrong$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lsp-override-throws-new-exception', 'medium',
         $$`ReadOnlyStore` derives from `FileStore` and overrides `Save` to throw `NotSupportedException`. Code that takes a `FileStore` and calls `Save` now fails for some objects. Which principle does this break?$$,
         $$The Liskov substitution principle says that an inheritor must work wherever its base class is expected, which includes not throwing new kinds of exception. A read-only store cannot keep the promise that `Save` makes, so it should not derive from that class.$$,
         'https://learn.microsoft.com/en-us/archive/msdn-magazine/2014/may/csharp-best-practices-dangers-of-violating-solid-principles-in-csharp#the-liskov-substitution-principle',
         ARRAY['solid', 'liskov-substitution', 'inheritance']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Open/closed, because `FileStore` had to be modified to add the read-only case$$, false),
  (1, $$Single responsibility, because `ReadOnlyStore` both reads files and throws exceptions$$, false),
  (2, $$Dependency inversion, because the calling code depends on an abstraction$$, false),
  (3, $$Liskov substitution, because a derived object cannot stand in for its base class$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dependency-inversion-vs-injection', 'medium',
         $$How do the dependency inversion principle and dependency injection relate?$$,
         $$Inversion is about the direction of dependencies: business code and infrastructure both depend on an abstraction. Injection is a way to supply the implementation at run time. You can inject a concrete class without inverting anything.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/microservice-application-layer-web-api-design#use-solid-principles-and-dependency-injection',
         ARRAY['solid', 'dependency-inversion', 'dependency-injection']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are two names for the same idea, one from SOLID and one from ASP.NET Core$$, false),
  (1, $$Inversion is what the container does at run time, and injection is what the compiler does when it builds$$, false),
  (2, $$Inversion is a rule about depending on abstractions, and injection is a technique for applying it$$, true),
  (3, $$Inversion means that a class creates its own dependencies, and injection means that a factory does$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'service-locator-hidden-dependencies', 'medium',
         $$A class takes an `IServiceProvider` and calls `GetRequiredService<T>()` inside its methods. Why is this service locator pattern usually discouraged when constructor injection would work?$$,
         $$The constructor says only that the class needs a provider, so you must search the code to find the real dependencies. Constructor parameters make them visible and let the container report a missing registration when the object is created. Microsoft's dependency injection guidelines also say to avoid the pattern.$$,
         'https://martinfowler.com/articles/injection.html#ServiceLocatorVsDependencyInjection',
         ARRAY['service-locator', 'dependency-injection']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It creates a second container, so singletons are no longer shared across the application$$, false),
  (1, $$It hides what the class depends on, and a missing service shows up only when that line runs$$, true),
  (2, $$It works only for singletons, so scoped and transient services cannot be resolved with it$$, false),
  (3, $$It resolves every registered service at once, which makes creating the class slow$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decorator-adds-caching', 'medium',
         $$You want to add caching to `IProductRepository` without changing `EfProductRepository` or its callers. What does the decorator pattern look like here?$$,
         $$A decorator implements the same interface as the object it wraps, so callers cannot tell the difference. It adds its own work and passes the rest on, which keeps the caching apart from the data access.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/modern-web-apps-azure/work-with-data-in-asp-net-core-apps#data-caching',
         ARRAY['patterns', 'decorator', 'caching']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `CachedProductRepository` that derives from `EfProductRepository` and hides its methods with `new`$$, false),
  (1, $$A `CachedProductRepository` that implements `IProductRepository` and wraps another `IProductRepository`$$, true),
  (2, $$An `IsCached` flag on `IProductRepository`, which every implementation has to check$$, false),
  (3, $$A static `ProductCache` class, which every caller checks before it uses the repository$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adapter-anti-corruption-layer', 'medium',
         $$Your new order service must call a legacy system with a confusing data model that you cannot change. What does an anti-corruption layer do?$$,
         $$The layer is a facade or adapter that translates between the two models, so the legacy system's names and quirks stay on one side of it. Without it, the new code would slowly take on the old system's design.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/anti-corruption-layer',
         ARRAY['patterns', 'adapter', 'legacy-systems']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It translates between the two models, so that the legacy one does not leak into the new service$$, true),
  (1, $$It copies the legacy tables into the new database, so that both systems share one model$$, false),
  (2, $$It checks and rejects corrupt records, so that only valid rows reach the legacy system$$, false),
  (3, $$It retries failed calls to the legacy system, so that the new service never sees an error$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bounded-context-two-customers', 'medium',
         $$The sales team and the support team both say "customer", but they need different data and rules for it. What does domain-driven design recommend?$$,
         $$A bounded context is an area in which one model and its terms are consistent. A single model of the whole business becomes hard to keep consistent, so each context has its own and the relations between contexts are made explicit.$$,
         'https://martinfowler.com/bliki/BoundedContext.html',
         ARRAY['ddd', 'bounded-contexts']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Build one `Customer` class with every property, and share it between the two teams$$, false),
  (1, $$Create a base `Customer` class in a shared library, and derive one class for each team$$, false),
  (2, $$Give each bounded context its own `Customer` model, and map between them where they meet$$, true),
  (3, $$Let one team rename its concept, so that every term has one meaning in the company$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'aggregate-root-entry-point', 'medium',
         $$`Order` is an aggregate root with a list of `OrderItem` objects, and its total may not exceed a credit limit. How should other code change the quantity of an item?$$,
         $$The root is the only entry point for changes, because it is what keeps the rules of the whole aggregate true. If other code changed an item directly, the total could pass the limit and nothing would check it.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/microservice-domain-model#the-aggregate-root-or-root-entity-pattern',
         ARRAY['ddd', 'aggregates']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By setting `Quantity` on the `OrderItem`, and then calling a validator on the item$$, false),
  (1, $$Through an `OrderItemRepository`, which loads and saves the item on its own$$, false),
  (2, $$Through a method on `Order`, which can check the limit before it changes the item$$, true),
  (3, $$By removing the item with a SQL command, and inserting it with the new quantity$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dbcontext-is-unit-of-work', 'medium',
         $$A team plans to wrap EF Core in its own `UnitOfWork` class. According to Microsoft's microservices guide, what should it know about `DbContext` first?$$,
         $$A `DbContext` tracks the changes and writes them together in `SaveChanges`, which is the unit of work pattern, and its sets act as repositories. An extra layer can still help with testing or decoupling, but it is a choice and not a requirement.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/infrastructure-persistence-layer-implementation-entity-framework-core#using-a-custom-repository-versus-using-ef-dbcontext-directly',
         ARRAY['ef-core', 'unit-of-work', 'repository']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`DbContext` saves each change at once, so a wrapper is needed to group changes together$$, false),
  (1, $$`DbContext` already implements the unit of work pattern, so the wrapper is optional$$, true),
  (2, $$`DbContext` can be used only through repositories, so a wrapper is required in every project$$, false),
  (3, $$`DbContext` is safe to share between threads, so one wrapper can serve the whole application$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'feature-folders-cohesion', 'medium',
         $$An app has the folders `Controllers`, `Services`, `Models` and `Views`, and each small feature means editing files in all of them. What does organising the code by feature change?$$,
         $$Folders named after technical types group files that rarely change together. With a folder for each feature, the files for one change sit side by side, which makes the code more cohesive and easier to navigate.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/modern-web-apps-azure/develop-asp-net-core-mvc-apps#feature-organization',
         ARRAY['vertical-slices', 'cohesion']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each feature becomes its own service, so it can be deployed on its own$$, false),
  (1, $$All the features share one model class, so there is less code to write$$, false),
  (2, $$Each layer gets its own project, so the features can no longer depend on the database$$, false),
  (3, $$Files that change together sit together, so a change stays in one place$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strategy-several-registrations', 'hard',
         $$Three discount strategies are registered one after the other with `AddTransient<IDiscount, ...>()`. `PriceService` takes `IEnumerable<IDiscount>` and `QuoteService` takes a single `IDiscount`. What does the built-in container inject?$$,
         $$The container keeps all registrations of a service type. Asking for `IEnumerable<T>` gives every one of them, in the order of registration, while asking for a single `T` gives the last one. This makes it easy to add a strategy without editing `PriceService`.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection/service-registration',
         ARRAY['patterns', 'strategy', 'dependency-injection']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`PriceService` gets all three, and creating `QuoteService` fails because the choice is ambiguous$$, false),
  (1, $$Both get only the last one, because each registration replaces the previous one$$, false),
  (2, $$`PriceService` gets all three, and `QuoteService` gets the one registered last$$, true),
  (3, $$`PriceService` gets all three, and `QuoteService` gets the one registered first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'read-only-collection-still-mutable', 'hard',
         $$An aggregate has `private readonly List<OrderItem> _items` and `public IReadOnlyCollection<OrderItem> Items => _items;`. How can outside code still add an item without going through the root?$$,
         $$The property returns the same list object under a narrower type, so a cast gives back full access. Returning `_items.AsReadOnly()` gives a wrapper that throws when someone tries to change it.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.list-1.asreadonly',
         ARRAY['ddd', 'aggregates', 'encapsulation']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By calling `Items.Add`, which `IReadOnlyCollection<T>` allows inside one assembly$$, false),
  (1, $$By calling `Items.ToList().Add`, which changes the original list as well$$, false),
  (2, $$By casting `Items` back to `List<OrderItem>`, which `AsReadOnly()` would prevent$$, true),
  (3, $$By assigning a new list to `Items`, because the property has no private setter$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'integration-event-after-commit', 'hard',
         $$A domain event handler publishes an `OrderPlaced` integration event to other services before the order's transaction commits, and the commit then fails. According to Microsoft's guide to domain events, what is the design mistake?$$,
         $$Domain events can be handled inside the transaction, because they roll back with it. An integration event tells other systems about something that has happened, and it cannot be taken back, so it may only leave after the change is safely stored.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/domain-events-design-implementation#domain-events-versus-integration-events',
         ARRAY['ddd', 'domain-events', 'integration-events']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Domain events should never lead to an integration event in another service$$, false),
  (1, $$Integration events should be handled synchronously, inside the same transaction$$, false),
  (2, $$Domain events should be raised only by the other services, after they have replied$$, false),
  (3, $$Integration events should be published only once the change has been persisted$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cqrs-whole-system', 'hard',
         $$A team plans to use CQRS with separate read and write models for its entire system, most of which is simple data entry. What does Martin Fowler's article on CQRS say about this?$$,
         $$Separate models help where the domain is complex or where reads and writes have very different loads. Elsewhere they add complexity for no gain, so the decision belongs to each bounded context and not to the system as a whole.$$,
         'https://martinfowler.com/bliki/CQRS.html',
         ARRAY['cqrs', 'trade-offs']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use it only for the parts that benefit, because elsewhere it adds complexity$$, true),
  (1, $$Use it everywhere, because mixing CQRS and CRUD in one system makes the data inconsistent$$, false),
  (2, $$Use it everywhere, but only with event sourcing, because CQRS cannot work without it$$, false),
  (3, $$Use it only if both models share one class, because separate models are an anti-pattern$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'anaemic-model-crud-service', 'hard',
         $$A small service only stores and returns records. Its entities have properties and no behaviour. How does Microsoft's microservices guide judge this anaemic model?$$,
         $$The guide says that it depends on what you are building. Rich models pay off where business rules are complex and change often, while a simple CRUD service gains little from them. Martin Fowler's own article is more critical of anaemic models.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/microservice-domain-model#rich-domain-model-versus-anemic-domain-model',
         ARRAY['ddd', 'anaemic-model', 'trade-offs']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is always an anti-pattern, and every entity should have at least one method$$, false),
  (1, $$It is good enough here, and becomes a problem when the business rules are complex$$, true),
  (2, $$It is the preferred style everywhere, because behaviour belongs in service classes$$, false),
  (3, $$It is acceptable only if the entities are immutable and compared by value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mediator-pipeline-cross-cutting', 'hard',
         $$An API sends each command to its handler through an in-process mediator. Every command now needs logging and validation. What does Microsoft's microservices guide propose, so that the handlers stay unchanged?$$,
         $$All commands pass through the mediator, so it is one place to add steps that run around every handler. Such behaviours work like decorators: each does its part and then calls the next one, and the handlers keep only the business logic.$$,
         'https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/microservice-application-layer-implementation-web-api#apply-cross-cutting-concerns-when-processing-commands-with-the-behaviors-in-mediatr',
         ARRAY['patterns', 'mediator', 'cross-cutting-concerns']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give every handler a base class that logs and validates in its constructor$$, false),
  (1, $$Add pipeline behaviours to the mediator, which run around each handler$$, true),
  (2, $$Send each command twice, first to a validating handler and then to the real one$$, false),
  (3, $$Put a message broker between the controllers and the handlers, and validate in its queue$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dbcontext-factory-long-lived-scope', 'hard',
         $$In an interactive server-side Blazor app, a scoped `DbContext` can live as long as the user's session. What does registering an `IDbContextFactory<TContext>` with `AddDbContextFactory` let a component do?$$,
         $$A `DbContext` is meant for one short unit of work, but this app's service scope lasts much longer. A factory separates the two lifetimes: the component asks for a context when it needs one, and must dispose it itself.$$,
         'https://learn.microsoft.com/en-us/ef/core/dbcontext-configuration/#use-a-dbcontext-factory',
         ARRAY['patterns', 'factory', 'ef-core']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep one context for the whole session, with its change tracker cleared by the factory$$, false),
  (1, $$Share one context between all users, because the factory makes its calls thread-safe$$, false),
  (2, $$Get the context without disposing of it, because the factory disposes of each context after a query$$, false),
  (3, $$Create a new context for each unit of work, and dispose of it afterwards$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interface-for-every-class', 'hard',
         $$A code base has an interface for every class, such as `IPriceFormatter` for `PriceFormatter`, with the same members and only one implementation. According to Martin Fowler's note on role interfaces, when is an interface worth having?$$,
         $$Fowler's view is that you should use an interface when you really need to substitute implementations. One that merely repeats a class's public members must be kept in step with it and adds little. Test doubles can be such a need, so this is a judgement and not a ban.$$,
         'https://martinfowler.com/bliki/RoleInterface.html',
         ARRAY['interfaces', 'abstraction', 'trade-offs']
  FROM topics WHERE slug = 'dotnet-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When you really need to substitute one implementation for another$$, true),
  (1, $$When a class has more than one public method, so that callers see a summary$$, false),
  (2, $$When a class is registered in a container, because containers accept only interfaces$$, false),
  (3, $$When a class is public, because public classes should not be used directly$$, false)
) AS v(position, text, is_correct);
