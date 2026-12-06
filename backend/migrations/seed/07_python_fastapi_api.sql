INSERT INTO topics (slug, title, description)
VALUES ('python-fastapi-api', $$Python: FastAPI design and error handling$$, $$How to structure a FastAPI service: application factories, lifespan, dependencies and tests, error-to-HTTP mapping, status codes, validation, CORS, sync versus async handlers, streaming and safe error messages.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lifespan-before-after-yield', 'easy',
         $$In a FastAPI `lifespan` async context manager that yields exactly once, when does the code before the `yield` and the code after it run?$$,
         $$The code before `yield` runs once before the app starts receiving requests, and the code after it runs once when the app is shutting down. It is not per-request: it is meant for resources shared by the whole app, such as a connection pool.$$,
         'https://fastapi.tiangolo.com/advanced/events/',
         ARRAY['fastapi', 'lifespan']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Before the `yield` on every incoming request, after the `yield` once that same request has finished$$, false),
  (1, $$Before the `yield` when the module is imported, after the `yield` when the first request arrives$$, false),
  (2, $$Before the `yield` once at startup before requests are handled, after the `yield` once at shutdown$$, true),
  (3, $$Before the `yield` when the first request arrives, after the `yield` when the last request ends$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lifespan-vs-module-level-setup', 'medium',
         $$Why is expensive shared setup (such as loading a model or opening a pool) better placed in a FastAPI `lifespan` handler than at the top level of a module?$$,
         $$Module-level code runs when the module is loaded, whereas lifespan code runs right before the application starts receiving requests and its cleanup runs at shutdown. Putting setup there keeps importing the module cheap.$$,
         'https://fastapi.tiangolo.com/advanced/events/',
         ARRAY['fastapi', 'lifespan', 'testing']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs right before the app takes requests, so just importing the module in a test skips the cost$$, true),
  (1, $$It reruns the setup for every request, so that each single request gets a fresh and isolated resource$$, false),
  (2, $$It lets the setup run in parallel on several threads, which top-level module code never can$$, false),
  (3, $$It makes Python skip the setup entirely when the application runs under a test client$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'testclient-with-runs-lifespan', 'hard',
         $$With FastAPI's `TestClient`, which usage makes the app's `lifespan` startup and shutdown code actually run during a test?$$,
         $$The lifespan only runs when the client is used in a `with` block: startup runs on entering it and shutdown on leaving it. Merely constructing `TestClient(app)` does not run the lifespan, which is why state set up there is still empty outside the block.$$,
         'https://fastapi.tiangolo.com/advanced/testing-events/',
         ARRAY['fastapi', 'lifespan', 'testing']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Create the client with `TestClient(app, lifespan=True)` and call `client.start()` first$$, false),
  (1, $$Create it once with `client = TestClient(app)`, because lifespan always runs on construction$$, false),
  (2, $$Call `app.router.lifespan_context()` manually after sending the first request$$, false),
  (3, $$Use the client as a context manager: `with TestClient(app) as client:`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'annotated-depends-type-alias', 'medium',
         $$A project writes `Db = Annotated[Database, Depends(get_db)]` once and then declares handlers like `def handler(db: Db)`. What does this achieve?$$,
         $$Because `Annotated` values are ordinary Python, they can be stored in a variable (a type alias) and reused. FastAPI still calls the dependency for each request, and editors and tools like mypy still see the real type.$$,
         'https://fastapi.tiangolo.com/tutorial/dependencies/',
         ARRAY['fastapi', 'depends', 'annotated']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It creates one `Database` object at import time that every request shares for the whole life of the process$$, false),
  (1, $$It avoids repeating the `Annotated` declaration and keeps the type information for editors and type checkers$$, true),
  (2, $$It turns off request validation for that parameter, because the declared type is now only an alias$$, false),
  (3, $$It registers `get_db` globally so it runs once at startup instead of per request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dependency-overrides-dict', 'medium',
         $$Which statement about `app.dependency_overrides` in FastAPI is correct?$$,
         $$You put the original dependency function as the key and the substitute as the value, and FastAPI calls the substitute instead. It works wherever the original is used, and setting the attribute back to an empty dict resets it.$$,
         'https://fastapi.tiangolo.com/advanced/testing-dependencies/',
         ARRAY['fastapi', 'testing', 'dependency-injection']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It maps the dependency's URL path to a replacement, and it must be filled before the app object is created$$, false),
  (1, $$It maps a replacement function to the original one, and the replacement must be `async def`$$, false),
  (2, $$It only applies to dependencies used directly in a path operation function, not to router-level ones$$, false),
  (3, $$It is a dict with the original dependency as key and the replacement as value, and `{}` resets it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exception-handler-custom-exception', 'medium',
         $$How do you make a custom exception class, raised anywhere in the code, produce a specific HTTP response in FastAPI?$$,
         $$FastAPI lets you install an exception handler for a class, so when that exception is raised the handler builds the response. Without a registered handler an unknown exception is not turned into a custom response.$$,
         'https://fastapi.tiangolo.com/tutorial/handling-errors/',
         ARRAY['fastapi', 'exceptions', 'exception-handler']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Register `@app.exception_handler(MyError)` with a handler that returns a response with your chosen status$$, true),
  (1, $$Give the exception a `status_code` attribute, and FastAPI reads it automatically with no registration step$$, false),
  (2, $$Return an instance of the exception from the path operation, and FastAPI converts it into a response$$, false),
  (3, $$Catch the exception in a module-level `try`/`except` that wraps the creation of the app object$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raise-httpexception-not-return', 'easy',
         $$A helper function called from a FastAPI path operation discovers that the requested item does not exist. How should it report a 404?$$,
         $$`HTTPException` is a normal Python exception, so you raise it, not return it. Raising it from a helper ends the request immediately and the rest of the path operation does not run.$$,
         'https://fastapi.tiangolo.com/tutorial/handling-errors/',
         ARRAY['fastapi', 'httpexception', 'status-codes']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`return HTTPException(status_code=404, detail="Item not found")`$$, false),
  (1, $$`raise HTTPException(status_code=404, detail="Item not found")`$$, true),
  (2, $$`return 404, "Item not found"` and let the path operation unpack the tuple$$, false),
  (3, $$`print("Item not found")` and let FastAPI notice the message in the logs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'http-422-vs-400', 'medium',
         $$What does the HTTP status `422 Unprocessable Content` indicate, as opposed to a malformed request?$$,
         $$422 means the server understood the content type and the syntax was correct, but it cannot process what the content asks for, for example values that fail validation. Repeating the request without changing it fails the same way.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/422',
         ARRAY['http', 'status-codes', 'validation']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The request body could not be parsed at all by the server, because its syntax was broken or incomplete$$, false),
  (1, $$The server failed unexpectedly while handling the request, and the client may retry the same request later$$, false),
  (2, $$The request was well-formed, but the server cannot process its instructions, and resending it unchanged fails again$$, true),
  (3, $$The resource has been moved, and the client should repeat the request at another address$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'status-code-201-in-decorator', 'easy',
         $$In FastAPI, which declaration makes a POST path operation that creates a record answer with `201 Created`?$$,
         $$`status_code` is a parameter of the decorator method (`post`, `get`, ...), not of the path operation function. 201 is the code commonly used after creating a new record.$$,
         'https://fastapi.tiangolo.com/tutorial/response-status-code/',
         ARRAY['fastapi', 'status-codes', '201']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`def create_item(name: str, status_code=201): ...` under a plain `@app.post("/items/")`$$, false),
  (1, $$`@app.post("/items/", response_code=201)`$$, false),
  (2, $$`@app.post("/items/", status="created")`$$, false),
  (3, $$`@app.post("/items/", status_code=201)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'status-204-no-body', 'easy',
         $$Which status fits a successful `DELETE` where the server has nothing to send back?$$,
         $$204 means the request succeeded and no further information needs to be supplied, so the response must not carry content. 201 is for newly created resources, and 304 belongs to conditional requests for cached content.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/204',
         ARRAY['http', 'status-codes', '204']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`204 No Content`, and the response must not include a body$$, true),
  (1, $$`200 OK`, and the body must then contain a JSON `null`$$, false),
  (2, $$`201 Created`, because the delete request created a deletion record$$, false),
  (3, $$`304 Not Modified`, because the resource no longer changes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'status-202-accepted', 'medium',
         $$An endpoint starts a long-running job in the background and returns immediately, before the job has finished. Which status best describes this?$$,
         $$202 means the request was accepted for processing, but processing has not necessarily been completed or even started, and it may still fail. The other codes all claim the work is done or a resource exists.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/202',
         ARRAY['http', 'status-codes', '202']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`200 OK`, which says that the requested work has already been completed in full$$, false),
  (1, $$`201 Created`, which says that a new resource now exists at the returned location$$, false),
  (2, $$`202 Accepted`, which says it was accepted for processing that may not be complete$$, true),
  (3, $$`204 No Content`, which says the job finished and left nothing to report$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'status-409-conflict', 'medium',
         $$A client asks to start a task that the server does not allow to run twice at the same time, and one is already running. Which status fits best?$$,
         $$409 signals a conflict with the current state of the target resource, such as a server that disallows concurrent runs of the same job. The request itself is well-formed and the method is fine, so 400 and 405 do not describe it.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/409',
         ARRAY['http', 'status-codes', '409']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`400 Bad Request`, because the request syntax of the call was malformed$$, false),
  (1, $$`409 Conflict`, because it clashes with the current state of the resource$$, true),
  (2, $$`404 Not Found`, because the task that is running cannot be located$$, false),
  (3, $$`405 Method Not Allowed`, because POST is never allowed for tasks$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'status-503-service-unavailable', 'medium',
         $$What does `503 Service Unavailable` signal?$$,
         $$503 means the server cannot handle the request right now, commonly due to maintenance or overload, and it can be accompanied by a `Retry-After` header. It describes a temporary state of the server, not a problem with the request.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/503',
         ARRAY['http', 'status-codes', '503']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The server is not ready to handle requests, for example during maintenance or overload, and this is usually temporary$$, true),
  (1, $$The request was malformed, so repeating it without any changes will fail with the same error$$, false),
  (2, $$The resource has been permanently removed from the server and will never come back$$, false),
  (3, $$The client did not send any credentials, so it must authenticate first and try again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'query-numeric-le-limit', 'easy',
         $$How do you cap a FastAPI query parameter `limit: int` so that values above 200 are rejected, while 200 itself is accepted?$$,
         $$`le` means less than or equal, so `le=200` accepts 200 and rejects anything larger. `lt` would reject 200 itself, `ge` sets a lower bound, and `max_length` is a string validation.$$,
         'https://fastapi.tiangolo.com/tutorial/path-params-numeric-validations/',
         ARRAY['fastapi', 'validation', 'query']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`limit: int = Query(50, lt=200)`$$, false),
  (1, $$`limit: int = Query(50, ge=200)`$$, false),
  (2, $$`limit: int = Query(50, le=200)`$$, true),
  (3, $$`limit: int = Query(50, max_length=200)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'response-model-filters-output', 'medium',
         $$A path operation returns an object that contains a plain-text `password`, but declares `response_model=UserOut`, a model without that field. What does the client receive?$$,
         $$FastAPI uses the response model to convert and filter the returned data, so fields not declared in it are left out. That is why separate input and output models stop secrets from being sent to every client.$$,
         'https://fastapi.tiangolo.com/tutorial/response-model/',
         ARRAY['fastapi', 'pydantic', 'response-model', 'security']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The full object including `password`, since `response_model` only changes the API documentation$$, false),
  (1, $$A server error, because the returned object has a field that the response model does not declare$$, false),
  (2, $$The password hashed automatically, because FastAPI recognises the field name$$, false),
  (3, $$Only the fields declared in `UserOut`, because the output is filtered to the response model$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'openapi-url-none-hides-docs', 'medium',
         $$In FastAPI, which setting turns off the OpenAPI schema endpoint and, with it, the documentation UIs that depend on it?$$,
         $$Setting `openapi_url=None` disables the OpenAPI schema completely, and so also the UIs that use it. `docs_url=None` and `redoc_url=None` only disable the Swagger UI and ReDoc pages respectively.$$,
         'https://fastapi.tiangolo.com/tutorial/metadata/',
         ARRAY['fastapi', 'openapi', 'docs']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`redoc_url=None`, which turns off every documentation page$$, false),
  (1, $$`openapi_url=None`$$, true),
  (2, $$`docs_url=None`, which turns off the schema and both UIs at once$$, false),
  (3, $$`title=None`, which makes the schema empty and hides the docs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cors-origin-definition', 'easy',
         $$For CORS, which statement about what counts as an "origin" is correct?$$,
         $$An origin combines protocol, domain and port, so a change in any of them makes it a different origin. That is why a frontend on `http://localhost:8080` calling a backend on `http://localhost` is a cross-origin request.$$,
         'https://fastapi.tiangolo.com/tutorial/cors/',
         ARRAY['cors', 'fastapi', 'browser']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An origin is protocol, domain and port, so `http://localhost` and `https://localhost` differ$$, true),
  (1, $$An origin is only the domain name, so `http://localhost` and `https://localhost:8080` are the same$$, false),
  (2, $$An origin includes the URL path, so `/api` and `/admin` on one host are different origins$$, false),
  (3, $$An origin is the protocol only, so every `https` site is one origin$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cors-middleware-default-methods', 'hard',
         $$A FastAPI app adds `CORSMiddleware` with only `allow_origins` set. What is the default value of the middleware's `allow_methods` option?$$,
         $$The middleware is restrictive by default: `allow_methods` defaults to `['GET']` and `allow_headers` to `[]`. You must explicitly enable other methods, headers or credentials.$$,
         'https://fastapi.tiangolo.com/tutorial/cors/',
         ARRAY['cors', 'fastapi', 'middleware']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`['*']`, which allows every method$$, false),
  (1, $$`['GET', 'POST']`, the methods of simple CORS requests$$, false),
  (2, $$`['GET']`, so other methods must be enabled explicitly$$, true),
  (3, $$`[]`, an empty list that allows no method at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'def-path-operation-threadpool', 'medium',
         $$A FastAPI path operation calls a synchronous library that blocks while waiting for a database. How should it be declared, and why?$$,
         $$A path operation declared with normal `def` is run in an external threadpool that is awaited, so a blocking call does not stall the server. A blocking call inside `async def` runs directly on the event loop and holds up every other request.$$,
         'https://fastapi.tiangolo.com/async/',
         ARRAY['fastapi', 'async', 'threadpool']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$With `async def`, because FastAPI then automatically moves any blocking call to another process$$, false),
  (1, $$With `async def` and no `await`, because that always keeps the event loop free$$, false),
  (2, $$With either, because FastAPI treats `def` and `async def` identically and never uses threads$$, false),
  (3, $$With plain `def`, because FastAPI runs it in an external threadpool, not on the event loop$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'anyio-default-thread-limit', 'hard',
         $$FastAPI runs plain `def` path operations on AnyIO worker threads. What is the default maximum number of such threads, and how can it be changed?$$,
         $$AnyIO's default worker thread limiter has a value of 40, and you can raise or lower it by setting `total_tokens` on the current default limiter. This matters when the threads compete for a smaller resource, such as a fixed-size connection pool.$$,
         'https://anyio.readthedocs.io/en/stable/threads.html',
         ARRAY['anyio', 'threads', 'fastapi']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$10 threads, changed with the `--workers` flag of the ASGI server$$, false),
  (1, $$40 threads, changed via `current_default_thread_limiter().total_tokens`$$, true),
  (2, $$100 threads, changed with the `THREAD_LIMIT` environment variable$$, false),
  (3, $$No limit, because a new thread is spawned for every request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sse-text-event-stream-one-way', 'easy',
         $$Which statement about Server-Sent Events (SSE) is correct?$$,
         $$SSE streams text events with the `text/event-stream` MIME type, each event ended by a blank line, and it is a one-way connection. Bidirectional messaging with an upgraded connection describes WebSockets instead.$$,
         'https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events',
         ARRAY['sse', 'http', 'streaming']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The server responds with `text/event-stream`, and data flows one way, from server to client$$, true),
  (1, $$The client and server exchange messages in both directions over a connection upgraded from HTTP$$, false),
  (2, $$The server sends one JSON array in the body, and the client must poll again for new events$$, false),
  (3, $$The server sends binary frames that the browser must decode with a custom parser$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sse-comment-keepalive', 'hard',
         $$In a server-sent event stream, what is a line whose first character is a colon (`:`) used for?$$,
         $$A colon as the first character makes the line a comment, which is ignored by the client. Servers can send such comments periodically as a keep-alive so idle connections are not closed by timeouts.$$,
         'https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events',
         ARRAY['sse', 'keep-alive', 'streaming']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It ends the stream, so the client closes the connection at once$$, false),
  (1, $$It carries the data payload, in place of the usual `data:` field$$, false),
  (2, $$It sets the id that the client sends back when it reconnects$$, false),
  (3, $$It is a comment the client ignores, often sent periodically to keep the connection alive$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'health-endpoint-unhandled-error', 'hard',
         $$Why should an HTTP liveness endpoint catch failures from an optional dependency (for example a remote service) and report them in its response body instead of letting them propagate?$$,
         $$Kubernetes treats any code from 200 up to but not including 400 as success and any other code as failure, and a failing liveness probe makes the kubelet kill and restart the container. An unhandled exception gives a 500, so a flaky optional dependency could cause needless restarts.$$,
         'https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/',
         ARRAY['health', 'probes', 'kubernetes', 'reliability']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Because a Python exception inside a request handler always terminates the whole server process at once$$, false),
  (1, $$Because HTTP probes only read the response body of the call and ignore the returned status code$$, false),
  (2, $$Because an unhandled exception becomes a 500, which a liveness probe counts as a failure and may restart a healthy container$$, true),
  (3, $$Because health endpoints are exempt from exception handlers, so any errors raised there are silently lost$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'error-messages-no-internal-details', 'medium',
         $$When an unexpected error occurs in a public API, what is the recommended response behaviour?$$,
         $$Error details such as stack traces, versions, file paths or SQL errors help an attacker during reconnaissance. The recommended approach is a generic response to the client, with the real details recorded in the server-side logs.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Error_Handling_Cheat_Sheet.html',
         ARRAY['security', 'errors', 'owasp']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Return the exception message and stack trace so clients can diagnose the problem themselves$$, false),
  (1, $$Return a generic message and log the error details server side$$, true),
  (2, $$Return the exception class name and message, but hide the stack trace$$, false),
  (3, $$Return details only if the error is a database error, because those are the most useful$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raise-from-exc-sets-cause', 'easy',
         $$What does `raise RuntimeError("Failed to open database") from exc` do inside an `except ConnectionError as exc:` block?$$,
         $$The `from` clause sets the given exception as `__cause__` of the new one, and the traceback shows it with "The above exception was the direct cause of the following exception". It is the usual way to translate a low-level error into a higher-level one without losing the original.$$,
         'https://docs.python.org/3/tutorial/errors.html#exception-chaining',
         ARRAY['python', 'exceptions', 'chaining']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It sets `exc` as the new exception's `__cause__`, shown as its direct cause$$, true),
  (1, $$It re-raises the original `ConnectionError` and ignores the `RuntimeError`$$, false),
  (2, $$It swallows `exc`, so no trace of the original error appears in the traceback$$, false),
  (3, $$It converts `exc` into a subclass of `RuntimeError` and then raises that new exception$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raise-from-none-suppresses-context', 'hard',
         $$Inside an `except` block, code runs `raise ValueError("bad time") from None`. What is the effect?$$,
         $$Without `from`, the handled exception is attached implicitly as `__context__` and shown. `from None` explicitly suppresses that automatic chaining, which is useful when the original error is just an implementation detail, such as a parsing error you have turned into a clearer message.$$,
         'https://docs.python.org/3/reference/simple_stmts.html#the-raise-statement',
         ARRAY['python', 'exceptions', 'chaining']
  FROM topics WHERE slug = 'python-fastapi-api'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `ValueError` is discarded, and the original exception simply continues to propagate upward$$, false),
  (1, $$Both exceptions are shown in the traceback, and the original is labelled "direct cause"$$, false),
  (2, $$It is a syntax error, because `from` needs an exception instance after it$$, false),
  (3, $$The `ValueError` propagates, and the handled exception is left out of the traceback$$, true)
) AS v(position, text, is_correct);
