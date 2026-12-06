INSERT INTO topics (slug, title, description)
VALUES ('docker-testing-ci', $$Docker in tests and CI$$, $$Disposable containers for integration tests with Testcontainers and pytest fixtures, plus GitHub Actions hardening, reproducible installs, caching, artifacts and OIDC.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-random-ports', 'easy',
         $$Testcontainers maps each exposed container port to a random free port on the host instead of a fixed one. What is the main reason?$$,
         $$Random mapping is by design so tests do not collide with software already running locally or with other test runs in parallel. A fixed host port would clash as soon as two runs or a local service wanted the same number.$$,
         'https://java.testcontainers.org/features/networking/',
         ARRAY['testcontainers', 'ports']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Random ports are encrypted, so the traffic cannot be sniffed$$, false),
  (1, $$Docker refuses to publish any port below 1024 without root$$, false),
  (2, $$To avoid port collisions with local software and parallel test runs$$, true),
  (3, $$A container can only be reached through a randomly chosen port$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-get-exposed-port', 'easy',
         $$In Testcontainers for Python, how does a test find the host port that a container's port was mapped to?$$,
         $$The port number is assigned automatically on the host, so you ask the running container with `get_exposed_port(container_port)`. Assuming the host port equals the container port would break whenever the random mapping differs.$$,
         'https://testcontainers.com/guides/getting-started-with-testcontainers-for-python/',
         ARRAY['testcontainers', 'ports']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Call `get_exposed_port(container_port)` on the running container$$, true),
  (1, $$Assume it is always the same number as the container port$$, false),
  (2, $$Read it from the image tag, which encodes the port$$, false),
  (3, $$Bind the port yourself, since random mapping is not supported$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-ryuk-disable-env', 'easy',
         $$Which environment variable switches off Ryuk, the cleanup sidecar, in Testcontainers for Python?$$,
         $$`TESTCONTAINERS_RYUK_DISABLED` is the switch that disables Ryuk. The other variables only change how Ryuk runs: its image, its privilege level or the Docker socket path it uses.$$,
         'https://testcontainers-python.readthedocs.io/en/latest/',
         ARRAY['testcontainers', 'ryuk']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`RYUK_CONTAINER_IMAGE`$$, false),
  (1, $$`TESTCONTAINERS_RYUK_DISABLED`$$, true),
  (2, $$`TESTCONTAINERS_RYUK_PRIVILEGED`$$, false),
  (3, $$`TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pytest-session-fixture-lifetime', 'easy',
         $$A pytest fixture with `scope="session"` starts a container, yields it, then stops it after the `yield`. When does the code after `yield` run?$$,
         $$A session-scoped fixture is destroyed at the end of the test session, so its teardown runs once after the last test, and every test in between shares the same instance. Function-scoped fixtures are the ones torn down after each test.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html',
         ARRAY['pytest', 'fixtures', 'scope']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$After every individual test that uses the fixture$$, false),
  (1, $$After the first test module that finishes$$, false),
  (2, $$Once, at the end of the whole test session$$, true),
  (3, $$Immediately after the container has started$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-token-readonly-default', 'easy',
         $$What is the recommended default for the `GITHUB_TOKEN` permissions in a repository's workflows?$$,
         $$GitHub recommends read-only access to repository contents by default and raising permissions only for the specific jobs that need more. A broad write default gives every step, including third-party actions, more power than it needs.$$,
         'https://docs.github.com/en/actions/reference/security/secure-use',
         ARRAY['github-actions', 'permissions', 'security']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Full read and write access, so that no job ever fails on permissions$$, false),
  (1, $$Read-only access to contents, with extra permissions granted per job$$, true),
  (2, $$No token at all, because workflows should always use personal tokens$$, false),
  (3, $$Admin access for the default branch and read-only for all other branches$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gitattributes-eol-lf', 'easy',
         $$What does the line `*.sh text eol=lf` in `.gitattributes` do?$$,
         $$`eol=lf` makes the working-tree copy use the same LF endings as the index, so shell scripts keep Unix line endings even when checked out on Windows. It does not convert them to CRLF, and it does not turn them into binary files.$$,
         'https://git-scm.com/docs/gitattributes',
         ARRAY['git', 'gitattributes', 'line-endings']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It converts shell scripts to CRLF endings when they are checked out$$, false),
  (1, $$It marks shell scripts as binary so Git never diffs or merges them$$, false),
  (2, $$It only changes how `git diff` prints these files, not the files$$, false),
  (3, $$It checks shell scripts out with LF endings on every platform$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'oidc-id-token-write', 'easy',
         $$In GitHub Actions, what does the job permission `id-token: write` allow?$$,
         $$It lets the job request an OIDC identity token from GitHub, which a cloud provider can exchange for credentials. It does not give the job write access to repository contents or other resources.$$,
         'https://docs.github.com/en/actions/reference/security/oidc',
         ARRAY['github-actions', 'oidc', 'permissions']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It lets the job request an OIDC token, and nothing more$$, true),
  (1, $$It lets the job push commits and tags to the repository$$, false),
  (2, $$It lets the job create and edit repository secrets$$, false),
  (3, $$It lets the job publish packages to the repository's registry$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'artifact-share-between-jobs', 'easy',
         $$A build job produces files that a later deploy job must ship unchanged. Which GitHub Actions approach fits?$$,
         $$Artifacts are meant for sharing data between jobs in a workflow: upload with `upload-artifact` in the first job and fetch with `download-artifact` in a job that depends on it through `needs`. Jobs run on separate runners, so files are not shared automatically.$$,
         'https://docs.github.com/en/actions/tutorials/store-and-share-data',
         ARRAY['github-actions', 'artifacts']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rely on both jobs seeing the same runner filesystem automatically$$, false),
  (1, $$Put the file contents into a `concurrency` group name$$, false),
  (2, $$Upload the files with `upload-artifact`, then download them in a job that has `needs`$$, true),
  (3, $$Commit the build output back to the repository from the first job$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-wait-why', 'medium',
         $$A test starts a database container and connects immediately, but sometimes gets "connection refused". What is the underlying problem and the fix?$$,
         $$A started container is not necessarily ready to be used, so tests should use a wait strategy that blocks until the service is in a useful state, for example until its port accepts connections. Fixed ports or a shorter timeout do not make the service ready any sooner.$$,
         'https://java.testcontainers.org/features/startup_and_waits/',
         ARRAY['testcontainers', 'wait-strategy']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Random ports are unreliable, so switch to a fixed host port$$, false),
  (1, $$A running container may not be ready yet, so add a wait strategy$$, true),
  (2, $$The startup timeout is too long, so shorten it to fail faster$$, false),
  (3, $$The cleanup sidecar is holding the port, so disable it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-wait-log-message', 'medium',
         $$A service prints "Ready to accept connections" once it is usable. Which Testcontainers wait strategy matches that situation?$$,
         $$A log-message wait watches the container output for specific text, which is how readiness is detected for a service that announces itself in its logs. An HTTP wait checks a status code and the default port check only tests that a port accepts connections.$$,
         'https://java.testcontainers.org/features/startup_and_waits/',
         ARRAY['testcontainers', 'wait-strategy', 'logs']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An HTTP wait that expects a 200 response from a path$$, false),
  (1, $$Only raising the startup timeout, which sets how long to wait$$, false),
  (2, $$A wait for a message in the container's log output$$, true),
  (3, $$The default check that the first mapped port accepts connections$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-ryuk-purpose', 'medium',
         $$What is the role of Ryuk, the "reaper" that Testcontainers starts next to your test containers?$$,
         $$Ryuk is a cleanup container that uses labels to find and remove containers, networks and volumes created by Testcontainers, so the environment stays clean even if the test code never terminates them. It does not wait for services or run the tests.$$,
         'https://golang.testcontainers.org/features/garbage_collector/',
         ARRAY['testcontainers', 'ryuk', 'cleanup']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It removes leftover test containers, networks and volumes automatically$$, true),
  (1, $$It waits for each container to become healthy before tests run$$, false),
  (2, $$It maps container ports to random free ports on the host$$, false),
  (3, $$It restarts crashed containers so tests can continue$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tc-ryuk-disable-when', 'medium',
         $$When is it reasonable to disable the Testcontainers reaper (Ryuk)?$$,
         $$The documentation warns that disabling it can cause unexpected behaviour and suggests doing so only on CI services that have their own cleanup mechanism. Otherwise leftover containers would no longer be removed for you.$$,
         'https://golang.testcontainers.org/features/garbage_collector/',
         ARRAY['testcontainers', 'ryuk', 'ci']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whenever tests start more than one container at a time$$, false),
  (1, $$Always, because it is only needed for production workloads$$, false),
  (2, $$Whenever the tests use the default network of Docker$$, false),
  (3, $$Only where the environment has its own cleanup mechanism$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pytest-container-reset-pattern', 'medium',
         $$Which fixture design gives integration tests isolated data without paying container start-up cost for every test?$$,
         $$Start the container once in a broadly scoped fixture and add a function-scoped autouse fixture that deletes the data before each test. Without any reset, tests would see each other's rows, and a container per test pays the start-up cost the design is meant to avoid.$$,
         'https://testcontainers.com/guides/getting-started-with-testcontainers-for-python/',
         ARRAY['pytest', 'fixtures', 'testcontainers', 'isolation']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A new container started inside every test function$$, false),
  (1, $$A shared container and no cleanup, so tests build on earlier data$$, false),
  (2, $$A module-scoped container plus a function-scoped autouse fixture that clears rows$$, true),
  (3, $$A container started at import time and never stopped$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pytest-skip-vs-xfail', 'medium',
         $$Some integration tests only make sense when a Docker daemon is reachable. Which pytest mechanism expresses "run only if this precondition holds"?$$,
         $$Skipping is for tests that should pass only when certain conditions are met, so otherwise they are not run and a reason is reported. `xfail` is for tests expected to fail, which still run, and an unexpected pass is reported as XPASS.$$,
         'https://docs.pytest.org/en/stable/how-to/skipping.html',
         ARRAY['pytest', 'skip', 'xfail', 'docker']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Mark the tests `xfail`, so that they always run and are expected to fail$$, false),
  (1, $$Catch the connection error and `pass`, so the test is reported as green$$, false),
  (2, $$Rename the tests so that pytest no longer collects them$$, false),
  (3, $$Skip them with `pytest.skip(reason)` when the precondition is missing$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-pin-sha', 'medium',
         $$Why does GitHub recommend pinning a third-party action to a full commit SHA instead of a tag such as `v4`?$$,
         $$A tag can be moved or deleted if someone gains access to the action's repository, so it may silently point at different code later. Faking a commit SHA would need a SHA-1 collision, which makes a SHA the safer reference.$$,
         'https://docs.github.com/en/actions/reference/security/secure-use',
         ARRAY['github-actions', 'supply-chain', 'security']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A tag can be moved to different code, while a full SHA cannot be forged$$, true),
  (1, $$Tags are not allowed by the workflow syntax and cause a validation error$$, false),
  (2, $$A SHA makes the action run faster because no tag lookup happens$$, false),
  (3, $$A SHA automatically upgrades the action to its latest release$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-fork-secrets', 'medium',
         $$A workflow runs on `pull_request` from a forked repository. What happens to the repository's secrets and `GITHUB_TOKEN`?$$,
         $$Secrets are not passed to the runner for workflows triggered from a fork, and `GITHUB_TOKEN` is the one exception, limited to read-only permissions. This stops a stranger's pull request from reading secrets.$$,
         'https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows',
         ARRAY['github-actions', 'secrets', 'forks']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All secrets are available, but they are masked in the logs$$, false),
  (1, $$Secrets are withheld and the token has read-only permissions$$, true),
  (2, $$Secrets are available only if the pull request is marked as approved$$, false),
  (3, $$Secrets are withheld, but the token gets full write permissions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-environment-secrets', 'medium',
         $$What does adding `environment: production` to a GitHub Actions job give you?$$,
         $$The job references an environment, so its protection rules (such as required reviewers or a wait timer) must pass before it runs, and secrets stored on that environment become available only to jobs that use it. It does not change which runner is used.$$,
         'https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/manage-environments',
         ARRAY['github-actions', 'environments', 'secrets']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs the job in a Docker container named production$$, false),
  (1, $$It makes every secret of the repository available to all jobs$$, false),
  (2, $$It applies protection rules and exposes environment secrets to that job only$$, true),
  (3, $$It caches the job's dependencies in a separate cache called production$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-cache-key-lockfile', 'medium',
         $$Which cache key design makes a dependency cache refresh when the project's dependencies change?$$,
         $$Including `hashFiles` of the lockfile in the key means that a changed lockfile produces a new key, hence a new cache. A fixed key would keep matching an existing cache, whose contents cannot be changed, and a unique-per-run key would never match.$$,
         'https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching',
         ARRAY['github-actions', 'caching', 'lockfile']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A key containing the hash of the lockfile, such as `hashFiles('**/package-lock.json')`$$, true),
  (1, $$A fixed string such as `deps`, which is overwritten on every run$$, false),
  (2, $$A key made of `github.run_id`, so that every run has its own cache$$, false),
  (3, $$A key made only of the runner's operating system name$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'npm-ci-vs-install', 'medium',
         $$Why is `npm ci` preferred over `npm install` for installing dependencies in CI?$$,
         $$`npm ci` needs a lockfile, installs exactly what it records and fails if `package.json` and the lockfile disagree instead of updating the lockfile. It also removes any existing `node_modules` first and never writes to `package.json` or the lockfile.$$,
         'https://docs.npmjs.com/cli/v10/commands/npm-ci',
         ARRAY['npm', 'ci', 'lockfile', 'reproducibility']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It upgrades packages to their newest allowed versions and rewrites the lockfile$$, false),
  (1, $$It installs exactly what the lockfile says and errors if it does not match$$, true),
  (2, $$It keeps the existing `node_modules` and installs only the missing packages$$, false),
  (3, $$It adds a new dependency to `package.json` when given a package name$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'oidc-short-lived-credentials', 'medium',
         $$What is the main advantage of authenticating a workflow to a cloud provider through OIDC instead of storing cloud keys as repository secrets?$$,
         $$With OIDC the provider issues a short-lived access token that is valid for a single job and then expires, so there is no long-lived cloud credential to store or rotate. The cloud side still has to be configured with trust conditions for the workflow's token.$$,
         'https://docs.github.com/en/actions/concepts/security/openid-connect',
         ARRAY['github-actions', 'oidc', 'secrets']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tokens never expire, so jobs never have to authenticate again$$, false),
  (1, $$No trust configuration is needed on the cloud provider's side$$, false),
  (2, $$GitHub stores the cloud keys in an encrypted vault for the job$$, false),
  (3, $$The job gets a short-lived token, so no long-lived key is stored$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pre-commit-run-all-files', 'medium',
         $$Which `pre-commit` invocation runs every configured hook against every file in the repository, which is useful in CI?$$,
         $$`pre-commit run --all-files` runs all hooks on all files, unlike a normal run that checks only changed files. `pre-commit install` only sets up the git hook, and `pre-commit autoupdate` only bumps the hook versions in the config.$$,
         'https://pre-commit.com/',
         ARRAY['pre-commit', 'ci', 'hooks']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`pre-commit autoupdate`$$, false),
  (1, $$`pre-commit install`$$, false),
  (2, $$`pre-commit run --all-files`$$, true),
  (3, $$`pre-commit run`, with no further arguments$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pytest-teardown-order', 'hard',
         $$A `yield` fixture `db` starts a container, and another `yield` fixture `client` depends on `db`. In which order does teardown happen after a test?$$,
         $$Teardown runs in the reverse of setup order, so the dependent `client` is cleaned up first and `db` last. This guarantees that nothing is still using the container when it is stopped.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html',
         ARRAY['pytest', 'fixtures', 'teardown']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`client` first, then `db`, the reverse of setup$$, true),
  (1, $$`db` first, then `client`, the same as setup$$, false),
  (2, $$In alphabetical order of the fixture names$$, false),
  (3, $$Both run in parallel, so the order is not defined$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-pin-sha-origin', 'hard',
         $$When you copy a commit SHA to pin a third-party action, what should you verify?$$,
         $$The SHA must come from the action's own repository and not from a fork, because a fork can contain any code behind an identical-looking commit reference. A tag name or a recent date does not prove where the commit lives.$$,
         'https://docs.github.com/en/actions/reference/security/secure-use',
         ARRAY['github-actions', 'supply-chain', 'security']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That the commit is the most recent one on any branch$$, false),
  (1, $$That the SHA has at least 40 characters, which is enough on its own$$, false),
  (2, $$That the action's name contains the word official$$, false),
  (3, $$That it belongs to the action's repository and not to a fork$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-permissions-unspecified', 'hard',
         $$A workflow sets only `permissions: contents: read` at the top level. What access does its `GITHUB_TOKEN` have to `issues` and `pull-requests`?$$,
         $$As soon as any permission is specified, every permission that is not listed is set to `none`. So the token can read contents and nothing else, which is how the key implements least privilege.$$,
         'https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax',
         ARRAY['github-actions', 'permissions', 'least-privilege']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Read access, inherited from the contents permission$$, false),
  (1, $$None, because unlisted permissions are set to none$$, true),
  (2, $$Write access, because the repository default still applies$$, false),
  (3, $$Whatever the user who triggered the run can do$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-concurrency-default-pending', 'hard',
         $$A concurrency group has one run in progress and one run pending. A third run is queued and `cancel-in-progress` is not set. What happens?$$,
         $$By default a new run does not stop the running one, but any existing pending run in the same group is canceled and replaced. So the first run finishes and only the newest run is left waiting.$$,
         'https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency',
         ARRAY['github-actions', 'concurrency']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The running run is canceled and the two newest runs start in parallel$$, false),
  (1, $$All three runs execute in parallel because no cancel was requested$$, false),
  (2, $$The third run is rejected and the pending run keeps its place$$, false),
  (3, $$The running run continues and the pending run is replaced by the third$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gha-pull-request-target-risk', 'hard',
         $$Why is `pull_request_target` riskier than `pull_request` for workflows that build code from a fork's pull request?$$,
         $$`pull_request_target` runs in the context of the base repository's default branch with access to secrets, so checking out and running untrusted fork code there can expose them. The docs say such workflows must not explicitly check out untrusted pull request code.$$,
         'https://docs.github.com/en/actions/reference/security/secure-use',
         ARRAY['github-actions', 'security', 'forks']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs with base-repository context and secrets, so untrusted code could leak them$$, true),
  (1, $$It runs without any token, so builds fail in confusing ways$$, false),
  (2, $$It runs only on the fork's runners, which are not protected$$, false),
  (3, $$It skips branch protection rules, so merges are not reviewed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'uv-locked-vs-frozen', 'hard',
         $$In CI you want `uv sync` to fail when `uv.lock` no longer matches `pyproject.toml`, instead of silently updating it. Which flag does that, and how does the other one differ?$$,
         $$`--locked` makes uv raise an error if the lockfile is not up to date instead of updating it. `--frozen` uses the lockfile without checking whether it is up to date, so a stale lockfile goes unnoticed.$$,
         'https://docs.astral.sh/uv/concepts/projects/sync/',
         ARRAY['uv', 'lockfile', 'ci', 'reproducibility']
  FROM topics WHERE slug = 'docker-testing-ci'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`--inexact`, which keeps extra packages while `--frozen` removes them$$, false),
  (1, $$`--frozen`, while `--locked` re-resolves and rewrites the lockfile$$, false),
  (2, $$`--no-dev`, while `--frozen` also installs the dev group$$, false),
  (3, $$`--locked`, while `--frozen` skips the up-to-date check$$, true)
) AS v(position, text, is_correct);
