INSERT INTO topics (slug, title, description)
VALUES ('dotnet-aspnet-practices', $$.NET: ASP.NET Core, EF Core and practices$$, $$Dependency injection lifetimes and captive dependencies, configuration and options, middleware order, controller validation, HttpClientFactory, async best practices, structured logging, health checks, EF Core tracking, loading, concurrency, DbContext and migrations, integration testing, secrets, error handling, rate limiting, authentication versus authorization and CORS.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'di-scoped-lifetime-per-request', 'easy',
         $$In an ASP.NET Core web app, a service is registered with `AddScoped`. How long does one instance of it live?$$,
         $$A scoped service is created once per client request, shared by everything resolved during that request and disposed when the request ends. A transient service is the one created on every resolution, and a singleton is the one shared by all requests.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection/service-lifetimes#scoped',
         ARRAY['dependency-injection', 'lifetimes']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A new instance each time the service is requested from the container, even several times within one request$$, false),
  (1, $$A single instance shared by every request for the whole lifetime of the application$$, false),
  (2, $$One instance per client request, shared within that request and disposed when it ends$$, true),
  (3, $$One instance per thread-pool thread, reused by every request that thread happens to handle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'config-env-var-overrides-json', 'easy',
         $$With the default configuration providers of `WebApplication.CreateBuilder`, the same key is set in `appsettings.json` and in an environment variable (one not prefixed `ASPNETCORE_` or `DOTNET_`). Which value does the app read?$$,
         $$If several providers set a key, the value from the provider added last wins, and the default order puts environment variables above `appsettings.json`. Command-line arguments sit above both, and nothing fails on duplicate keys.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/configuration/',
         ARRAY['configuration', 'providers']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The environment variable value, because it has higher priority than the settings file$$, true),
  (1, $$The `appsettings.json` value, because files are the primary source and environment variables only fill in keys the file does not define$$, false),
  (2, $$Startup fails with a duplicate key error until one of the two sources is removed$$, false),
  (3, $$Whichever source was modified most recently on the machine$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exception-handler-early', 'easy',
         $$Where in the ASP.NET Core request pipeline should exception-handling middleware such as `UseExceptionHandler` be registered?$$,
         $$Middleware runs in registration order, and a component can only catch exceptions thrown by components that run after it. Placing the exception handler early lets it cover the rest of the pipeline; placed late it would miss most of it.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/middleware/',
         ARRAY['middleware', 'error-handling']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At the very end, after the endpoints are mapped, so that it sees the final outcome of every request$$, false),
  (1, $$Immediately before the endpoint, so that it wraps only the handler code and nothing else$$, false),
  (2, $$Anywhere, because exception handling is attached to the host and not to the pipeline order$$, false),
  (3, $$Early in the pipeline, so exceptions from the later middleware are caught$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'async-await-not-result', 'easy',
         $$A controller action must call an asynchronous data access API such as `ToListAsync`. Which approach does the ASP.NET Core best-practices guidance recommend?$$,
         $$Make the action `async` and `await` the call, so the whole call stack stays asynchronous and the thread returns to the pool while waiting. `.Result` and `Task.Wait()` block a thread, and many blocked threads cause thread pool starvation.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/best-practices',
         ARRAY['async', 'performance']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Read `.Result` on the returned task so that the action itself can remain a plain synchronous method$$, false),
  (1, $$`await` the call in an `async` action so that the whole call stack stays asynchronous$$, true),
  (2, $$Call `Task.Wait()` on the returned task, which keeps the work off the thread pool and so avoids starving it$$, false),
  (3, $$Wrap the call in `Task.Run(...)` and then block on the outer task with `.Result` to get the data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ef-asnotracking-read-only', 'easy',
         $$An endpoint only reads rows from the database to return them as JSON and never saves changes to those entities. Which EF Core feature avoids the change-tracking overhead for such a query?$$,
         $$No-tracking queries (`AsNoTracking`) are meant for read-only results and are generally quicker because EF Core does not set up change tracking information. `Include` only loads related data and `AsSplitQuery` only changes how the SQL is issued.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/tracking',
         ARRAY['ef-core', 'change-tracking', 'performance']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Include(...)`$$, false),
  (1, $$`AsNoTracking()`$$, true),
  (2, $$`AsSplitQuery()`$$, false),
  (3, $$`IgnoreQueryFilters()`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'authn-vs-authz', 'easy',
         $$Which statement correctly distinguishes authentication from authorization in ASP.NET Core?$$,
         $$Authentication establishes who the user is, while authorization decides what that user may do, and authorization relies on an authentication mechanism. Configuring authentication alone does not restrict access to any endpoint.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authorization/introduction',
         ARRAY['security', 'authentication', 'authorization']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Authentication verifies who the user is, while authorization determines what that user is allowed to do$$, true),
  (1, $$Authentication determines what a user is allowed to do, while authorization is the step that verifies who the user is$$, false),
  (2, $$They are two names for the same step, so configuring authentication also restricts access to every endpoint automatically$$, false),
  (3, $$Authentication is used only with cookies and authorization only with bearer tokens$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'log-message-templates', 'easy',
         $$Which log call follows structured logging practice for including an order id in a message?$$,
         $$A message template with a named placeholder passes the value to the logging system as a separate argument, so providers can store it as a field. String interpolation, concatenation and `string.Format` bake the value into one text and cost performance.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/logging/overview',
         ARRAY['logging', 'ilogger', 'structured-logging']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`logger.LogInformation($"Processing order {orderId}")`$$, false),
  (1, $$`logger.LogInformation("Processing order " + orderId)`$$, false),
  (2, $$`logger.LogInformation(string.Format("Processing order {0}", orderId))`$$, false),
  (3, $$`logger.LogInformation("Processing order {OrderId}", orderId)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'developer-exception-page-dev-only', 'easy',
         $$In which environment should the Developer Exception Page be enabled, and why?$$,
         $$It should be enabled only in Development, because detailed exception information must not be shared publicly when the app runs in production. HTTPS or short caching does not make exposing those details safe.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/error-handling',
         ARRAY['error-handling', 'security', 'environments']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Production, so that operators and support staff can diagnose failures directly from the browser$$, false),
  (1, $$Every environment, as long as the site uses HTTPS to protect the exception details while in transit$$, false),
  (2, $$Only Development, because it exposes detailed exception information that should not be shown publicly$$, true),
  (3, $$Staging and Production, provided the error response is cached only for a short time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apicontroller-automatic-400', 'medium',
         $$A controller class is decorated with `[ApiController]`. A request body fails its DataAnnotations validation. What happens by default?$$,
         $$The attribute makes model validation errors automatically trigger an HTTP 400 response (a `ValidationProblemDetails` body), so a manual `ModelState.IsValid` check in the action is unnecessary. The default status is 400, not 422 or 500.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/web-api/',
         ARRAY['controllers', 'validation', 'web-api']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An HTTP 400 response with validation problem details is returned automatically, so no manual `ModelState.IsValid` check is needed$$, true),
  (1, $$The action runs with the invalid model and must check `ModelState.IsValid` itself, otherwise the bad data is processed$$, false),
  (2, $$The framework returns HTTP 422 Unprocessable Entity listing the validation errors$$, false),
  (3, $$An unhandled exception is thrown and the client receives HTTP 500$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'captive-dependency-singleton-scoped', 'medium',
         $$A singleton service declares a scoped service as a constructor dependency. What is the problem with this registration?$$,
         $$The singleton is created once and holds the scoped instance for its own, longer lifetime, so the scoped service effectively becomes a singleton and can carry stale state across requests. This is a runtime misconfiguration called a captive dependency, which scope validation can detect.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection/guidelines',
         ARRAY['dependency-injection', 'lifetimes', 'captive-dependency']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The container supplies a fresh scoped instance on every call into the singleton, so the per-request state is always correct$$, false),
  (1, $$The scoped instance is captured for the singleton's lifetime, so it behaves like a singleton and may keep stale state$$, true),
  (2, $$The application does not compile, because the compiler rejects incompatible lifetimes$$, false),
  (3, $$The scoped service is disposed after the first request, leaving the singleton holding a null reference$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'options-monitor-in-singleton', 'medium',
         $$A singleton service must pick up changed values from `appsettings.json` while the app is running, without a restart. Which options abstraction should it inject?$$,
         $$`IOptionsMonitor<T>` is a singleton that supports change notifications and reloadable configuration, so it can be injected anywhere. `IOptions<T>` does not read configuration after startup, and `IOptionsSnapshot<T>` is scoped and cannot be injected into a singleton.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/options',
         ARRAY['configuration', 'options-pattern']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`IOptions<T>`, which re-reads the configuration source whenever its `Value` property is accessed$$, false),
  (1, $$`IOptionsSnapshot<T>`, which is designed to be injected into singleton services$$, false),
  (2, $$Binding the section once with `GetSection(...).Get<T>()` in the constructor and keeping the result in a field$$, false),
  (3, $$`IOptionsMonitor<T>`, whose `CurrentValue` reflects reloaded configuration$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cors-before-authn-authz', 'medium',
         $$Which ordering of these middleware calls is correct in an ASP.NET Core app that uses CORS, authentication and authorization?$$,
         $$CORS, authentication and authorization middleware must appear in that order, with `UseCors` first. Authorization comes immediately after authentication because it relies on the identity that authentication establishes.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/middleware/',
         ARRAY['middleware', 'cors', 'security']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`UseAuthentication`, then `UseAuthorization`, then `UseCors`$$, false),
  (1, $$`UseAuthorization`, then `UseAuthentication`, then `UseCors`$$, false),
  (2, $$`UseCors`, then `UseAuthentication`, then `UseAuthorization`$$, true),
  (3, $$`UseAuthentication`, then `UseCors`, then `UseAuthorization`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ef-include-n-plus-one', 'medium',
         $$A loop reads `blog.Posts` for each of 100 blogs loaded earlier, and the SQL log shows 101 queries because lazy loading issues one query per blog. Which change addresses the cause?$$,
         $$Eager loading with `Include` loads the related data as part of the initial query, removing the per-row round trips (the N+1 pattern). Indexes, a longer-lived context or sync calls do not reduce the number of queries.$$,
         'https://learn.microsoft.com/en-us/ef/core/performance/efficient-querying#load-related-entities-eagerly-when-possible',
         ARRAY['ef-core', 'n-plus-one', 'eager-loading']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Load the posts in the original query with `Include(b => b.Posts)` (eager loading)$$, true),
  (1, $$Register the `DbContext` as a singleton so the related rows stay cached between requests$$, false),
  (2, $$Add an index on the foreign key column so the 100 lookups collapse into a single query$$, false),
  (3, $$Switch from `ToListAsync` to `ToList` so the queries are batched together$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ef-concurrency-token-exception', 'medium',
         $$Two users load the same row and both save changes. The entity has a rowversion property configured as an EF Core concurrency token. What happens when the second user calls `SaveChanges`?$$,
         $$EF Core uses optimistic concurrency: it takes no locks, and the UPDATE includes the original token value in its WHERE clause. When the row changed in between, no row matches and `SaveChanges` throws `DbUpdateConcurrencyException`, which the application must handle.$$,
         'https://learn.microsoft.com/en-us/ef/core/saving/concurrency',
         ARRAY['ef-core', 'concurrency', 'optimistic-concurrency']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The second save waits on a database lock until the first user's work ends, then overwrites it$$, false),
  (1, $$EF Core merges both sets of changes automatically and saves the combined result$$, false),
  (2, $$The UPDATE matches no row because the token changed, so `SaveChanges` throws `DbUpdateConcurrencyException`$$, true),
  (3, $$The second save succeeds and silently overwrites the first user's changes, since a token only labels the row$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'test-override-services', 'medium',
         $$An integration test uses `WebApplicationFactory<Program>`. How should the test replace a registered service that calls an external email provider with a fake?$$,
         $$The factory bootstraps the real app in a test host, and services can be overridden for a test, for example with `ConfigureTestServices` on the host builder. Changing production code, reflection hacks or calling the real provider are not the intended way.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/test/integration-tests',
         ARRAY['testing', 'integration-tests', 'webapplicationfactory']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Edit `Program.cs` so that the real registration sits inside an `#if TESTING` conditional compilation block$$, false),
  (1, $$Override the registration for the test host, e.g. with `ConfigureTestServices` on the host builder$$, true),
  (2, $$Use reflection to swap the private field inside the real implementation once the app has started$$, false),
  (3, $$It cannot be replaced, so integration tests must always call the real external email service end to end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'user-secrets-unencrypted-dev-only', 'medium',
         $$Which statement about the Secret Manager tool (`dotnet user-secrets`) is correct?$$,
         $$Secret Manager keeps secrets in a JSON file in the user profile, outside the project tree so they are not committed. It does not encrypt them and is for development only; production secrets belong in a controlled store such as Azure Key Vault.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/app-secrets',
         ARRAY['secrets', 'configuration', 'security']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It encrypts secrets at rest, so it is suitable for storing production secrets on a server$$, false),
  (1, $$It writes secrets into `appsettings.Development.json` inside the project so they travel with the code$$, false),
  (2, $$It uploads secrets to Azure Key Vault so that every developer on the team shares them$$, false),
  (3, $$It keeps secrets unencrypted in the user profile, outside the project tree, for development only$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'health-liveness-readiness-split', 'medium',
         $$An app needs a long startup task before it can serve traffic. The orchestrator must not restart it while the task runs, but must not send it requests either. How should its health endpoints be designed?$$,
         $$Liveness only says the process is running, so it should run no dependency checks; readiness reports not ready until startup finishes, using tagged checks. The basic probe is a liveness probe, and a liveness check that fails on dependencies would trigger restarts.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/host-and-deploy/health-checks',
         ARRAY['health-checks', 'readiness', 'liveness']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One endpoint that runs every dependency check, used for both the liveness and the readiness probe$$, false),
  (1, $$A liveness endpoint that runs no dependency checks, plus a readiness endpoint limited to tagged checks$$, true),
  (2, $$Only the basic health probe, since its default response also tells the orchestrator that the app is ready for traffic$$, false),
  (3, $$A liveness endpoint that runs the startup and database checks, and a readiness endpoint that runs none$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'scoped-service-in-middleware', 'hard',
         $$A conventional custom middleware class needs a scoped service, for example a per-request unit of work. Which approach is correct?$$,
         $$Conventional middleware is constructed once, at app startup, so a scoped service taken in its constructor behaves like a singleton (a runtime exception when scope validation is on, as in Development). Inject it into `Invoke`/`InvokeAsync` instead, or use factory-based middleware, which is activated per request.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/middleware/write#per-request-middleware-dependencies',
         ARRAY['middleware', 'dependency-injection', 'lifetimes']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Take it as a parameter of `Invoke` or `InvokeAsync`, or use factory-based middleware$$, true),
  (1, $$Take it in the middleware constructor, because the framework creates the middleware again for every request$$, false),
  (2, $$Register the service as a singleton so that constructor injection into the middleware succeeds$$, false),
  (3, $$Resolve it once from `app.Services` in `Program.cs` and pass that instance to the middleware$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'background-work-service-scope', 'hard',
         $$A controller action starts fire-and-forget background work with `Task.Run`, and that work must save entities through a `DbContext`. What is the correct way to obtain the context?$$,
         $$The injected `DbContext` is scoped to the request and is disposed after it, so capturing it in a closure leads to `ObjectDisposedException`. The work item should inject `IServiceScopeFactory` (a singleton), create its own scope and resolve the context there.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/best-practices',
         ARRAY['dependency-injection', 'background-work', 'ef-core']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Capture the request's injected `DbContext` in the closure, because it stays valid until the background work finishes$$, false),
  (1, $$Capture `HttpContext` in the closure and resolve the context from `HttpContext.RequestServices` later$$, false),
  (2, $$Inject `IServiceScopeFactory`, create a new scope inside the background work and resolve the `DbContext` from it$$, true),
  (3, $$Register the `DbContext` as a singleton so that it outlives the request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'typed-client-in-singleton', 'hard',
         $$A singleton service takes a typed client, registered with `AddHttpClient<TClient>`, in its constructor. What is the documented concern and a remedy?$$,
         $$Typed clients are transient and meant to be short-lived; once created, `IHttpClientFactory` has no control over them. A client captured in a singleton can stop reacting to DNS changes, so inject `IHttpClientFactory` and create clients as needed, or use `SocketsHttpHandler` with `PooledConnectionLifetime`.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/httpclient-factory',
         ARRAY['httpclientfactory', 'dependency-injection', 'lifetimes']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is no concern, because the factory still rotates the handler of a captured client every two minutes$$, false),
  (1, $$Typed clients are registered as scoped, so scope validation always throws and the singleton must become scoped$$, false),
  (2, $$Each call on the captured client opens a new handler, which exhausts sockets, so a static `HttpClient` must be used$$, false),
  (3, $$The captured client may stop reacting to DNS changes; inject `IHttpClientFactory` and create clients when needed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'log-placeholders-positional', 'hard',
         $$Given `string a = "x"; string b = "y";`, what does `logger.LogInformation("Moved {Destination} from {Source}", a, b);` write?$$,
         $$Placeholders in a message template are filled by position, not by name, so the first argument goes to `{Destination}` and the second to `{Source}`. The names only label the values for structured logging providers; a mismatch with variable names is not an error.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/logging/overview',
         ARRAY['logging', 'ilogger', 'structured-logging']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Moved x from y$$, true),
  (1, $$Moved y from x$$, false),
  (2, $$Moved {Destination} from {Source}, because the placeholder names do not match any variables$$, false),
  (3, $$An exception, because the placeholder names do not match the argument variable names$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dbcontext-parallel-operations', 'hard',
         $$A request handler runs two EF Core queries at the same time with `Task.WhenAll`, both on the same injected `DbContext` instance. What does the EF Core documentation say about this?$$,
         $$A `DbContext` is not thread-safe and does not support multiple parallel operations on one instance. Await each async call before using the context again, or use separate `DbContext` instances for work that runs in parallel.$$,
         'https://learn.microsoft.com/en-us/ef/core/dbcontext-configuration/',
         ARRAY['ef-core', 'dbcontext', 'thread-safety']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is fine for read-only queries, because the context uses a pool of connections internally$$, false),
  (1, $$It is unsupported: the context is not thread-safe, so await each call in turn or use separate context instances$$, true),
  (2, $$It is supported as long as the queries use `AsNoTracking()`, since there is then no shared change tracker$$, false),
  (3, $$It is supported for async queries, because each awaited call receives its own copy of the context state$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'migrations-bundle-production', 'hard',
         $$What does the EF Core documentation recommend for applying migrations to a production database in an automated deployment?$$,
         $$Use a migration bundle (or a reviewed SQL script) as a separate deployment step with an identity that may change the schema. Running migrations from every replica's startup, or giving the application schema-owner rights, is discouraged.$$,
         'https://learn.microsoft.com/en-us/ef/core/managing-schemas/migrations/applying',
         ARRAY['ef-core', 'migrations', 'deployment']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Have every application replica call `Database.Migrate()` from its entrypoint on startup$$, false),
  (1, $$Call `Database.EnsureCreated()` at startup so the schema always matches the current model$$, false),
  (2, $$Generate a migration bundle or reviewed SQL script and run it as its own deployment step, using a schema-changing identity$$, true),
  (3, $$Give the application's runtime identity schema-owner rights so that it can migrate itself at startup$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rate-limit-per-instance', 'hard',
         $$An API limits clients to 100 requests per minute with ASP.NET Core's built-in rate limiting middleware, then is scaled out to 4 identical instances behind a load balancer. What is the effective limit?$$,
         $$The middleware keeps its counters in memory in each app instance, so the effective limit is the configured limit multiplied by the number of instances. A single shared limit needs a shared layer such as an API gateway, or a custom limiter with a shared store.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/rate-limit',
         ARRAY['rate-limiting', 'scaling', 'middleware']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Up to 400 per minute, because each instance keeps its own in-memory counters$$, true),
  (1, $$100 per minute, because the instances share their counters through the load balancer$$, false),
  (2, $$25 per minute per instance, because the middleware divides the limit by the instance count$$, false),
  (3, $$100 per minute, because the counters are kept in the distributed cache by default$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cors-not-a-security-boundary', 'hard',
         $$A team adds a restrictive CORS policy to a public API and concludes that only their web front end can now call it. What is wrong with that conclusion?$$,
         $$CORS is a browser mechanism that relaxes the same-origin policy; the browser decides whether the page may read the response, while the server still executes the request. Non-browser clients are unaffected, so access control still needs authentication and authorization.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/cors',
         ARRAY['cors', 'security', 'authentication']
  FROM topics WHERE slug = 'dotnet-aspnet-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing is wrong; the server rejects requests from origins outside the policy with 403, whatever the client$$, false),
  (1, $$CORS applies only to GET requests, so POST requests from other origins are unaffected$$, false),
  (2, $$CORS is enforced by the TLS layer, so it matters only over plain HTTP and not over HTTPS$$, false),
  (3, $$Browsers enforce CORS and the server still runs the request, so clients such as `HttpClient` are unaffected and real access control needs authentication and authorization$$, true)
) AS v(position, text, is_correct);
