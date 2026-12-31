INSERT INTO topics (slug, title, field, category, description)
VALUES ('dotnet-testing', $$Testing .NET code$$, '.NET and C#', 'Design and testing', $$Unit, integration and end-to-end tests, xUnit facts, theories, fixtures and parallelism, test doubles and over-mocking, testing time, async code and exceptions, WebApplicationFactory, real databases in tests, snapshot tests, code coverage, flaky tests and micro-benchmarks with BenchmarkDotNet.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xunit-fact-and-theory-count', 'easy',
         $$An xUnit test class has one `[Fact]` method and one `[Theory]` method with three `[InlineData]` attributes. How many tests does a run report?$$,
         $$A fact is a single test, while a theory runs once for each set of data and each run counts as its own test. That gives 1 + 3 = 4, and a failing data set is reported with its parameter values.$$,
         'https://xunit.net/docs/getting-started/v3/getting-started#write-your-first-theory',
         ARRAY['xunit', 'theories']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2, because each test method counts once however much data it has$$, false),
  (1, $$4, because each data set of the theory is a separate test$$, true),
  (2, $$3, because a `[Fact]` is a setup method and is not counted as a test$$, false),
  (3, $$1, because all the test methods in a class are reported together$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unit-test-many-edge-cases', 'easy',
         $$A discount calculation is pure C# with a dozen edge cases. According to the test pyramid, where should most of those cases be tested?$$,
         $$Unit tests are fast and precise, so they are the place to cover many combinations. Higher-level tests are slower and more brittle, so a few of them check that the parts work together instead of repeating every edge case.$$,
         'https://martinfowler.com/articles/practical-test-pyramid.html#TheTestPyramid',
         ARRAY['test-levels', 'unit-tests']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In unit tests that call the calculation directly$$, true),
  (1, $$In end-to-end tests that enter each case in the browser$$, false),
  (2, $$In integration tests that send each case through the API and the database$$, false),
  (3, $$In manual checks before each release, because rounding is hard to automate$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'arrange-act-assert-order', 'easy',
         $$What belongs in the Act step of a test written in the Arrange-Act-Assert style?$$,
         $$Arrange creates and configures what the test needs, Act performs the one operation under test, and Assert checks the outcome. Keeping them apart makes it obvious what is being tested and what is merely setup.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/testing/unit-testing-best-practices#arrange-your-tests',
         ARRAY['test-structure', 'readability']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The creation of the objects and test data that the call needs$$, false),
  (1, $$The comparison of the result with the expected value$$, false),
  (2, $$The call to the behaviour being tested$$, true),
  (3, $$The cleanup of anything that the test created$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'test-name-three-parts', 'easy',
         $$Microsoft's unit testing guidance recommends test names with three parts. Which name follows it?$$,
         $$The guidance is to state the method being tested, the scenario and the expected behaviour. When such a test fails, its name alone tells you what broke, without reading the code.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/testing/unit-testing-best-practices#follow-test-naming-standards',
         ARRAY['naming', 'readability']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Test_Add_1`$$, false),
  (1, $$`AddTest`$$, false),
  (2, $$`Add_SingleNumber_ReturnsSameNumber`$$, true),
  (3, $$`Should_Work_Correctly_When_Called`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xunit-new-instance-per-test', 'easy',
         $$An xUnit class has a field `private int _count = 0;` and two `[Fact]` methods. Each does `_count++; Assert.Equal(1, _count);`. What happens when both run?$$,
         $$xUnit creates a new instance of the test class for every test, so each test starts with its own `_count` of 0. State shared on purpose has to go into a fixture or a static member.$$,
         'https://xunit.net/docs/shared-context#constructor',
         ARRAY['xunit', 'test-lifetime', 'isolation']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both pass, because each test gets a new instance of the class$$, true),
  (1, $$The first passes and the second fails, because `_count` is 2 by then$$, false),
  (2, $$Both fail, because fields are not initialized in test classes$$, false),
  (3, $$The result varies, because the two tests increment `_count` at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'coverage-without-assertions', 'easy',
         $$A project reports 100% code coverage. What does that number tell you about its tests?$$,
         $$Coverage records which code was executed, not whether anything was checked, so tests with no assertions can still reach 100%. It is most useful the other way round, for finding code that no test touches.$$,
         'https://martinfowler.com/bliki/TestCoverage.html',
         ARRAY['code-coverage', 'test-quality']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every line was run by some test, though the results may not have been checked$$, true),
  (1, $$Every behaviour has been checked, so a regression would make at least one test fail$$, false),
  (2, $$Every possible input was tried, so the code has no unhandled edge cases$$, false),
  (3, $$Every line has its own unit test, so there is no need for integration tests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'benchmark-release-build', 'easy',
         $$You run a BenchmarkDotNet benchmark from a Debug build, and it reports an error instead of results. Why is a Release build required?$$,
         $$Debug builds are compiled without optimizations and can be many times slower, so their timings say little about production. BenchmarkDotNet refuses to benchmark unoptimized code for that reason.$$,
         'https://benchmarkdotnet.org/articles/overview.html',
         ARRAY['benchmarking', 'benchmarkdotnet']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `[Benchmark]` attribute is stripped from Debug assemblies by the compiler$$, false),
  (1, $$The garbage collector does not run in Debug builds, so memory runs out$$, false),
  (2, $$Unoptimized code gives timings that do not represent the real program$$, true),
  (3, $$Debug builds can only be run from inside an IDE, not from the command line$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'snapshot-test-first-run', 'easy',
         $$You add a snapshot test with the Verify library, and it has no `.verified.` file yet. What happens on the first run?$$,
         $$There is no approved output to compare with, so the test fails and writes a `.received.` file. You review it and accept it as the `.verified.` file, which is committed to source control and compared on later runs.$$,
         'https://github.com/VerifyTests/Verify#initial-verification',
         ARRAY['snapshot-tests', 'verify']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It passes and silently stores the output as the approved snapshot$$, false),
  (1, $$It is skipped until you have written the expected output by hand$$, false),
  (2, $$It fails and writes the received output, for you to review and accept$$, true),
  (3, $$It passes, because with no snapshot there is nothing to compare$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'class-fixture-expensive-setup', 'medium',
         $$All 20 tests in an xUnit class need the same read-only data in a PostgreSQL container, which takes 5 seconds to start. Starting it from the test class constructor makes the class take over 100 seconds. What is the right change?$$,
         $$The constructor runs before every test because each test gets a new class instance. A class fixture is created once before the first test in the class, passed to each instance, and disposed after the last test.$$,
         'https://xunit.net/docs/shared-context#class-fixture',
         ARRAY['xunit', 'fixtures', 'performance']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Move the start into an `InitializeAsync` method, and implement `IAsyncLifetime` on the test class$$, false),
  (1, $$Mark the constructor `static`, and have it start the container for each test method$$, false),
  (2, $$Start the container in a `[Fact]` that is declared first, so that it runs before the others$$, false),
  (3, $$Start the container in a fixture class, and implement `IClassFixture<T>` on the test class$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xunit-parallel-classes-shared-state', 'medium',
         $$Two xUnit test classes both write to the same table. Each passes alone, but they fail randomly when run together. With xUnit's default parallel settings, which change makes it run them one after the other?$$,
         $$By default each class is its own test collection, and different collections run in parallel while tests inside one collection do not. Giving both classes the same `[Collection("...")]` name puts them in one collection.$$,
         'https://xunit.net/docs/running-tests-in-parallel#parallel-mode-collections',
         ARRAY['xunit', 'parallelism', 'flaky-tests']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Put `IClassFixture<DatabaseFixture>` on both classes$$, false),
  (1, $$Move the classes into the same namespace and source file$$, false),
  (2, $$Put `[Collection("Database")]` on both classes$$, true),
  (3, $$Mark the tests in both classes as `async Task` and `await` the writes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fake-versus-stub-versus-mock', 'medium',
         $$In Gerard Meszaros's vocabulary, as described by Martin Fowler, what kind of test double is an `InMemoryOrderRepository` that really stores and finds orders in a dictionary?$$,
         $$A fake has a working implementation that takes a shortcut, such as keeping data in memory. A stub only returns prepared answers, and a mock is set up with expectations about the calls it should receive.$$,
         'https://martinfowler.com/articles/mocksArentStubs.html#TheDifferenceBetweenMocksAndStubs',
         ARRAY['test-doubles', 'fakes']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A fake, because it works but takes a shortcut that rules it out for production$$, true),
  (1, $$A mock, because it stands in for a real dependency during a test$$, false),
  (2, $$A stub, because it returns prepared answers whatever the test did before$$, false),
  (3, $$A dummy, because it is passed to the class under test but never used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'over-specified-mocks-refactoring', 'medium',
         $$A team's tests verify every call that a service makes to its collaborators. After a refactoring that leaves the results unchanged, 40 of them fail. What is the underlying problem?$$,
         $$Tests that verify each interaction are tied to how the result is produced, so they break when the implementation changes even though the behaviour does not. Checking the outcome, and verifying only calls that matter in themselves, such as sending an email, avoids this.$$,
         'https://martinfowler.com/articles/mocksArentStubs.html#CouplingTestsToImplementations',
         ARRAY['test-doubles', 'over-mocking', 'refactoring']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The refactoring was wrong, because a change that breaks tests always changes behaviour$$, false),
  (1, $$The mocks are too loose, so stricter argument matching would have kept the tests green$$, false),
  (2, $$The service has too few tests, so the 40 failures were not balanced by passing ones$$, false),
  (3, $$The tests are coupled to the implementation, and not to the observable behaviour$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'async-lifetime-setup', 'medium',
         $$An xUnit test class must `await` a method that starts a container before each test. The constructor cannot be `async`. What is the supported way to do this?$$,
         $$xUnit calls `InitializeAsync` after creating the test class instance and before running the test, and `DisposeAsync` afterwards. Blocking on the task in the constructor risks deadlocks, and discarding it lets the test start too early.$$,
         'https://xunit.net/docs/shared-context#constructor',
         ARRAY['xunit', 'async', 'test-lifetime']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Call `StartAsync()` in the constructor and discard the returned task$$, false),
  (1, $$Implement `IAsyncLifetime`, and start the container in `InitializeAsync`$$, true),
  (2, $$Add an `async void` method named `Setup`, which xUnit calls by convention$$, false),
  (3, $$Make the constructor `private` and add a static `async` factory method for xUnit to call$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fake-time-provider', 'medium',
         $$`SubscriptionService` compares an expiry date with `DateTime.UtcNow`, and you want to test what happens 30 days later. Which design makes that test fast and reliable?$$,
         $$`TimeProvider` is an abstraction over the clock. Production code receives `TimeProvider.System`, and a test passes a `FakeTimeProvider` and calls `Advance` to move time forward instantly under its own control.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/timeprovider-testing#advance-time',
         ARRAY['timeprovider', 'testability']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep `DateTime.UtcNow`, and use `Thread.Sleep` with a much shorter expiry in the test$$, false),
  (1, $$Keep `DateTime.UtcNow`, and change the build machine's clock during the test run$$, false),
  (2, $$Inject `TimeProvider`, and advance a `FakeTimeProvider` by 30 days in the test$$, true),
  (3, $$Read the time from a public static field, and reset it at the end of each test$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'repository-double-for-queries', 'medium',
         $$A team wants fast unit tests for application logic that uses EF Core queries, with no database at all. The EF Core docs warn against mocking `DbSet<T>` for queries. What do they recommend instead?$$,
         $$A mocked `DbSet<T>` still runs the LINQ query in memory, where it can behave differently from the real database. A repository that returns finished results can be stubbed completely, and its own queries are then tested against the real database system.$$,
         'https://learn.microsoft.com/en-us/ef/core/testing/choosing-a-testing-strategy#repository-pattern',
         ARRAY['ef-core', 'test-doubles', 'repository']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Put the queries in a repository that returns `IQueryable`, and stub it with a list$$, false),
  (1, $$Put the queries in a repository that does not expose `IQueryable`, and stub the repository$$, true),
  (2, $$Mock `SaveChanges` instead, because queries are never sent until it is called$$, false),
  (3, $$Derive a test class from `DbContext`, and override each LINQ operator that is used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'webapplicationfactory-what-it-runs', 'medium',
         $$What does a request sent with the `HttpClient` from `WebApplicationFactory<Program>.CreateClient()` exercise?$$,
         $$The factory starts the real app in memory on a test server, with its own middleware, routing and dependency injection. The client talks to it directly, so no network port or separately running server is involved.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/test/integration-tests#basic-tests-with-the-default-webapplicationfactory',
         ARRAY['integration-tests', 'webapplicationfactory']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the matching controller action, with the middleware and model binding skipped$$, false),
  (1, $$A deployed copy of the app, which must be started before the test run$$, false),
  (2, $$A generated stub of the API that returns default values for each endpoint$$, false),
  (3, $$The app's real middleware, routing and services, hosted in memory by a test server$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'flaky-tests-quarantine', 'medium',
         $$A few tests fail at random, and the team has started to rerun the build until it passes. What does Martin Fowler advise in "Eradicating Non-Determinism in Tests"?$$,
         $$Once people get used to ignoring random failures, they start to ignore real ones too. Quarantine keeps the healthy suite trustworthy, and a limit on the number of quarantined tests or on their time there makes sure they are fixed.$$,
         'https://martinfowler.com/articles/nonDeterminism.html#Quarantine',
         ARRAY['flaky-tests', 'test-suite']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Retry each failing test automatically up to three times, and accept any pass$$, false),
  (1, $$Move them out of the main suite into quarantine, and fix them soon$$, true),
  (2, $$Keep them in the main suite, so that the random failures stay visible to everyone$$, false),
  (3, $$Raise the timeouts of the whole suite, until no test fails for a week$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unawaited-throwsasync', 'hard',
         $$xUnit's analyzer reports an error if a test calls `Assert.ThrowsAsync<T>(...)` without `await`. What could happen if such a test were allowed to run?$$,
         $$`Assert.ThrowsAsync` returns a task, and a failed check is only seen by code that awaits it. Without `await` the result is thrown away, so the test gives a false positive. The test method should return `Task` and `await` the assertion.$$,
         'https://xunit.net/xunit.analyzers/rules/xUnit2021',
         ARRAY['xunit', 'async', 'exceptions']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It could fail although the exception was thrown, because the check runs before the call$$, false),
  (1, $$It could hang, because xUnit waits for each task that a test has created$$, false),
  (2, $$It could run the code under test twice, because the task is started again on return$$, false),
  (3, $$It could pass although no exception was thrown, because nobody observes the failed check$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'substitute-non-virtual-member', 'hard',
         $$With NSubstitute, `var gateway = Substitute.For<PaymentGateway>();` replaces a class whose `public bool Charge(decimal amount)` is not virtual. What happens when the code under test calls `gateway.Charge(10m)`?$$,
         $$NSubstitute generates a subclass and can only intercept members that can be overridden. A non-virtual method is invisible to it, so the real code runs. Substituting an interface avoids the problem.$$,
         'https://nsubstitute.github.io/help/how-nsub-works/#non-virtual-members',
         ARRAY['test-doubles', 'nsubstitute']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The real `Charge` runs, because a non-virtual member cannot be intercepted$$, true),
  (1, $$It returns `false`, the default value for a call that was not configured$$, false),
  (2, $$It throws `NotImplementedException`, because no return value was configured$$, false),
  (3, $$It does not compile, because only interfaces can be passed to `Substitute.For`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'assembly-fixture-parallel-use', 'hard',
         $$In xUnit v3 with the default parallel settings, a team replaces a collection fixture used by ten test classes with an assembly fixture holding the same object. Tests that change the object's state now interfere with each other. Why?$$,
         $$Classes that share a collection fixture are in one test collection, so their tests do not run in parallel. An assembly fixture does not change parallelization, so tests from different classes can use it at the same time and it must be safe for that.$$,
         'https://xunit.net/docs/shared-context#assembly-fixture',
         ARRAY['xunit', 'fixtures', 'parallelism']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An assembly fixture is created again for each class, so the changes are lost between classes$$, false),
  (1, $$An assembly fixture is disposed after the first class finishes, so later classes see a dead object$$, false),
  (2, $$An assembly fixture is shared between test projects, so another project is changing the object$$, false),
  (3, $$An assembly fixture leaves the classes running in parallel, while a shared collection did not$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transaction-rollback-isolation-limit', 'hard',
         $$Database tests stay isolated by starting a transaction and never committing it. This stops working for one method, which opens and commits its own transaction. What do the EF Core docs advise for that method's tests?$$,
         $$Databases generally do not support nested transactions, so a test cannot wrap code that manages its own. Those tests really commit, so the database must be reset to a known state after each one, and they must not run in parallel with each other.$$,
         'https://learn.microsoft.com/en-us/ef/core/testing/testing-with-the-database#tests-which-explicitly-manage-transactions',
         ARRAY['ef-core', 'test-database', 'isolation']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Wrap the method in a second outer transaction, which undoes the inner commit$$, false),
  (1, $$Reset the database after each of them, and do not run them in parallel$$, true),
  (2, $$Remove the transaction from the method, because tests cannot cover a commit$$, false),
  (3, $$Call `ChangeTracker.Clear()` after each test, which reverts what was committed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'change-tracker-clear-in-test', 'hard',
         $$A test saves a `Blog` through a controller, then loads it with the same `DbContext` and checks its properties. The EF Core docs call `context.ChangeTracker.Clear()` between the two steps. What could go wrong without it?$$,
         $$A tracking query returns the instance that the context already tracks for that key. The assertions would then check the object the test created, and not what was written to the database, so a mapping mistake could go unnoticed.$$,
         'https://learn.microsoft.com/en-us/ef/core/testing/testing-with-the-database#tests-which-modify-data',
         ARRAY['ef-core', 'change-tracking', 'test-database']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The query could return the tracked instance, so the test would not check what was stored$$, true),
  (1, $$The query would throw, because a context cannot read a row that it has just written$$, false),
  (2, $$The query would find no row, because tracked inserts are written only on `Dispose`$$, false),
  (3, $$The new row would be committed, so later tests would find a duplicate blog$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'received-minimum-calls', 'hard',
         $$A bug makes `OrderService` send its confirmation email twice. The test ends with `mailer.Received().Send(order);` using NSubstitute. What does the test do, and what would catch the bug?$$,
         $$`Received()` checks that at least one matching call was made, so two calls satisfy it. `Received(1)` requires exactly one matching call and fails when there are too few or too many.$$,
         'https://nsubstitute.github.io/help/received-calls/#check-a-call-was-received-a-specific-number-of-times',
         ARRAY['test-doubles', 'nsubstitute', 'verification']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It fails already, because `Received()` means exactly once$$, false),
  (1, $$It passes, because `Received()` only configures the substitute; `DidNotReceive()` would fail$$, false),
  (2, $$It passes, because void methods are not recorded; `Returns(1)` would fail$$, false),
  (3, $$It passes, because `Received()` means at least once; `Received(1)` would fail$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'blocking-on-async-in-test', 'hard',
         $$Some xUnit tests read `service.LoadAsync().Result`. On a build machine with few cores the test run sometimes hangs. What is the likely reason, and what is the fix?$$,
         $$xUnit runs tests on its own limited pool of threads. A blocked test holds one of them while the async work needs a free thread to continue, and if they are all blocked nothing can proceed. An `async Task` test that awaits gives its thread back.$$,
         'https://xunit.net/xunit.analyzers/rules/xUnit1031',
         ARRAY['xunit', 'async', 'deadlock']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tasks are never started; call `Start()` on each task before reading `Result`$$, false),
  (1, $$Blocked tests use up xUnit's limited threads; make the tests `async Task` and `await` the call$$, true),
  (2, $$`Result` swallows exceptions, so failed tests never end; call `Wait()` before reading it$$, false),
  (3, $$The tests run in one collection, so they wait for each other; put each test in its own class$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'benchmark-dead-code-elimination', 'hard',
         $$A BenchmarkDotNet method is `[Benchmark] public void Exp() { Math.Exp(_x); }`, and it reports almost 0 ns. What is the most likely explanation and fix?$$,
         $$The JIT compiler can remove a calculation whose result is never used, which leaves an empty method to measure. Returning the value from the benchmark method makes the result count as used.$$,
         'https://benchmarkdotnet.org/articles/guides/good-practices.html#avoid-dead-code-elimination',
         ARRAY['benchmarking', 'jit']
  FROM topics WHERE slug = 'dotnet-testing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The method is too fast for the timer; add `Thread.Sleep(1)` to the method$$, false),
  (1, $$The first call was cached by the runtime; pass a different random value each time$$, false),
  (2, $$The JIT removed the unused calculation; return the result from the method$$, true),
  (3, $$The benchmark ran without warmup; call the method once in the constructor$$, false)
) AS v(position, text, is_correct);
