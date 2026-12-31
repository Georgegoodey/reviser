INSERT INTO topics (slug, title, path, description) VALUES ('web-security', $$Web security$$, ARRAY['Computer science', 'Security'], $$How web applications are attacked and protected: the same-origin policy and CORS, cross-site scripting and content security policy, request forgery and cookies, sessions and tokens, injection, access control, server-side requests, redirects, uploads, logins and passkeys, third-party code, layered defences and threat modelling.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-origin-policy-stops-reading', 'easy',
         $$You are signed in to your webmail. In another tab you open a malicious site. What does the browser's same-origin policy stop that site's scripts from doing?$$,
         $$Scripts from one origin cannot normally read pages or answers that belong to another, unless that other site allows it. The policy does not stop them from sending requests, which is why other defences are needed as well.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Defenses/Same-origin_policy#cross-origin_network_access',
         ARRAY['same-origin-policy']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sending any request to the webmail site$$, false),
  (1, $$Reading your messages from the webmail site$$, true),
  (2, $$Showing a page that looks like the webmail site$$, false),
  (3, $$Running at all until you give permission$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xss-runs-as-the-site', 'easy',
         $$A shop shows customers' reviews without making them safe to put in a page, and one review contains a script. Another customer opens the page. What can the script do?$$,
         $$This is cross-site scripting (XSS). To the browser, the script came from the shop, so it may do whatever the shop's own scripts may do, such as reading the page or sending requests as the customer.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Attacks/XSS#overview',
         ARRAY['xss']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Act as an administrator on the shop's server$$, false),
  (1, $$Open any file on that customer's computer$$, false),
  (2, $$Nothing, because browsers ignore scripts in reviews$$, false),
  (3, $$Act as the shop's own code in that customer's browser$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'check-access-to-each-object', 'easy',
         $$A signed-in user changes `/invoices/1001` in the address bar to `/invoices/1002`, and sees another customer's invoice. What should the server have done before it sent the page?$$,
         $$Being signed in says who the user is, not what they may see. The server must check every object that is asked for. Numbers that are hard to guess help a little, but do not replace the check.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Insecure_Direct_Object_Reference_Prevention_Cheat_Sheet.html#mitigation',
         ARRAY['access-control']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Checked that this user may see invoice 1002$$, true),
  (1, $$Checked that this user has signed in$$, false),
  (2, $$Checked that invoice 1002 really exists$$, false),
  (3, $$Checked that the connection is encrypted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'secret-in-browser-code', 'easy',
         $$The JavaScript of a public web page contains a secret API key. The code has been minified, which makes it hard to read. Who can get the key?$$,
         $$Everything that is sent to the browser can be inspected, however hard it is to read. A real secret has to stay on the site's own server.$$,
         'https://wstg.owasp.org/v4.2/4-Web_Application_Security_Testing/01-Information_Gathering/05-Review_Webpage_Content_for_Information_Leakage/#identifying-javascript-code-and-gathering-javascript-files',
         ARRAY['secrets']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only someone who can sign in to the server$$, false),
  (1, $$Only someone who can break the HTTPS encryption$$, false),
  (2, $$Anyone who can open the page$$, true),
  (3, $$Only a developer who has the original code$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'login-errors-reveal-accounts', 'easy',
         $$A login page answers `No such account` for some names and `Wrong password` for others. What does this give an attacker?$$,
         $$This is called account enumeration. A list of real accounts makes it easier to guess passwords and to write convincing fake emails. The answer should be the same in both cases, and take about as long.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html#authentication-responses',
         ARRAY['account-enumeration', 'login']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A way to see how passwords are stored$$, false),
  (1, $$A way to sign in without a password$$, false),
  (2, $$A way to change other users' passwords$$, false),
  (3, $$A way to find out which accounts exist$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'injection-data-becomes-code', 'easy',
         $$What do SQL injection, command injection and cross-site scripting have in common?$$,
         $$A database, a command line or a browser receives text in which outside data and code are mixed, and runs part of the data. The cure is to keep the two apart, for example with query parameters, or to encode the data for the place where it goes.$$,
         'https://top10.owasp.org/2025/A05_2025-Injection/#description',
         ARRAY['injection']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A stolen password is used to sign in$$, false),
  (1, $$Data from outside is run as code$$, true),
  (2, $$A message is changed on its way to the server$$, false),
  (3, $$A server is given more requests than it can handle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'path-traversal-leaves-the-folder', 'easy',
         $$A site takes a file name from the request, puts `reports/` in front of it and sends back that file. An attacker asks for the name `../settings.txt`. What is the attacker trying to do?$$,
         $$In a path, `..` means one folder up. This is called path traversal. It is safer to let users choose from a list of known files, or to work out the final path and check that it is still inside the folder.$$,
         'https://community.owasp.org/attacks/Path_Traversal#overview',
         ARRAY['path-traversal']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Read a file from outside the `reports` folder$$, true),
  (1, $$Save a new file inside the `reports` folder$$, false),
  (2, $$Read every file inside the `reports` folder$$, false),
  (3, $$Run the file `settings.txt` as a program$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clickjacking-restrict-framing', 'easy',
         $$A malicious page loads your site in an invisible frame, and lays it over a button that visitors want to click. Which measure is aimed at this attack?$$,
         $$This is clickjacking: visitors who are signed in to your site press one of its real buttons without knowing it. With the `frame-ancestors` rule of a content security policy, a site tells browsers who may put it in a frame.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Attacks/Clickjacking#restricting_embedding',
         ARRAY['clickjacking']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Encoding all the text that users have typed into your site$$, false),
  (1, $$Asking visitors to choose longer and less common passwords$$, false),
  (2, $$Telling browsers which sites may show yours in a frame$$, true),
  (3, $$Sending all the pages of your site over encrypted connections$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'session-fixation-new-id', 'medium',
         $$A site gives every visitor a session ID, and keeps the same ID when they sign in. An attacker gets a victim's browser to use an ID that the attacker already knows. What happens once the victim signs in?$$,
         $$This is session fixation. The attacker does not steal an ID, but plants one and waits. The cure is to give the user a new ID at every sign-in, and to stop accepting the old one.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html#renew-the-session-id-after-any-privilege-level-change',
         ARRAY['sessions', 'session-fixation']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The victim is signed in to the attacker's account$$, false),
  (1, $$The attacker is sent the password that the victim typed$$, false),
  (2, $$The sign-in fails, and the ID is deleted$$, false),
  (3, $$The attacker can use the ID to act as the victim$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signed-token-hard-to-cancel', 'medium',
         $$After sign-in, a site gives the user a signed token that says who they are and when it expires. Its servers check only the signature and the expiry time. A token is stolen. Why can the site not simply cancel that one token?$$,
         $$To cancel it, the servers would have to look something up on every request, such as a session record or a list of cancelled tokens. Short lifetimes reduce the harm, but do not remove it.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/JSON_Web_Token_Cheat_Sheet.html#not-using-jwts',
         ARRAY['tokens', 'sessions']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No server keeps a record of which tokens are still valid$$, true),
  (1, $$The thief can move the expiry time to a later date$$, false),
  (2, $$The signature can be checked only by the browser it was sent to$$, false),
  (3, $$The token stays valid until the user picks a new password$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'uploads-on-separate-domain', 'medium',
         $$A site shows files that its users have uploaded, and these may contain scripts. Why do many such sites serve the files from a completely separate domain?$$,
         $$If the file came from the main site's own address, its script would run with that site's rights and could act as the signed-in visitor. On another domain, the browser keeps it away from the main site's pages and cookies.$$,
         'https://web.dev/articles/securely-hosting-user-data#classic_solutions_for_isolating_untrusted_content',
         ARRAY['file-uploads', 'same-origin-policy']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A script in a file cannot run at all on another domain$$, false),
  (1, $$A file on another domain is checked by the browser for viruses$$, false),
  (2, $$A script in a file cannot act as part of the main site$$, true),
  (3, $$A file on another domain can be opened only by its owner$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hsts-first-visit', 'medium',
         $$Each HTTPS page of a site carries an HSTS header, which tells a browser to use only HTTPS for this site for the next year. The site is not on the list of HTTPS sites that is built into browsers, and the visitor's browser does not try HTTPS unless told to. When is a visitor still exposed to an attacker on the network?$$,
         $$The rule works only after the browser has received it once over HTTPS. An attacker can catch a first request sent over plain HTTP and keep the visitor away from HTTPS. The list built into browsers closes this gap for the sites on it.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Strict-Transport-Security#insecure_http_requests',
         ARRAY['hsts', 'https']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On a visit from an HTTP link, a week after an HTTPS visit$$, false),
  (1, $$On a first visit that starts over plain HTTP$$, true),
  (2, $$On every visit, until the visitor signs in$$, false),
  (3, $$On any visit that uses more than one tab$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subresource-integrity-mismatch', 'medium',
         $$A page loads a script from another company's server. The `<script>` tag also contains a hash of the file that the page's author expects (subresource integrity). Someone alters the file on that server. What does the browser do?$$,
         $$The hash is in the page itself, so whoever controls the other server cannot change it. This protects against altered files, but it also means that the hash must be updated for every new version.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Defenses/Subresource_Integrity#how_browsers_handle_subresource_integrity',
         ARRAY['subresource-integrity', 'supply-chain']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs the file, with a warning$$, false),
  (1, $$It runs the file, but hides the page's data from it$$, false),
  (2, $$It uses the hash to restore the original file$$, false),
  (3, $$It refuses to run the altered file$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'passkey-bound-to-domain', 'medium',
         $$A passkey is a private key on the user's device that signs a challenge from a site. A user is completely fooled by a copy of the site on a slightly different domain. Why can the copy still not make use of the passkey?$$,
         $$A person can mistake one domain for another, but the browser checks which domain is asking. A password can be typed into any page, so it has no such protection.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Authentication/Passkeys#passkey_scope',
         ARRAY['passkeys', 'phishing']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The browser lets only the real site's domain use it$$, true),
  (1, $$The browser asks the user to compare the two domains$$, false),
  (2, $$The passkey is replaced after each time that it is used$$, false),
  (3, $$The passkey is encrypted before it is sent to a site$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'password-spraying-beats-lockout', 'medium',
         $$A login page locks an account for an hour after five wrong passwords, and has no other limit. An attacker tries one very common password on each of a million accounts. Why does the lock not help?$$,
         $$This is password spraying. The site should also count failures across all accounts and for each source, refuse very common passwords, and ask for a second factor or a passkey.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Credential_Stuffing_Prevention_Cheat_Sheet.html#introduction',
         ARRAY['login', 'rate-limiting']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The lock starts only after a successful sign-in$$, false),
  (1, $$Each account sees only one wrong password$$, true),
  (2, $$A wrong password counts only when it is repeated$$, false),
  (3, $$A locked account still accepts common passwords$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trust-boundary-in-threat-model', 'medium',
         $$A team draws how data flows through its system, to look for possible threats. It marks each trust boundary, such as the line between browsers and the server. Why are these lines important?$$,
         $$The server cannot control what a browser sends, so it must check everything that crosses the line. Marking the lines shows where checks are needed and where one is missing.$$,
         'https://cwe.mitre.org/data/definitions/501.html#Technical_Nuance',
         ARRAY['threat-modelling']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Data that stays inside them can never do any harm, so it needs no checks$$, false),
  (1, $$They show which team wrote each part of the system$$, false),
  (2, $$The level of trust changes there, so data that crosses needs checking$$, true),
  (3, $$They show where data is kept for longer than one request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'csp-as-second-layer', 'medium',
         $$A site encodes users' text before it shows it. It also sends a content security policy (CSP), which lets a script run only if it carries a secret value that changes each time the page is sent. Why have the policy as well?$$,
         $$This is defence in depth: the two measures fail in different ways, so one mistake is not enough for an attack. The policy is a backup, and does not replace the encoding. The secret value is called a nonce.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Attacks/XSS#deploying_a_csp',
         ARRAY['csp', 'xss', 'defence-in-depth']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can decode the users' text again before the page is shown$$, false),
  (1, $$It can remove harmful scripts from the text before it is stored$$, false),
  (2, $$It can keep the page's scripts secret from other people on the network$$, false),
  (3, $$It can block an injected script where the encoding was forgotten$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'samesite-trusts-sibling-subdomains', 'hard',
         $$`shop.example.com` relies only on a `SameSite=Strict` session cookie to stop forged requests. An attacker takes over an old page at `old.example.com`. Both use HTTPS, and `example.com` is an ordinary registered domain. A customer who is signed in to the shop opens the old page, and it submits a form to the shop. What happens to the cookie?$$,
         $$`SameSite` looks at the site, here `https` and the registered domain `example.com`, and not at the full origin. So every subdomain is trusted. A secret token in each of the shop's forms, checked by the server, would stop this request.$$,
         'https://developer.mozilla.org/en-US/docs/Web/Security/Attacks/CSRF#defense_in_depth_samesite_cookies',
         ARRAY['csrf', 'cookies', 'samesite']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is left out, because the two pages have different origins$$, false),
  (1, $$It is sent, because both pages belong to the same site$$, true),
  (2, $$It is left out, because a script and not the customer sent the form$$, false),
  (3, $$It is sent, but only after the customer has agreed to it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ssrf-second-lookup', 'hard',
         $$A server downloads images from addresses that users supply. It looks up the host name and refuses it if the IP address is internal. Then it gives the same address to a download library, which looks up the name again. How can an attacker still reach an internal machine?$$,
         $$The owner of a name decides what each lookup returns. This is called DNS rebinding. The server must connect to the very IP address that it checked, and should also be unable to reach internal machines that it does not need.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Server_Side_Request_Forgery_Prevention_Cheat_Sheet.html#domain-name',
         ARRAY['ssrf', 'dns']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By using HTTPS, so that the server cannot see the name it looks up$$, false),
  (1, $$By sending the request from a computer with an internal IP address$$, false),
  (2, $$By making the name lead to an internal machine at the second lookup$$, true),
  (3, $$By choosing a name so long that the first lookup is skipped$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lockfile-hash-does-not-prove-safety', 'hard',
         $$A project records the exact version and hash of every package that it uses, and checks each installed package against this record. Which danger remains?$$,
         $$A matching hash shows that this is the recorded file, not that the file is safe. Packages still need a review before they are recorded, and a watch for problems that are found later.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Software_Supply_Chain_Security_Cheat_Sheet.html#lockfileversion-pinning',
         ARRAY['supply-chain', 'hashing']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A package was already harmful when it was recorded$$, true),
  (1, $$A package is altered later under the same version number$$, false),
  (2, $$A harmful new version is installed without anyone deciding to$$, false),
  (3, $$A package is altered while it is being downloaded$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'javascript-address-in-link', 'hard',
         $$A profile page puts the web address that a user typed into `<a href="...">`. It correctly encodes `<`, `>`, `&` and quotes for HTML, and does nothing else. How can the user still make their own script run as part of this site when someone clicks the link?$$,
         $$HTML encoding keeps the text inside the attribute, but an address can itself be code. Each context has its own dangers, so the site must also check the address, for example by allowing only those that start with `https:`.$$,
         'https://developer.mozilla.org/en-US/docs/Web/URI/Reference/Schemes/javascript#description',
         ARRAY['xss', 'output-encoding']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By entering a quote mark that ends the `href` early$$, false),
  (1, $$By entering a `<script>` tag instead of an address$$, false),
  (2, $$By entering the address of a page on another site that contains a script$$, false),
  (3, $$By entering an address that starts with `javascript:`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cors-error-after-request-arrived', 'hard',
         $$A script on `a.example` sends a simple `POST` to `b.example`, of the kind that any web form can send. `b.example` does not allow `a.example` through CORS, so the browser reports a CORS error. What does this say about the request?$$,
         $$CORS decides whether a script may read an answer. Simple requests are sent without asking first, because web forms could always send them. So a CORS error is no protection against forged requests that change something.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/CORS#simple_requests',
         ARRAY['cors', 'csrf']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It was stopped by the browser, so nothing can have changed$$, false),
  (1, $$It may have been carried out, and only the answer was withheld$$, true),
  (2, $$It reached the server, which must have refused to carry it out$$, false),
  (3, $$It was sent without its content, to ask for permission first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'redirect-prefix-check-fails', 'hard',
         $$After login, a site sends the user on to an address from the link, but only if it starts with `https://shop.example`. Which address passes this check and leads to someone else's site?$$,
         $$Here the host name runs on until the next slash, so this address belongs to the owner of `evil.example`. A safe check takes the address apart first, and then compares the whole host name with a list of allowed ones.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html#validating-urls',
         ARRAY['open-redirect', 'urls']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`https://evil.example/shop.example`$$, false),
  (1, $$`https://shop.example/evil.example`$$, false),
  (2, $$`https://shop.example.evil.example/`$$, true),
  (3, $$`https://evil.shop.example/`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dom-xss-fragment-never-sent', 'hard',
         $$A script on a page takes the text after `#` in the page's address, and inserts it into the page as HTML. Why can the server not stop an attack hidden in that text by encoding what it sends?$$,
         $$Browsers keep the part after `#` to themselves. The mistake is in the script that runs in the browser, so it must be fixed there, for example by inserting the text as plain text. This kind of flaw is called DOM-based XSS.$$,
         'https://developer.mozilla.org/en-US/docs/Web/URI/Reference/Fragment',
         ARRAY['xss', 'dom']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The server is never sent the text after `#`$$, true),
  (1, $$The server gets the text too late$$, false),
  (2, $$The text is encrypted, and only the browser has the key$$, false),
  (3, $$The browser reverses any encoding done by the server$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deserialisation-check-too-late', 'hard',
         $$A server turns data from a request back into objects, using a format that lets the data name any class in the program. Afterwards it checks that the result has the expected type. Why is this check too late?$$,
         $$Some classes do work while they are being created or filled in, and the attacker picks the classes. It is safer to accept only plain data, such as text and numbers, and to build the objects in your own code.$$,
         'https://portswigger.net/web-security/deserialization#what-is-insecure-deserialization',
         ARRAY['deserialisation']
  FROM topics WHERE slug = 'web-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Building the objects removes any record of their type$$, false),
  (1, $$Building the objects may already have run harmful code$$, true),
  (2, $$The attacker can change the objects again after the check$$, false),
  (3, $$The check can be done only by the browser that sent them$$, false)
) AS v(position, text, is_correct);
