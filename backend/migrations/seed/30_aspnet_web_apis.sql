INSERT INTO topics (slug, title, field, category, description)
VALUES ('aspnet-web-apis', $$ASP.NET Core: web APIs$$, '.NET and C#', 'ASP.NET Core', $$Routing and route constraints, parameter binding, minimal APIs and controllers, route groups, filters and middleware, validation, typed results, status codes, idempotency, problem details, content negotiation, DTOs, pagination, versioning, OpenAPI, JSON options, ETags, response compression and when to use gRPC, GraphQL or SignalR.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'created-201-location-header', 'easy',
         $$A `POST /products` endpoint has just inserted a new product. Which response follows HTTP conventions and tells the client where to find the new resource?$$,
         $$A successful create returns 201 with a `Location` header holding the URI of the new resource. `CreatedAtAction` in controllers and `TypedResults.Created` in minimal APIs both build that response.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/tutorials/first-web-api#examine-the-posttodoitem-create-method',
         ARRAY['status-codes', 'rest']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`200 OK` with the new product's ID in a custom `X-Resource-Id` response header$$, false),
  (1, $$`204 No Content` with the new product serialised in the response body$$, false),
  (2, $$`201 Created` with a `Location` header holding the new product's URI$$, true),
  (3, $$`302 Found` with a `Location` header, so that the client is redirected to the product$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'route-constraint-mismatch-404', 'easy',
         $$An endpoint is mapped with `app.MapGet("/orders/{id:int}", (int id) => GetOrder(id));` and no other route is similar. What does a client get for `GET /orders/abc`?$$,
         $$A route constraint takes part in matching, so a value that fails it means no route matches and the result is 404. This is why the documentation says to use constraints to tell similar routes apart and not to validate input.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/routing#route-constraints',
         ARRAY['routing', 'route-constraints']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`404 Not Found`, because the route does not match$$, true),
  (1, $$`400 Bad Request`, because `abc` cannot be converted to `int`$$, false),
  (2, $$`200 OK`, with `id` set to its default value of `0`$$, false),
  (3, $$`500 Internal Server Error`, because the constraint throws$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'over-posting-input-dto', 'easy',
         $$An action binds the request body straight to the `User` entity, which has an `IsAdmin` property the form never shows. A client adds `"isAdmin": true` to the JSON and becomes an administrator. What is the usual fix?$$,
         $$This is over-posting: every settable property on the bound type is open to the client. A DTO that contains only the permitted fields removes the property from the binding surface.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/tutorials/first-web-api#prevent-over-posting',
         ARRAY['over-posting', 'dto', 'security']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rename `IsAdmin` on the entity to something that a client is unlikely to guess$$, false),
  (1, $$Bind to a DTO that has only the fields clients may set, then map it to the entity$$, true),
  (2, $$Hide the `isAdmin` field in the front end and check it with JavaScript before sending$$, false),
  (3, $$Mark the parameter with `[FromBody]` so that only declared properties are bound$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'simple-type-binds-from-query', 'easy',
         $$In a minimal API, `app.MapGet("/products", (int page, ProductService products) => products.List(page));` has no binding attributes, and `ProductService` is registered in the container. Where does `page` come from?$$,
         $$A simple type whose name is not in the route template is bound from the query string. The service parameter is recognised as a registered service and resolved from dependency injection.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/parameter-binding#binding-precedence',
         ARRAY['minimal-apis', 'parameter-binding']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The JSON request body, as in `{ "page": 2 }`$$, false),
  (1, $$A request header named `page`$$, false),
  (2, $$The dependency injection container, as `ProductService` does$$, false),
  (3, $$The query string, as in `/products?page=2`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'put-idempotent-retry', 'easy',
         $$A client times out waiting for a response and does not know whether the server handled the request. For which request is a plain retry safe, given methods that follow HTTP semantics?$$,
         $$PUT is defined as idempotent, so sending the same full representation twice leaves the resource in the same state. POST gives no such promise, so a repeat may create a second order, payment or email.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/best-practices/api-design#http-request-methods',
         ARRAY['http-methods', 'idempotency']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`POST /orders` with the details of a new order$$, false),
  (1, $$`PUT /customers/5` with the full customer$$, true),
  (2, $$`POST /customers/5/payments` with an amount$$, false),
  (3, $$`POST /emails` with a message to send$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pagination-server-side-cap', 'easy',
         $$`GET /orders` accepts `limit` and `offset` query parameters. A client calls it with `limit=5000000`. What should the API do?$$,
         $$The page size comes from the client, so the server needs its own upper limit to protect memory and the database. It can return at most the maximum or reject the request, as long as the behaviour is documented.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/best-practices/api-design#implement-data-pagination-and-filtering',
         ARRAY['pagination', 'resilience']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Enforce a maximum page size on the server, by capping the value or returning a 400$$, true),
  (1, $$Return all the rows, because the client has explicitly asked for that many of them$$, false),
  (2, $$Ignore `limit` and `offset` and send the complete collection with compression enabled$$, false),
  (3, $$Run the query with the requested limit and rely on the request timeout to stop it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'json-web-defaults-camel-case', 'easy',
         $$An endpoint returns `new Product(1, 9.5m)`, where `record Product(int Id, decimal UnitPrice);`. JSON options are left at the ASP.NET Core defaults. What is the response body?$$,
         $$ASP.NET Core uses the web defaults for `System.Text.Json`, which apply a camel case naming policy. Calling `JsonSerializer.Serialize` yourself without options keeps the C# property names instead.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/serialization/system-text-json/configure-options#web-defaults-for-jsonserializeroptions',
         ARRAY['json', 'serialization']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`{"Id":1,"UnitPrice":9.5}`$$, false),
  (1, $$`{"id":1,"unit_price":9.5}`$$, false),
  (2, $$`{"id":1,"unitPrice":9.5}`$$, true),
  (3, $$`{"id":"1","unitPrice":"9.5"}`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signalr-push-to-browsers', 'easy',
         $$A web app must push each new bid to every browser that is watching an auction as soon as the bid arrives. Which ASP.NET Core technology is designed for this?$$,
         $$SignalR manages the connections, picks a transport such as WebSockets and can broadcast to all clients or to a group. The other options leave you to poll or to build connection handling yourself.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/signalr/introduction',
         ARRAY['signalr', 'real-time']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Output caching with a short expiry on the bids endpoint$$, false),
  (1, $$An `IHostedService` that sends each browser an HTTP request$$, false),
  (2, $$Response compression, so that polling once a second is cheap$$, false),
  (3, $$A SignalR hub that broadcasts to a group of clients$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'missing-required-query-400', 'medium',
         $$`app.MapGet("/products", (int page) => List(page));` returns a 400 in production when a client calls `/products` with no query string. The page number should fall back to 1. What is the simplest fix?$$,
         $$Handler parameters are required unless they are nullable or have a default value. Giving `page` a default makes it optional, and an unparseable value such as `page=x` is still rejected.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/parameter-binding#optional-parameters',
         ARRAY['minimal-apis', 'parameter-binding']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add `[FromQuery]` to the parameter, which makes it optional$$, false),
  (1, $$Change the route to `/products/{page}` so that it is always matched$$, false),
  (2, $$Read `page` inside the handler and replace `0` with `1`$$, false),
  (3, $$Declare the parameter as `int page = 1`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'typedresults-needs-union-type', 'medium',
         $$This handler does not compile: `app.MapGet("/todos/{id}", (int id, Store s) => s.Find(id) is Todo t ? TypedResults.Ok(t) : TypedResults.NotFound());`. Which change fixes it and keeps both response types visible to OpenAPI?$$,
         $$Each `TypedResults` helper returns its own concrete type, so the compiler finds no common type for the two branches. `Results<T1, T2>` is a union with implicit conversions from both, and it carries the metadata for each response.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/responses#typedresults-versus-results',
         ARRAY['minimal-apis', 'typed-results', 'openapi']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Declare the lambda's return type as `object` and cast each of the branches to it$$, false),
  (1, $$Replace both calls with `Results.Ok(t)` and `Results.NotFound()`, which are typed$$, false),
  (2, $$Declare the lambda's return type as `Results<Ok<Todo>, NotFound>`$$, true),
  (3, $$Make the lambda `async`, so that both branches are wrapped in a `Task`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'problem-details-status-code-pages', 'medium',
         $$`builder.Services.AddProblemDetails()` is called, and the pipeline has `UseExceptionHandler()`. Unhandled exceptions now return problem details, but a request for an unknown URL still gets a 404 with an empty body. What is missing?$$,
         $$`AddProblemDetails` only registers the service that writes the payload; middleware has to call it. `UseStatusCodePages` does that for error responses that have no body yet, such as a 404 from routing.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/error-handling-api#problem-details-service',
         ARRAY['problem-details', 'error-handling']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`app.UseStatusCodePages()`$$, true),
  (1, $$`app.UseDeveloperExceptionPage()`, enabled in production$$, false),
  (2, $$`[ApiController]` on each of the minimal API endpoints$$, false),
  (3, $$A `try`/`catch` around `app.Run()` that writes the body$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'accept-xml-no-formatter', 'medium',
         $$A controller API has only the default formatters. A client sends `Accept: application/xml` to an action that returns `ActionResult<Product>`. What happens with the default options?$$,
         $$When no formatter can produce a requested type, MVC falls back to the first formatter that can write the object, so the client gets JSON. Setting `ReturnHttpNotAcceptable` to `true` makes it answer 406 instead, and adding XML formatters gives real support.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/web-api/advanced/formatting#content-negotiation',
         ARRAY['content-negotiation', 'controllers']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gets a `406 Not Acceptable` with an empty body$$, false),
  (1, $$It gets the product as JSON with a 200$$, true),
  (2, $$It gets a `415 Unsupported Media Type` response$$, false),
  (3, $$It gets the product as XML, because MVC converts it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'endpoint-filter-bound-arguments', 'medium',
         $$Five minimal API endpoints take an `OrderRequest`, and you want one reusable piece of code that checks the already bound object and returns a validation problem before the handler runs. Where does it belong?$$,
         $$An endpoint filter wraps the handler and can read the bound values from `context.Arguments` or `GetArgument<T>`. Middleware sees only the raw `HttpContext`, because binding has not happened yet, and MVC action filters do not run for minimal API endpoints.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/min-api-filters#validate-an-object-with-a-filter',
         ARRAY['endpoint-filters', 'validation', 'middleware']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In custom middleware that reads the bound object from `HttpContext.Items`$$, false),
  (1, $$In an MVC `IActionFilter` registered through `AddControllers`$$, false),
  (2, $$In a route constraint that is applied to the `OrderRequest` parameter$$, false),
  (3, $$In an endpoint filter that reads the object from its invocation context$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'versioning-uri-cache-friendly', 'medium',
         $$You must publish a breaking change to a public, heavily cached `GET` API while old clients keep working. Why might you choose `/v2/customers/3` over a custom `Api-Version` request header?$$,
         $$With URI or query string versioning, each URL always identifies the same representation, so ordinary caches work. With a version header, one URL has several representations and caches need extra logic to tell them apart.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/best-practices/api-design#implement-versioning',
         ARRAY['versioning', 'caching']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Custom request headers cannot be read by an ASP.NET Core endpoint or by its filters$$, false),
  (1, $$The version in the path removes the need to keep the old version running$$, false),
  (2, $$Each version has its own URL, so caches and proxies keep them apart$$, true),
  (3, $$HTTP forbids two representations of one resource that differ by a header$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'etag-if-none-match-304', 'medium',
         $$A client cached a response that carried `ETag: "v7"` and now sends `If-None-Match: "v7"`. The resource has not changed, and the server supports cache revalidation. What should come back?$$,
         $$`If-None-Match` asks for the content only if the tag differs. When it still matches, the server answers 304 without a body and the client reuses its copy, which saves bandwidth.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/caching/output#enable-cache-revalidation',
         ARRAY['etag', 'caching']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`304 Not Modified` without a body$$, true),
  (1, $$`200 OK` with the full body and the same `ETag`$$, false),
  (2, $$`412 Precondition Failed` without a body$$, false),
  (3, $$`204 No Content`, telling the client to delete its copy$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apicontroller-two-body-parameters', 'medium',
         $$A controller marked `[ApiController]` has the action `[HttpPost] public IActionResult Create(Product product, Order order)`. Neither type is registered in the container. What is the result?$$,
         $$`[ApiController]` infers `[FromBody]` for complex types, and an action can bind only one parameter from the body, so an exception is thrown. Wrap both in one request type, or bind one of them from another source.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/web-api/#frombody-inference-notes',
         ARRAY['model-binding', 'controllers']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both are filled from one JSON body, by matching property names on each type$$, false),
  (1, $$An exception, because two parameters are inferred as coming from the body$$, true),
  (2, $$`product` is read from the body, and `order` is read from the query string$$, false),
  (3, $$Both parameters are `null`, and the action runs with a 200 response$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'grpc-browser-limitation', 'medium',
         $$A team wants gRPC for its public API, which will be called by internal .NET services and directly by JavaScript in the browser. What should they know first?$$,
         $$Browsers do not expose the control over HTTP/2 that a gRPC client needs. Internal services can use gRPC as it is, while browser callers need gRPC-Web, JSON transcoding or a normal HTTP API.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/grpc/comparison#grpc-weaknesses',
         ARRAY['grpc', 'api-design']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$gRPC services cannot stream, so the internal services would have to poll for updates$$, false),
  (1, $$gRPC sends JSON over HTTP/1.1, so it performs no better than controllers$$, false),
  (2, $$Browsers cannot call gRPC directly and need gRPC-Web or JSON transcoding$$, true),
  (3, $$gRPC clients must be written by hand for each language that calls the service$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'group-filter-execution-order', 'hard',
         $$`outer` is `app.MapGroup("/outer")` and `inner` is `outer.MapGroup("/inner")`. The code adds filter A to `inner` first, then filter B to `outer`, then maps a `GET` on `inner` with its own filter C. In what order do they start for a request to that endpoint?$$,
         $$Filters on an outer group always wrap those on an inner group, and group filters wrap those on the endpoint, whatever order the calls were made in. Registration order matters only between filters on the same group or endpoint.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/minimal-apis/route-handlers#route-groups',
         ARRAY['endpoint-filters', 'route-groups']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$B, A, C$$, true),
  (1, $$A, B, C$$, false),
  (2, $$C, A, B$$, false),
  (3, $$C, B, A$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exception-filter-scope', 'hard',
         $$An MVC API turns all exceptions into JSON errors with a global `IExceptionFilter`. Exceptions thrown by a custom middleware component still reach clients in another format. Why?$$,
         $$MVC filters run inside the endpoint that MVC executes, so they never see exceptions from middleware, routing or model binding. The documentation prefers exception-handling middleware as the general mechanism, with filters for cases that differ by action.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/mvc/controllers/filters#filter-types',
         ARRAY['filters', 'middleware', 'error-handling']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exception filters handle only the exception types that are listed in `[ProducesResponseType]` attributes$$, false),
  (1, $$Global filters are skipped in production unless each controller also declares them as an attribute$$, false),
  (2, $$Exception filters run only for asynchronous code, so the middleware has to be made synchronous$$, false),
  (3, $$Exception filters cover only the MVC action pipeline, so use exception-handling middleware$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'response-compression-https-risk', 'hard',
         $$Response compression middleware is added, but responses over HTTPS are not compressed. A colleague proposes `EnableForHttps = true` for every response, including pages that echo user input next to a secret token. What is the concern?$$,
         $$Compression over HTTPS is off by default because the size of a compressed, encrypted response leaks information. When attacker-controlled input and a secret share a response, attacks such as CRIME and BREACH can recover the secret from the size.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/performance/response-compression#explore-compression-with-https',
         ARRAY['response-compression', 'security']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Compression removes the TLS encryption, so the pages travel as readable text$$, false),
  (1, $$The compressed size can leak the secret, as in the CRIME and BREACH attacks$$, true),
  (2, $$Browsers refuse to decompress `gzip` or `br` content received over HTTPS$$, false),
  (3, $$The middleware would compress the TLS certificate and break the handshake$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'if-match-lost-update', 'hard',
         $$Two people load the same document through `GET`, which returns an `ETag`. Both edit it and send a `PUT`. How can the API use standard HTTP headers to stop the second save from silently overwriting the first?$$,
         $$`If-Match` makes the update conditional on the version that the client read. The first `PUT` changes the tag, so the second one fails its precondition, must not be performed and gets a 412.$$,
         'https://www.rfc-editor.org/rfc/rfc9110#field.if-match',
         ARRAY['etag', 'concurrency', 'http']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Have clients send `If-None-Match` with the tag they read, and answer 304 when the document has changed$$, false),
  (1, $$Have clients send `Cache-Control: no-store` with the `PUT`, so that the server compares both versions$$, false),
  (2, $$Have clients send `If-Match` with the tag they read, and answer 412 if it no longer matches$$, true),
  (3, $$Return a new `ETag` from each `PUT`, which makes browsers reject the older of the two requests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'json-ignore-cycles-output', 'hard',
         $$A `Blog` has a list of `Post` objects, and each `Post` has a `Blog` property that points back to its parent. Serialising a blog throws a `JsonException` about a cycle. What does `ReferenceHandler.IgnoreCycles` do to the output?$$,
         $$`IgnoreCycles` writes `null` where a cycle is found, so the exception goes away but the contract now contains a misleading `null`. Returning a DTO without the back reference usually gives a cleaner response.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/serialization/system-text-json/preserve-references#ignore-circular-references',
         ARRAY['json', 'serialization', 'dto']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each post's `blog` property is left out of the JSON altogether$$, false),
  (1, $$Each post gets an `$id`, and its `blog` property is a `$ref`$$, false),
  (2, $$Each post contains the full blog again, down to the maximum depth$$, false),
  (3, $$Each post's `blog` property is written as `null`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'non-nullable-implicit-required', 'hard',
         $$An `[ApiController]` project has `<Nullable>enable</Nullable>`. The request type has `public string Nickname { get; set; } = null!;` with no validation attributes. A client posts JSON without `nickname`. What happens by default?$$,
         $$With nullable contexts enabled, MVC treats a non-nullable reference property as if it had `[Required]`, so the request fails validation with a 400. Declare the property as `string?` if it really is optional.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/mvc/models/validation#non-nullable-reference-types-and-required-attribute',
         ARRAY['validation', 'nullable-reference-types']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The action runs with `Nickname` set to `null`, because nullable annotations never affect MVC$$, false),
  (1, $$The request is rejected with a 400 that says the `Nickname` field is required$$, true),
  (2, $$The action runs with `Nickname` set to an empty string supplied by the model binder$$, false),
  (3, $$The app fails at startup, because the property has no validation attribute$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'produces-metadata-not-enforced', 'hard',
         $$An endpoint is mapped with `.Produces<Todo>(200)`, but one branch of its handler returns `Results.Conflict()`. The generated OpenAPI document lists only the 200 response. What is true?$$,
         $$`Produces` and `[ProducesResponseType]` only describe the endpoint; they do not check or limit what it returns. Returning `TypedResults` through a `Results<...>` union keeps the document and the code in step, with compile-time checks.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/fundamentals/openapi/include-metadata#describe-response-types',
         ARRAY['openapi', 'minimal-apis']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Clients can still receive the 409, because `Produces` only adds metadata$$, true),
  (1, $$The 409 is turned into a 500, because it is not a declared response$$, false),
  (2, $$The 409 is sent as a 200 with an empty body, to match the metadata$$, false),
  (3, $$The app does not compile until `.Produces(409)` has been added$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'graphql-post-http-caching', 'hard',
         $$A team moves a read-heavy public REST API to GraphQL so that clients can choose their fields. All queries are sent as `POST`. Which benefit of the old `GET` endpoints do they lose unless they do extra work?$$,
         $$`GET` responses are typically cacheable by browsers and CDNs, while `POST` responses usually are not. GraphQL servers can accept queries over `GET`, often with persisted queries to keep URLs short, to win that caching back.$$,
         'https://graphql.org/learn/performance/#get-requests-for-queries',
         ARRAY['graphql', 'caching', 'api-design']
  FROM topics WHERE slug = 'aspnet-web-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The ability to return related resources in one response$$, false),
  (1, $$The ability to send errors to the client along with data$$, false),
  (2, $$Standard HTTP caching of responses by browsers and CDNs$$, true),
  (3, $$Strong typing of the fields in requests and responses$$, false)
) AS v(position, text, is_correct);
