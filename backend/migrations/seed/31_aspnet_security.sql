INSERT INTO topics (slug, title, field, category, description)
VALUES ('aspnet-security', $$ASP.NET Core: authentication, authorisation and security$$, '.NET and C#', 'ASP.NET Core', $$Cookies and bearer tokens, claims, roles, policies and resource-based checks, fallback policy, JWT validation, OpenID Connect and OAuth 2.0 with PKCE, password hashing, CSRF and antiforgery, XSS and output encoding, SQL injection, open redirects, HTTPS and HSTS, cookie flags, data protection keys, production secrets and 401 versus 403.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'valid-token-missing-role-403', 'easy',
         $$An API uses JWT bearer authentication. A caller sends a valid, unexpired token, but the endpoint requires the `Admin` role and the caller does not have it. Which status code should the API return?$$,
         $$403 means that the caller is known but lacks permission, so signing in again will not help. 401 is for a request whose credentials are missing or invalid, for example an expired token or a bad signature.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authentication/configure-jwt-bearer-authentication#403-forbidden',
         ARRAY['authorization', 'status-codes', 'jwt']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`401 Unauthorized`$$, false),
  (1, $$`400 Bad Request`$$, false),
  (2, $$`403 Forbidden`$$, true),
  (3, $$`302 Found` to the login page$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'authorize-roles-comma-list', 'easy',
         $$An action has the attribute `[Authorize(Roles = "Admin,Manager")]`. Who can call it?$$,
         $$A comma separated list in one attribute means any of the roles. To demand several roles at once, apply several `[Authorize]` attributes, because every attribute has to be satisfied.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authorization/roles#role-based-authorization-checks',
         ARRAY['authorization', 'roles']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Users who are in either role$$, true),
  (1, $$Only users who are in both roles$$, false),
  (2, $$Only users in a role literally named `Admin,Manager`$$, false),
  (3, $$Any signed-in user, with the roles recorded for auditing$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'razor-encodes-output', 'easy',
         $$A Razor view contains `<p>@comment</p>`, and `comment` holds `<script>alert(1)</script>` typed by a user. What does the browser do?$$,
         $$Razor HTML encodes values written with `@`, so `<` becomes `&lt;` and the browser shows the characters. Wrapping untrusted input in `HtmlString`, or passing it to `Html.Raw`, switches that protection off.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/cross-site-scripting#explore-html-encoding-with-razor',
         ARRAY['xss', 'razor', 'encoding']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs the script, because Razor writes strings out exactly as they are$$, false),
  (1, $$It shows an empty paragraph, because Razor strips tags out of strings$$, false),
  (2, $$It shows an error page, because Razor rejects strings that contain tags$$, false),
  (3, $$It shows the text `<script>alert(1)</script>` and runs nothing$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fromsqlraw-interpolated-input', 'easy',
         $$`name` comes from a search box. Which EF Core query is open to SQL injection?$$,
         $$Interpolating into `FromSqlRaw` builds the SQL text before EF Core sees it, so the input becomes part of the command. `FromSql` takes the interpolated string apart and sends each value as a `DbParameter`.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/sql-queries#passing-parameters',
         ARRAY['sql-injection', 'ef-core']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`db.Users.FromSql($"SELECT * FROM Users WHERE Name = {name}")`$$, false),
  (1, $$`db.Users.FromSqlRaw($"SELECT * FROM Users WHERE Name = '{name}'")`$$, true),
  (2, $$`db.Users.FromSqlRaw("SELECT * FROM Users WHERE Name = {0}", name)`$$, false),
  (3, $$`db.Users.Where(u => u.Name == name).OrderBy(u => u.Id)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'httponly-session-cookie', 'easy',
         $$What does setting the `HttpOnly` flag on an authentication cookie achieve?$$,
         $$`HttpOnly` stops page scripts from reading the cookie, so a script injected through XSS cannot copy the session. The browser still attaches the cookie to requests, so it does not prevent CSRF, and `Secure` is the flag that restricts it to HTTPS.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html#httponly-attribute',
         ARRAY['cookies', 'xss']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The browser sends the cookie only over HTTPS$$, false),
  (1, $$The browser leaves the cookie out of cross-site requests$$, false),
  (2, $$The cookie's value is encrypted before it is stored$$, false),
  (3, $$JavaScript on the page cannot read the cookie$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'password-hash-slow-salted', 'easy',
         $$A developer wants to store `SHA256(password)` in the users table instead of using the password hasher from ASP.NET Core Identity. What is the main objection?$$,
         $$Password storage needs a deliberately slow algorithm and a unique salt per password. A fast hash lets someone with a stolen table test huge numbers of guesses, and without a salt equal passwords give equal hashes.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html#introduction',
         ARRAY['passwords', 'identity']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$SHA-256 can be reversed with a private key that is published in the .NET source$$, false),
  (1, $$SHA-256 is fast and unsalted here, so stolen hashes are cheap to guess$$, true),
  (2, $$SHA-256 output is too long for a normal database column and may be truncated$$, false),
  (3, $$SHA-256 gives a different result on each machine, so logins would fail after a move$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hsts-browser-behaviour', 'easy',
         $$A production site calls `app.UseHsts()`. A browser has already visited it successfully over HTTPS. What does HSTS change for that browser?$$,
         $$The `Strict-Transport-Security` header tells the browser to use only HTTPS for that domain until `max-age` passes. It needs one successful HTTPS visit first, and clients that are not browsers generally ignore it.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/enforcing-ssl#http-strict-transport-security-hsts-protocol',
         ARRAY['https', 'hsts']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It uses HTTPS for later requests to the site, even if a link says `http://`$$, true),
  (1, $$It encrypts the site's cookies on disk until the browser is next restarted$$, false),
  (2, $$It accepts an expired certificate from the site, as the site is already trusted$$, false),
  (3, $$It asks the server for a new certificate each time that it makes a request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'oidc-adds-authentication', 'easy',
         $$OAuth 2.0 lets an app obtain an access token to call an API. What does OpenID Connect add on top of it?$$,
         $$OAuth 2.0 is about authorisation: access to a resource. OpenID Connect extends it for sign-in, and the ID token gives the client verifiable claims about the user who authenticated.$$,
         'https://learn.microsoft.com/en-us/entra/identity-platform/v2-protocols-oidc',
         ARRAY['openid-connect', 'oauth']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A way to encrypt access tokens so that an API can no longer read their contents$$, false),
  (1, $$A rule that each API must keep its own table of user names and passwords$$, false),
  (2, $$A standard way to sign users in, with an ID token that describes the user$$, true),
  (3, $$A replacement for HTTPS on the connection between the client and the server$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fallback-policy-unmarked-endpoint', 'medium',
         $$A team keeps forgetting `[Authorize]` on new endpoints. They want any endpoint without authorisation metadata to require a signed-in user. Which setting does this?$$,
         $$The fallback policy is used when an endpoint has no authorisation metadata, and it is `null` by default. The default policy applies where a bare `[Authorize]` or `RequireAuthorization()` asks for it. Public endpoints then need `AllowAnonymous`.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authorization/policies#default-and-fallback-policies',
         ARRAY['authorization', 'policies']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`SetDefaultPolicy` with a policy that requires an authenticated user$$, false),
  (1, $$`UseAuthentication()` placed before `UseAuthorization()` in the pipeline$$, false),
  (2, $$`SetFallbackPolicy` with a policy that requires an authenticated user$$, true),
  (3, $$`AddAuthentication()` with a default scheme that is set to cookies$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bearer-header-not-csrf-prone', 'medium',
         $$An API accepts only `Authorization: Bearer` tokens, which its JavaScript client adds to each call. Why is it not exposed to classic CSRF in the way that a cookie-authenticated site is?$$,
         $$CSRF relies on credentials that the browser attaches by itself, as it does with cookies. A bearer token has to be added by the app's own code, which a page on another site cannot do. If the token sits in browser storage, XSS remains a serious risk.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/anti-request-forgery#token-based-authentication',
         ARRAY['csrf', 'jwt', 'cookies']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tokens are encrypted, so a malicious site cannot change the request that carries them$$, false),
  (1, $$The API checks the caller's IP address against the one that is stored in the token$$, false),
  (2, $$JWTs expire, whereas cookies stay valid until the user deletes them by hand$$, false),
  (3, $$The browser never adds the token by itself to a request that another site triggers$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'resource-based-authorization-check', 'medium',
         $$Only the author of a document may edit it. The rule needs the document's `AuthorId`, which is known only after loading it. How should an endpoint enforce this?$$,
         $$Attributes are evaluated before the action loads any data, so they cannot see the document. Resource-based authorisation passes the loaded object to `IAuthorizationService`, where a handler compares it with the user.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authorization/resourcebased#use-imperative-authorization',
         ARRAY['authorization', 'resource-based']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add `[Authorize(Policy = "SameAuthor")]` to the action, since attributes run after the data has loaded$$, false),
  (1, $$Load the document, then call `IAuthorizationService.AuthorizeAsync(user, document, policy)`$$, true),
  (2, $$Add an `Author` role to every user and protect the action with `[Authorize(Roles = "Author")]`$$, false),
  (3, $$Hide the edit button unless the user is the author, and accept any signed-in user on the endpoint$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'open-redirect-local-redirect', 'medium',
         $$After login, an action runs `return Redirect(returnUrl);`, where `returnUrl` comes from the query string. What is the risk, and what fixes it?$$,
         $$An attacker can send a link to your real login page with `returnUrl` pointing at a look-alike site, which then asks for the password again. `LocalRedirect` throws for a non-local URL, and `Url.IsLocalUrl` lets you test it first.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/preventing-open-redirects#localredirect',
         ARRAY['open-redirect', 'security']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An open redirect to a phishing site; use `LocalRedirect(returnUrl)`$$, true),
  (1, $$SQL injection through the URL; pass `returnUrl` as a parameter$$, false),
  (2, $$A redirect loop; use `RedirectPermanent(returnUrl)` in its place$$, false),
  (3, $$Cross-site scripting; HTML encode `returnUrl` before redirecting$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'jwt-audience-not-validated', 'medium',
         $$To silence errors, a developer sets `ValidateAudience = false` on an API's JWT bearer options. The signature, issuer and lifetime are still checked. What can now go wrong?$$,
         $$The `aud` claim names the API that a token was issued for. Without that check, a genuine token meant for a different API from the same issuer is accepted, which is a confused deputy problem.$$,
         'https://learn.microsoft.com/en-us/entra/identity-platform/access-tokens#validate-tokens',
         ARRAY['jwt', 'authentication']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The API accepts tokens that an attacker signed with their own private key$$, false),
  (1, $$The API accepts tokens that the same issuer created for a different API$$, true),
  (2, $$The API accepts tokens long after the expiry time that is written in them$$, false),
  (3, $$The API rejects every token, because `aud` is needed to check the signature$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'id-token-not-for-api-calls', 'medium',
         $$After an OpenID Connect sign-in, a client holds an ID token and an access token. Which should it send to a protected API, and why?$$,
         $$The access token is issued for the API and is what the API checks for authorisation. The ID token is addressed to the client and proves that the user signed in, so it should not be used to call APIs.$$,
         'https://learn.microsoft.com/en-us/entra/identity-platform/id-tokens',
         ARRAY['openid-connect', 'oauth', 'jwt']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The ID token, because only the ID token identifies the user to the API$$, false),
  (1, $$Either one, because both are JWTs that carry the same claims and audience$$, false),
  (2, $$Both, because the API has to compare the two before it can trust the caller$$, false),
  (3, $$The access token, because the ID token is meant for the client itself$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'data-protection-keys-across-nodes', 'medium',
         $$A cookie-authenticated app is scaled from one server to three behind a load balancer. Users now appear to be signed out at random. The code did not change. What is the likely cause?$$,
         $$Authentication cookies are encrypted with the Data Protection key ring, which by default is stored locally on each node. A cookie issued by one node cannot be read by another until all nodes persist their keys to a shared location.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/host-and-deploy/web-farm#data-protection',
         ARRAY['data-protection', 'cookies', 'scaling']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The load balancer strips the `HttpOnly` flag, so browsers throw the cookie away$$, false),
  (1, $$Each server has a different time zone, so the cookies expire when they move$$, false),
  (2, $$Each server has its own Data Protection keys and cannot decrypt the others' cookies$$, true),
  (3, $$Cookie authentication keeps sessions in memory and cannot be used with several servers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'key-vault-managed-identity', 'medium',
         $$An app hosted in Azure reads its production secrets from Azure Key Vault. How should it authenticate to the vault so that no credential has to be stored with the app?$$,
         $$A managed identity gives the app an identity in Microsoft Entra ID that Azure looks after, so nothing secret is in code or configuration. A client secret or certificate only moves the problem, because it has to be stored and rotated too.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/key-vault-configuration#use-managed-identities-for-azure-resources',
         ARRAY['secrets', 'key-vault']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$With a client secret kept in `appsettings.Production.json`$$, false),
  (1, $$With a managed identity that is granted access to the vault$$, true),
  (2, $$With the Secret Manager tool, run on the production server$$, false),
  (3, $$With a vault password compiled into the assembly as a constant$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'samesite-lax-cross-site-post', 'medium',
         $$An authentication cookie is set with `SameSite=Lax`. In which case does the browser still send it on a request that starts from another site?$$,
         $$`Lax` allows the cookie on top-level navigation with a safe method and withholds it from cross-site form posts, images and frames. That also means a `GET` endpoint that changes state is still exposed.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/anti-request-forgery#cookie-based-authentication',
         ARRAY['cookies', 'samesite', 'csrf']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the user follows an ordinary link to your site$$, true),
  (1, $$When the other site submits a form to yours with `POST`$$, false),
  (2, $$When the other site loads your page in an `<iframe>`$$, false),
  (3, $$When the other site uses your URL as an image source$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-handlers-one-requirement', 'hard',
         $$A policy has one requirement, and two handlers are registered for it. The first calls `context.Succeed(requirement)`. The second finds nothing relevant and returns without calling anything. What is the result, and what would change if the second called `context.Fail()`?$$,
         $$Several handlers for one requirement act as alternatives, so one success is enough and a handler that cannot decide should do nothing. `Fail` is a veto that overrides any success.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authorization/policies#what-should-a-handler-return',
         ARRAY['authorization', 'policies']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It succeeds; with `Fail()` it would still succeed$$, false),
  (1, $$It is denied; both handlers have to call `Succeed`$$, false),
  (2, $$It depends on which of the handlers is registered last$$, false),
  (3, $$It succeeds; with `Fail()` it would be denied$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pkce-stolen-authorization-code', 'hard',
         $$An attacker manages to intercept the authorisation code that is returned to a mobile app. The app uses the authorisation code flow with PKCE (`S256`). Why can the attacker not exchange the code for tokens?$$,
         $$The app sends only the hash of a random `code_verifier` with the first request and reveals the verifier itself when it redeems the code. The authorisation server compares the two, so a stolen code is useless on its own.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/OAuth2_Cheat_Sheet.html#pkce-proof-key-for-code-exchange-mechanism',
         ARRAY['oauth', 'pkce']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The code is encrypted with the `code_challenge`, which only the app can decrypt$$, false),
  (1, $$The code is bound to the app's IP address, which the attacker cannot reproduce$$, false),
  (2, $$Redeeming the code needs the original `code_verifier`, which only the app has$$, true),
  (3, $$The token endpoint asks the user to enter their password again for each code$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'disabled-user-cookie-still-valid', 'hard',
         $$An app uses cookie authentication without ASP.NET Core Identity. An administrator disables a user's account in the database, yet the user keeps working in the app for hours. Why, and what is the documented remedy?$$,
         $$The cookie carries the whole identity, and by default the database is not consulted again until it expires. Handling the `ValidatePrincipal` event lets the app check for changes and reject the principal.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authentication/cookie#react-to-back-end-changes',
         ARRAY['cookies', 'authentication', 'revocation']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The cookie alone is trusted until it expires; check the account in the `ValidatePrincipal` event$$, true),
  (1, $$The browser caches old pages; send `Cache-Control: no-store` with every response that the app returns$$, false),
  (2, $$The key ring is stale; restart the app so that it issues new keys whenever an account is disabled$$, false),
  (3, $$The user's claims are read from the database once a day; shorten the interval in the cookie options$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'api-http-to-https-redirect', 'hard',
         $$A web API that takes bearer tokens listens on HTTP as well and redirects every request to HTTPS. Why does the documentation advise APIs not to listen on HTTP at all, or to reject such requests?$$,
         $$By the time the server answers with a redirect, the first request has already sent the token and body in plain text, and a client that is not a browser may not follow the redirect. HSTS does not help, because it is generally a browser-only instruction.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/enforcing-ssl#api-projects',
         ARRAY['https', 'api-security']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A redirect removes the TLS certificate from the connection that is opened next$$, false),
  (1, $$The client has already sent its token in clear text before it sees the redirect$$, true),
  (2, $$Redirects are cached by the server, so later callers receive someone else's token$$, false),
  (3, $$HTTPS cannot carry an `Authorization` header that was first sent over HTTP$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'untrusted-value-in-script-block', 'hard',
         $$A Razor page contains `<script>var name = '@Model.Name';</script>`, where `Name` is typed by users. Razor encodes `@` output, so why does the documentation advise against this, and what does it call the safest approach?$$,
         $$Encoding has to match the place where the value lands, and `@` applies HTML rules rather than JavaScript rules. Putting the value in a `data-` attribute keeps it in an HTML context, and the script then reads it as plain data.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/cross-site-scripting#explore-javascript-encoding-with-razor',
         ARRAY['xss', 'razor', 'encoding']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`@` does no encoding inside `<script>`; wrap the value in an `HtmlString` so that it is encoded correctly$$, false),
  (1, $$`@` encodes the value twice inside `<script>`; use `document.write` to print the decoded value on the page$$, false),
  (2, $$`@` runs before the model is bound; assign the value in a `<style>` block, which the browser reads later$$, false),
  (3, $$`@` encodes for HTML, not JavaScript; put the value in a `data-` attribute and read it from script$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'data-protection-application-name', 'hard',
         $$Two apps persist their Data Protection keys to the same shared folder, but one cannot read cookies issued by the other. They are deployed to different paths. What is missing?$$,
         $$Sharing the key ring is not enough, because payloads are also isolated by an application discriminator that defaults to the content root path. Setting the same name in both apps makes their payloads compatible.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/data-protection/configuration/overview#set-the-application-name-setapplicationname',
         ARRAY['data-protection', 'cookies']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A longer `SetDefaultKeyLifetime` value in both of the apps$$, false),
  (1, $$A separate key folder for each of the two apps$$, false),
  (2, $$The same `SetApplicationName` value in both apps$$, true),
  (3, $$`DisableAutomaticKeyGeneration` in both of the apps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'claim-value-comparison-case', 'hard',
         $$A policy is defined with `policy.RequireClaim("tier", "Gold")`. A signed-in user has the claim `tier` with the value `gold`. What happens when they call an endpoint protected by the policy?$$,
         $$Allowed claim values are compared with ordinal string comparison, so `gold` does not match `Gold`. The user is authenticated but not permitted, which gives a 403 with bearer tokens. Normalise the value when issuing it, or list each accepted value.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/authorization/claims#claim-case-sensitivity',
         ARRAY['claims', 'policies']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Access is denied, because claim values are compared case-sensitively$$, true),
  (1, $$Access is granted, because claim values are compared case-insensitively$$, false),
  (2, $$Access is granted, because `RequireClaim` checks only the claim type$$, false),
  (3, $$An exception is thrown, because `gold` is not a registered value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'antiforgery-state-changing-get', 'hard',
         $$An MVC app uses cookie authentication and applies `AutoValidateAntiforgeryToken` globally. One action deletes the current user's account through `GET /account/delete`. Can another site still trigger the deletion?$$,
         $$The filter validates tokens only for unsafe methods and skips `GET`, `HEAD`, `OPTIONS` and `TRACE`. `SameSite=Lax` does not help either, because cookies are sent with top-level `GET` navigation. State changes belong behind `POST` or `DELETE`.$$,
         'https://learn.microsoft.com/en-us/aspnet/core/security/anti-request-forgery#automatically-validate-antiforgery-tokens-for-unsafe-http-methods-only',
         ARRAY['csrf', 'antiforgery']
  FROM topics WHERE slug = 'aspnet-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, because the filter covers only actions that return a view$$, false),
  (1, $$Yes, because the filter does not validate tokens on `GET` requests$$, true),
  (2, $$No, because the filter requires a token on every request method$$, false),
  (3, $$No, because browsers never send cookies with cross-site requests$$, false)
) AS v(position, text, is_correct);
