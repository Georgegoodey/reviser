INSERT INTO topics (slug, title, field, category, description)
VALUES ('dotnet-services', $$Caching, resilience and background work$$, '.NET and C#', 'Data and services', $$In-memory, distributed and hybrid caching, cache-aside, expiration and stampede protection, output caching, retries, circuit breakers, timeouts and bulkheads, hosted services and graceful shutdown, message queues, idempotent consumers and the outbox pattern, SignalR scale-out, and traces, metrics and logs.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cache-shared-across-servers', 'easy',
         $$An app runs on three servers behind a load balancer without sticky sessions. Each server caches product prices with `IMemoryCache`, and refreshing a page sometimes flips between an old and a new price. Which change fixes the inconsistency?$$,
         $$`IMemoryCache` lives inside one process, so each server holds its own copy and they expire at different times. A distributed cache such as Redis is shared by all servers, so every request sees the same entry.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/distributed',
         ARRAY['caching', 'distributed-cache', 'scaling']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Register `IMemoryCache` as a singleton, so that the three servers use one instance$$, false),
  (1, $$Move the prices to a distributed cache that all the servers share$$, true),
  (2, $$Raise the expiration time of the entries, so that the copies have longer to converge$$, false),
  (3, $$Call `AddDistributedMemoryCache`, which copies entries between the servers' memory$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cache-aside-update-order', 'easy',
         $$In the cache-aside pattern, as Microsoft's Azure Architecture Center describes it, what should the application do when it updates a record that may be cached?$$,
         $$The data store is the source of truth, so it is written first and the cached copy is then invalidated. The next read misses, loads the fresh record and puts it back in the cache.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/cache-aside#solution',
         ARRAY['caching', 'cache-aside', 'invalidation']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Write to the cache only, and let the cache write the change back to the data store when the entry expires$$, false),
  (1, $$Invalidate the cached item, and write to the data store on the next read$$, false),
  (2, $$Write to the data store, then invalidate the cached item$$, true),
  (3, $$Write to the data store and leave the cached item, which detects the change itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'retry-transient-status-codes', 'easy',
         $$A client calls an HTTP service. Which of these responses is a sensible one to retry after a delay?$$,
         $$A 503 usually means a temporary condition that can clear by itself, so a later attempt may succeed. A 400, 401 or 404 describes a problem with the request itself, and sending the same request again gives the same answer.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/best-practices/transient-faults#check-whether-retrying-suits-the-operation',
         ARRAY['resilience', 'retry', 'http']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`400 Bad Request`$$, false),
  (1, $$`503 Service Unavailable`$$, true),
  (2, $$`401 Unauthorized`$$, false),
  (3, $$`404 Not Found`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'retry-jitter-purpose', 'easy',
         $$A service recovers from a short outage, and hundreds of clients that failed at the same moment retry with the same exponential delays. What does adding jitter to the delays achieve?$$,
         $$Without randomness, clients that failed together also retry together, so each round arrives as a spike on a service that is still recovering. Jitter adds a small random amount to each delay, which spreads the retries out.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/best-practices/transient-faults#determine-an-appropriate-retry-count-and-interval',
         ARRAY['resilience', 'retry', 'jitter']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes each client give up sooner, so that fewer retries are sent in total$$, false),
  (1, $$It guarantees that the first retry of every client succeeds once the service is back up$$, false),
  (2, $$It spreads the clients' retries over time instead of sending them in waves$$, true),
  (3, $$It makes the retried operation idempotent, so that repeating it is harmless$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'circuit-breaker-open-state', 'easy',
         $$What happens to a call made through a circuit breaker while the circuit is open?$$,
         $$An open circuit fails calls straight away without contacting the dependency. That frees the caller from waiting on something likely to fail and gives the dependency room to recover.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/circuit-breaker#solution',
         ARRAY['resilience', 'circuit-breaker']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It fails immediately, without reaching the dependency$$, true),
  (1, $$It is sent to the dependency as normal, and only the failure is counted$$, false),
  (2, $$It waits in a queue until the dependency is healthy, and is then sent$$, false),
  (3, $$It is retried with increasing delays until the dependency answers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'queue-vs-publish-subscribe', 'easy',
         $$An `OrderPlaced` message must be handled by both the billing service and the shipping service, and each needs its own copy. Which messaging arrangement fits?$$,
         $$Publish/subscribe gives every subscription its own copy of each message. On a single queue the two services would be competing consumers, so each message would reach only one of them.$$,
         'https://learn.microsoft.com/en-us/azure/service-bus-messaging/service-bus-queues-topics-subscriptions#choose-between-queues-and-topics',
         ARRAY['messaging', 'publish-subscribe', 'queues']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One queue that both services read from, because every reader of a queue sees every message$$, false),
  (1, $$One queue read only by billing, with shipping polling billing's database$$, false),
  (2, $$A topic, with one subscription for each service$$, true),
  (3, $$A dead-letter queue shared by the two services$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'persistent-job-scheduler', 'easy',
         $$A web app queues "send invoice in 24 hours" work by starting `Task.Delay` in memory. Why would a persistent job library such as Hangfire suit this better?$$,
         $$An in-memory delay disappears with the process, so any deployment or crash in those 24 hours loses the invoice. Hangfire saves jobs in persistent storage, so they survive application restarts.$$,
         'https://docs.hangfire.io/en/latest/',
         ARRAY['background-work', 'scheduling', 'hangfire']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Jobs run on the request thread, so the user sees the result as soon as they finish$$, false),
  (1, $$Jobs are guaranteed to run exactly once, so the handler need not be idempotent$$, false),
  (2, $$Jobs are kept in the server's memory, which makes them faster to schedule$$, false),
  (3, $$Jobs are saved in storage, so they survive a restart or deployment$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dead-letter-queue-purpose', 'easy',
         $$A malformed message makes the consumer throw every time it is delivered. What does a dead-letter queue with a maximum delivery count do about it?$$,
         $$After the configured number of failed deliveries, the broker moves the message to the dead-letter queue. The poison message stops being redelivered forever, and it is kept so that someone can inspect, fix or resubmit it.$$,
         'https://learn.microsoft.com/en-us/azure/service-bus-messaging/service-bus-dead-letter-queues',
         ARRAY['messaging', 'dead-letter', 'poison-message']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sets the message aside for inspection, so that it stops being redelivered$$, true),
  (1, $$Deletes the message permanently, so that the consumer can carry on with the next one$$, false),
  (2, $$Repairs the message body and puts it back at the front of the main queue$$, false),
  (3, $$Pauses the main queue until an operator has fixed the consumer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sliding-expiration-never-expires', 'medium',
         $$A cache entry is stored with `new MemoryCacheEntryOptions { SlidingExpiration = TimeSpan.FromMinutes(5) }`, and it is read about once a minute all day. Users report stale data. What is the best fix?$$,
         $$Every read restarts a sliding window, so an entry that is read often enough never expires. Adding an absolute expiration sets an upper bound on its age, while the sliding window still removes entries nobody uses.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/memory#create-an-instance-of-imemorycache',
         ARRAY['caching', 'expiration', 'sliding-expiration']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Shorten the sliding window to 2 minutes, so that the entry expires between reads$$, false),
  (1, $$Also set an absolute expiration, which limits the entry's total age$$, true),
  (2, $$Set `Priority` to `CacheItemPriority.Low`, so that the entry is refreshed more often$$, false),
  (3, $$Wrap the value in a `Lazy<T>`, so that it is computed again on each read$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'getorcreate-stampede', 'medium',
         $$A popular `IMemoryCache` key expires, and 50 concurrent requests call `cache.GetOrCreateAsync(key, LoadFromDatabaseAsync)`. What can happen, and what avoids it?$$,
         $$`GetOrCreateAsync` on `IMemoryCache` is not atomic, so every request that misses runs the factory. `HybridCache` combines concurrent calls for the same key, so one caller runs the factory and the others wait for its result.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/memory#review-notes-about-in-memory-caching',
         ARRAY['caching', 'cache-stampede', 'hybridcache']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The factory can run up to 50 times; `HybridCache` would let one caller run it while the rest wait$$, true),
  (1, $$The factory runs once, because `GetOrCreateAsync` locks the key; nothing needs changing$$, false),
  (2, $$49 requests receive `null`; a longer expiration time would avoid it$$, false),
  (3, $$49 requests throw because the key is locked; retrying them with a short delay would avoid it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'output-vs-response-caching', 'medium',
         $$Browsers send `Cache-Control: max-age=0` when users refresh, and an ASP.NET Core app using response caching middleware regenerates the page each time. Why would output caching behave differently?$$,
         $$Response caching follows HTTP caching rules, so a request header from the client can bypass the cached copy. With output caching the server's own configuration decides what is cached, and clients do not override it.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/overview#output-caching',
         ARRAY['caching', 'output-caching', 'http']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stores the page in the browser instead of on the server, so refreshing sends no request$$, false),
  (1, $$It removes the `Cache-Control` header from every request before the routing middleware runs$$, false),
  (2, $$Its behaviour is configured on the server, so the request header does not override it$$, true),
  (3, $$It ignores expiration times, so a cached page is served until the app restarts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'retry-post-duplicates', 'medium',
         $$A typed client that creates orders with `POST` is given `AddStandardResilienceHandler()`. Customers occasionally get two identical orders. What is the most likely cause?$$,
         $$By default the standard handler retries every HTTP method. If the server creates the order but the response is lost or too slow, the retry creates a second one. Disable retries for unsafe methods with `DisableForUnsafeHttpMethods`, or make the endpoint idempotent.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/resilience/http-resilience#disable-retries-for-a-given-list-of-http-methods',
         ARRAY['resilience', 'retry', 'idempotency']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The handler sends every request twice in parallel and keeps the faster of the two responses$$, false),
  (1, $$The handler retried a `POST` that the server had already processed$$, true),
  (2, $$The circuit breaker replayed the requests that it rejected while it was open$$, false),
  (3, $$The handler's rate limiter queued the request and released it twice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bulkhead-isolates-dependency', 'medium',
         $$A service calls a payment API and a recommendations API. When recommendations become very slow, checkout stops working too, because every available connection is stuck waiting on them. Which pattern addresses this directly?$$,
         $$The bulkhead pattern gives each dependency its own limited pool of resources. A slow recommendations API can then use up only its own share, and calls to the payment API carry on.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/bulkhead#solution',
         ARRAY['resilience', 'bulkhead', 'isolation']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Retry with exponential backoff: repeat each slow recommendations call until it is fast$$, false),
  (1, $$Cache-aside: store payment results, so that checkout does not need the payment API$$, false),
  (2, $$Publish/subscribe: broadcast each checkout to both APIs and use whichever replies$$, false),
  (3, $$Bulkhead: give each dependency its own limited pool of connections or concurrent calls$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hosted-service-scoped-dependency', 'medium',
         $$A `BackgroundService` takes a scoped `AppDbContext` in its constructor. In Development the app fails at startup with "Cannot consume scoped service 'AppDbContext' from singleton 'IHostedService'". What is the right fix?$$,
         $$`AddHostedService` registers the service as a singleton, and no scope is created for it. It should create a scope for each unit of work and resolve the `DbContext` from that scope, which also disposes the context afterwards.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/scoped-service',
         ARRAY['background-work', 'dependency-injection', 'lifetimes']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Register `AppDbContext` as a singleton, so that its lifetime matches the hosted service$$, false),
  (1, $$Register the hosted service with `AddScoped`, so that the host starts one per request$$, false),
  (2, $$Turn off scope validation, so that the container supplies a fresh context on every use$$, false),
  (3, $$Inject `IServiceScopeFactory`, and create a scope for each unit of work$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'outbox-dual-write', 'medium',
         $$An order service saves an order with `SaveChangesAsync` and then publishes `OrderCreated` to a broker. Sometimes the order exists but no event was ever sent. How does the transactional outbox pattern solve this?$$,
         $$The database commit and the publish are two separate writes, and a crash or broker outage between them loses the event. The outbox stores the event in the same transaction as the order, and a separate worker publishes stored events until they succeed.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/databases/guide/transactional-out-box-cosmos#solution',
         ARRAY['messaging', 'outbox', 'consistency']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The event is saved in the same database transaction as the order, and a worker publishes it later$$, true),
  (1, $$The event is published first, and the order is saved only after every consumer has confirmed it$$, false),
  (2, $$The publish call is wrapped in a retry policy, so that it always succeeds before the request ends$$, false),
  (3, $$The broker writes the order to the database itself, so that the service performs only one write$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'acknowledge-after-processing', 'medium',
         $$A RabbitMQ consumer uses `autoAck: true` and does slow work for each message. When a consumer process is killed, the messages it was working on are lost. What should change?$$,
         $$With automatic acknowledgement the broker treats a message as done as soon as it is delivered. If the consumer acknowledges only after finishing the work, an unacknowledged message is requeued and redelivered when the consumer dies.$$,
         'https://www.rabbitmq.com/tutorials/tutorial-two-dotnet#message-acknowledgment',
         ARRAY['messaging', 'acknowledgement', 'rabbitmq']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Turn off `autoAck`, and acknowledge each message once its work is finished$$, true),
  (1, $$Turn off `autoAck`, and acknowledge each message on arrival, before starting the work$$, false),
  (2, $$Keep `autoAck: true`, and declare the queue as durable so that delivered messages are kept$$, false),
  (3, $$Keep `autoAck: true`, and add a second consumer so that both receive every message$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trace-context-propagation', 'medium',
         $$Service A handles a request and calls service B with `HttpClient`. How does distributed tracing show the work of both services as a single trace?$$,
         $$The caller sends its trace ID and current span ID in the W3C `traceparent` header. Service B continues that trace by creating its spans with the same trace ID and the caller's span as parent, and ASP.NET Core and `HttpClient` do this automatically.$$,
         'https://opentelemetry.io/docs/concepts/context-propagation/',
         ARRAY['observability', 'tracing', 'opentelemetry']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tracing backend compares the clocks of A and B and joins spans that overlap in time$$, false),
  (1, $$A sends the trace ID and its span ID in a request header, and B continues that trace$$, true),
  (2, $$A and B write their spans to one shared log file, and the file order gives the trace$$, false),
  (3, $$B creates a new trace ID for the request and returns it to A in the response body$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hybridcache-other-servers-stale', 'hard',
         $$Two servers use `HybridCache` with Redis as the secondary cache. Server 1 updates a product and calls `RemoveAsync` for its key. What can server 2 still return for that key?$$,
         $$`RemoveAsync` clears the entry from the current server's memory and from the secondary store. The in-memory caches of other servers are not affected, so server 2 can keep serving its local copy until it expires. A short `LocalCacheExpiration` limits how long that lasts.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/hybrid#cache-storage',
         ARRAY['caching', 'hybridcache', 'invalidation']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the new value, because Redis tells every server to drop its local copy$$, false),
  (1, $$Only the new value, because each read compares the local copy with Redis first$$, false),
  (2, $$The old value from its own memory, until that local copy expires$$, true),
  (3, $$The old value from Redis, because `RemoveAsync` clears only the memory of server 1$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'memory-cache-size-limit', 'hard',
         $$To cap memory use, a developer sets `SizeLimit = 1000` on the shared cache in `AddMemoryCache`. Afterwards a third-party library that calls `cache.Set(key, value)` on the same `IMemoryCache` starts throwing. Why?$$,
         $$Once `SizeLimit` is set, every entry must specify a size, and adding one without it throws `InvalidOperationException`. Code you do not control may not set sizes, so Microsoft's guidance is to use a separate `MemoryCache` instance for a size-limited cache.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/memory#limit-cache-size-with-setsize-size-and-sizelimit',
         ARRAY['caching', 'imemorycache', 'size-limit']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The limit is 1000 bytes, and the library's values are larger than that, so they are refused$$, false),
  (1, $$`SizeLimit` makes the cache read-only for any code outside the app's own assembly$$, false),
  (2, $$With `SizeLimit` set, every entry must declare a `Size`, and the library's entries do not$$, true),
  (3, $$The cache reached 1000 entries, and a full cache throws instead of skipping new entries$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'polly-timeout-inside-retry', 'hard',
         $$With Polly v8, a pipeline is built as `.AddTimeout(TimeSpan.FromSeconds(10))`, then `.AddRetry(...)` handling `TimeoutRejectedException`, then `.AddTimeout(TimeSpan.FromSeconds(1))`. What does each timeout limit?$$,
         $$Strategies added first are outermost. The 10 second timeout therefore wraps the retry and covers all the attempts and delays together, while the 1 second timeout sits inside the retry and applies to each attempt.$$,
         'https://www.pollydocs.org/pipelines/#sequence-diagram-for-a-pipeline-with-timeout-retry-and-timeout',
         ARRAY['resilience', 'polly', 'timeout']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$10 seconds for each attempt, and 1 second for the whole operation including retries$$, false),
  (1, $$1 second for each attempt, while the 10 second timeout is replaced by the later one$$, false),
  (2, $$10 seconds for the first attempt, and 1 second for every attempt after it$$, false),
  (3, $$10 seconds for the whole operation including retries, and 1 second for each attempt$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'background-service-ignores-token', 'hard',
         $$A `BackgroundService` runs `while (true) { DoWork(); await Task.Delay(1000); }` and never looks at `stoppingToken`. What happens when the host is asked to shut down?$$,
         $$`StopAsync` signals the token and then waits for `ExecuteAsync` to finish. A loop that ignores the token never finishes, so the host waits for the whole shutdown timeout (30 seconds by default) and then stops ungracefully. Check the token and pass it to `Task.Delay`.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/host/hosted-services#backgroundservice-base-class',
         ARRAY['background-work', 'graceful-shutdown', 'cancellation']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The host aborts the thread at once, and the loop's `finally` blocks run before the process exits$$, false),
  (1, $$The next `Task.Delay` throws `OperationCanceledException`, because the host cancels ambient delays$$, false),
  (2, $$The host waits until the shutdown timeout runs out, and then stops without a clean finish$$, true),
  (3, $$The host keeps running for as long as the loop does, because a hosted service can veto shutdown$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'background-service-unhandled-exception', 'hard',
         $$In a worker app on .NET 6 or later with default options, `ExecuteAsync` of a `BackgroundService` throws an unhandled exception ten minutes after startup. What happens?$$,
         $$Since .NET 6 the default `BackgroundServiceExceptionBehavior` is `StopHost`, so the exception is logged and the whole host stops. Catch and handle errors inside the loop if one failed iteration should not end the process.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/compatibility/core-libraries/6.0/hosting-exception-handling',
         ARRAY['background-work', 'exceptions', 'hosting']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The exception is swallowed silently, and the rest of the app keeps running without that service$$, false),
  (1, $$The host restarts `ExecuteAsync` after a delay, up to three times$$, false),
  (2, $$Only that service stops, and the next call to `StartAsync` rethrows the exception$$, false),
  (3, $$The exception is logged, and the host stops$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'outbox-consumer-idempotent', 'hard',
         $$An outbox worker publishes an event and then crashes before marking the outbox row as processed. After it restarts, what must the rest of the system be ready for?$$,
         $$The row still looks unpublished, so the worker sends the event again. An outbox gives at-least-once delivery, which means consumers must process messages idempotently, for example by recording the IDs they have already handled.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/databases/guide/transactional-out-box-cosmos#error-handling',
         ARRAY['messaging', 'outbox', 'idempotency']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same event being published again, so consumers must handle duplicates safely$$, true),
  (1, $$The event being lost, so consumers must regularly ask the publisher for missing events$$, false),
  (2, $$The original database transaction being rolled back, so the order has to be created again$$, false),
  (3, $$The broker rejecting the event as already sent, so the row stays unprocessed for good$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signalr-redis-sticky-sessions', 'hard',
         $$A SignalR app on two servers sends messages to all clients, but only clients connected to the sending server receive them. The team adds a Redis backplane. With default client settings, what does the load balancer still need?$$,
         $$The backplane forwards messages between the servers, which fixes delivery. The client's negotiation and connection still have to reach the same server, so sticky sessions are required unless every client uses only WebSockets with `SkipNegotiation` enabled.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/signalr/scale#redis-backplane',
         ARRAY['signalr', 'scaling', 'redis']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, because the backplane also moves connections between the servers$$, false),
  (1, $$HTTP response caching, so that both servers replay the same messages$$, false),
  (2, $$A rule that sends all SignalR traffic to one server and keeps the other as a spare$$, false),
  (3, $$Sticky sessions, so that each client's connection stays on one server$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'metric-tag-high-cardinality', 'hard',
         $$A team adds the customer ID as a tag on an `orders_placed` counter created with `System.Diagnostics.Metrics`. The shop has millions of customers. What is the main risk?$$,
         $$Collection tools usually store a separate series for each combination of tag values, so a tag with millions of values can cause dropped data or large bills. Keep metric tags to a small set of values, and put identifiers such as the customer ID in traces or logs.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/diagnostics/metrics-instrumentation#multi-dimensional-metrics',
         ARRAY['observability', 'metrics', 'cardinality']
  FROM topics WHERE slug = 'dotnet-services'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The counter becomes inaccurate, because increments with different tags overwrite each other$$, false),
  (1, $$The number of tag combinations explodes, so the backend drops data or becomes very costly$$, true),
  (2, $$The metric cannot be exported, because tag values are limited to numbers and enums$$, false),
  (3, $$Each new tag value starts a new trace, so request latency rises with every customer$$, false)
) AS v(position, text, is_correct);
