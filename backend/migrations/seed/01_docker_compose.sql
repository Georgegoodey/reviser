INSERT INTO topics (slug, title, description)
VALUES ('docker-compose', $$Docker: Compose, images and containers$$, $$Image tags and pinning, restart policies, port publishing, volumes, healthchecks, depends_on, Compose variables, the official postgres image and keeping secrets out of images.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'default-tag-latest', 'easy',
         $$When an image reference has no tag, for example `image: nginx` in a Compose file or `docker pull nginx`, which tag does Docker use?$$,
         $$Docker falls back to the default tag `latest` when none is given. It is only a tag name chosen by the publisher, so it is not a lookup of the highest version.$$,
         'https://docs.docker.com/reference/cli/docker/image/tag/',
         ARRAY['images', 'tags']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`stable`$$, false),
  (1, $$The highest version number published for that repository$$, false),
  (2, $$`latest`$$, true),
  (3, $$`main`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'restart-default-no', 'easy',
         $$What restart policy does a container get when none is configured?$$,
         $$The default policy is `no`, meaning the container is not restarted automatically, whatever its exit code. The other policies must be asked for explicitly.$$,
         'https://docs.docker.com/engine/containers/start-containers-automatically/',
         ARRAY['restart', 'containers']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`no`$$, true),
  (1, $$`always`$$, false),
  (2, $$`on-failure`$$, false),
  (3, $$`unless-stopped`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'service-name-dns', 'easy',
         $$In a Compose project with a service called `db`, how should another service on the same default network normally connect to it?$$,
         $$Each service registers its name with Compose's internal DNS, so `db` resolves to the current container IP. Container IP addresses change when containers are recreated, so hard-coding one is fragile.$$,
         'https://docs.docker.com/compose/how-tos/networking/',
         ARRAY['networking', 'dns', 'compose']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By the container's IP address, copied into the application configuration$$, false),
  (1, $$By the hostname of the Docker host machine$$, false),
  (2, $$By the name of the directory that holds the Compose file$$, false),
  (3, $$By the service name `db`, which Compose's internal DNS resolves$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'down-keeps-named-volumes', 'easy',
         $$After a plain `docker compose down` (no extra flags), which of these still exists?$$,
         $$By default `down` removes only the service containers and the networks Compose created. Named volumes survive until you pass `-v`, while anything in a container's writable layer is lost with the container.$$,
         'https://docs.docker.com/reference/cli/docker/compose/down/',
         ARRAY['volumes', 'compose-down']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The service containers, in a stopped state$$, false),
  (1, $$Data stored in a named volume declared in the Compose file$$, true),
  (2, $$The default network that Compose created for the project$$, false),
  (3, $$Files written to the container's own writable layer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'healthcheck-exit-codes', 'easy',
         $$What exit code from a health check command tells Docker the container is healthy?$$,
         $$Exit code `0` means success (healthy) and `1` means unhealthy, while `2` is reserved and should not be used. Any other value is not how a healthy result is reported.$$,
         'https://docs.docker.com/reference/dockerfile/',
         ARRAY['healthcheck']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`0`$$, true),
  (1, $$`1`$$, false),
  (2, $$`2`$$, false),
  (3, $$`3`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pg-password-required', 'easy',
         $$Which environment variable must be set to a non-empty value to start a container from the official `postgres` image?$$,
         $$`POSTGRES_PASSWORD` is the only required variable. `POSTGRES_USER` defaults to `postgres` and `POSTGRES_DB` defaults to the user name, so both may be left out.$$,
         'https://hub.docker.com/_/postgres',
         ARRAY['postgres', 'environment']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`POSTGRES_USER`$$, false),
  (1, $$`POSTGRES_DB`$$, false),
  (2, $$`POSTGRES_PASSWORD`$$, true),
  (3, $$`PGDATA`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'up-detach', 'easy',
         $$What does the `-d` flag do in `docker compose up -d`?$$,
         $$`-d` is detached mode: the containers run in the background and the command returns. Skipping dependencies is a different flag, `--no-deps`.$$,
         'https://docs.docker.com/reference/cli/docker/compose/up/',
         ARRAY['compose-up', 'cli']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Removes the containers again as soon as they stop$$, false),
  (1, $$Runs the containers in the background and returns to the shell$$, true),
  (2, $$Skips starting any services that the named services depend on$$, false),
  (3, $$Rebuilds the images without using the build cache$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'top-level-volumes', 'easy',
         $$In a Compose file, what does an entry such as `pgdata:` under the top-level `volumes:` key do?$$,
         $$It declares a named volume that Compose creates if needed and reuses on later runs. A service still has to opt in by mounting it by name, and it is not external unless marked `external: true`.$$,
         'https://docs.docker.com/reference/compose-file/volumes/',
         ARRAY['compose', 'volumes']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It mounts the volume into every service automatically$$, false),
  (1, $$It marks the volume as managed outside Compose, so Compose never creates it$$, false),
  (2, $$It makes Compose delete the volume each time `docker compose down` runs$$, false),
  (3, $$It declares a named volume that services can mount by name$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pin-version-tag-not-latest', 'medium',
         $$Why is `image: postgres:16.4` generally a safer choice in a Compose file than `image: postgres:latest`?$$,
         $$Tags are mutable: a publisher can repoint any tag, and `latest` is routinely moved to new major releases. A specific version tag keeps pulls on a known release, but it is still not immutable the way a digest is.$$,
         'https://docs.docker.com/build/building/best-practices/',
         ARRAY['images', 'tags', 'reproducibility']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Compose refuses to start any image whose tag is `latest`$$, false),
  (1, $$A version tag keeps pulls on a known release, while `latest` can be repointed at any time$$, true),
  (2, $$A version tag makes the image content immutable, so it can never change$$, false),
  (3, $$Version tags download faster because Docker skips digest checks for them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'restart-unless-stopped', 'medium',
         $$What is the difference between the restart policies `always` and `unless-stopped`?$$,
         $$Both restart a container that exits. If you stopped the container by hand, `unless-stopped` keeps it stopped even when the daemon restarts, whereas `always` brings it back at that point.$$,
         'https://docs.docker.com/engine/containers/start-containers-automatically/',
         ARRAY['restart', 'containers']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`unless-stopped` restarts only after a non-zero exit code, while `always` restarts after any exit$$, false),
  (1, $$`always` gives up after three attempts, while `unless-stopped` retries forever$$, false),
  (2, $$`unless-stopped` also restarts the container when its health check fails$$, false),
  (3, $$After a manual stop, `unless-stopped` stays stopped when the daemon restarts, while `always` restarts it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ports-bind-loopback', 'medium',
         $$Which `ports` entry publishes container port 5432 so that it is reachable only from the Docker host itself?$$,
         $$Without a host IP, Docker binds the published port on all host addresses, so the service is reachable from the network. Putting `127.0.0.1` in front limits access to the host.$$,
         'https://docs.docker.com/engine/network/port-publishing/',
         ARRAY['ports', 'security', 'networking']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`"127.0.0.1:5432:5432"`$$, true),
  (1, $$`"5432:5432"`$$, false),
  (2, $$`"0.0.0.0:5432:5432"`$$, false),
  (3, $$`"5432:5432/tcp"`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'container-port-vs-host-port', 'medium',
         $$A service `db` publishes `"127.0.0.1:5433:5432"`. Which address should another container on the same Compose network use to reach it?$$,
         $$Traffic between services on the Compose network uses the container port (`5432`) and the service name. The host side of the mapping is only used by clients outside that network.$$,
         'https://docs.docker.com/compose/how-tos/networking/',
         ARRAY['ports', 'networking', 'compose']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`127.0.0.1:5433`$$, false),
  (1, $$`db:5433`$$, false),
  (2, $$`db:5432`$$, true),
  (3, $$`localhost:5432`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'container-name-no-scaling', 'medium',
         $$What is a practical drawback of setting `container_name` on a Compose service?$$,
         $$A fixed name must be unique on the host, so Compose will not run more than one container for that service. Scaling it to several replicas therefore fails.$$,
         'https://docs.docker.com/reference/compose-file/services/',
         ARRAY['compose', 'container-name', 'scaling']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The container can no longer join any network$$, false),
  (1, $$Compose cannot scale the service beyond a single container$$, true),
  (2, $$The service's volumes are removed whenever `docker compose down` runs$$, false),
  (3, $$The service's restart policy is silently ignored$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'down-v-removes-volumes', 'medium',
         $$What does adding `-v` to `docker compose down` do?$$,
         $$`-v` also removes the named volumes declared in the Compose file's `volumes` section, plus anonymous volumes attached to the containers. Volumes marked external are never removed, and images are only removed with `--rmi`.$$,
         'https://docs.docker.com/reference/cli/docker/compose/down/',
         ARRAY['volumes', 'compose-down', 'data-loss']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Removes the named volumes declared in the Compose file as well$$, true),
  (1, $$Removes the images that the services used$$, false),
  (2, $$Removes the host directories used as bind mounts$$, false),
  (3, $$Removes volumes marked `external: true` as well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interp-colon-dash-empty', 'medium',
         $$In a Compose file, `${DB_PORT:-5432}` is evaluated while the variable `DB_PORT` is set to an empty string. What does it produce?$$,
         $$With the `:-` form, the default is used when the variable is unset or empty. Compose does not raise an error here, and it only substitutes the literal text when no interpolation happens at all.$$,
         'https://docs.docker.com/compose/how-tos/environment-variables/variable-interpolation/',
         ARRAY['compose', 'variables', 'interpolation']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An empty string$$, false),
  (1, $$An error that stops Compose$$, false),
  (2, $$The literal text `${DB_PORT:-5432}`$$, false),
  (3, $$`5432`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interp-shell-beats-dotenv', 'medium',
         $$A `.env` file next to a Compose file contains `APP_PORT=8000`, and the shell has `APP_PORT=9000` exported. Which value does Compose use for `${APP_PORT}` in the Compose file?$$,
         $$For interpolation, variables from the shell environment take precedence over values from `--env-file` or the project's `.env` file. The `.env` file only supplies values that the shell does not set.$$,
         'https://docs.docker.com/compose/how-tos/environment-variables/variable-interpolation/',
         ARRAY['compose', 'env-file', 'precedence']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`8000`, because the `.env` file is read last and overrides the shell$$, false),
  (1, $$Neither, because only variables listed under `environment:` are interpolated$$, false),
  (2, $$`9000`, because shell variables win over the `.env` file$$, true),
  (3, $$Compose stops with a conflict error$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'depends-on-service-healthy', 'medium',
         $$What does `depends_on` with `condition: service_healthy` do?$$,
         $$Compose waits until the dependency's health check reports healthy before creating the dependent service. The dependency must define a health check, otherwise there is no health status to wait for.$$,
         'https://docs.docker.com/compose/how-tos/startup-order/',
         ARRAY['depends-on', 'healthcheck', 'startup-order']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Restarts the dependency whenever its health check fails$$, false),
  (1, $$Starts the dependent service only after the dependency's health check passes$$, true),
  (2, $$Starts the dependent service as soon as the dependency container is running$$, false),
  (3, $$Starts the dependent service only after the dependency exits successfully$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'healthcheck-string-is-cmd-shell', 'medium',
         $$In a Compose healthcheck, `test: pg_isready -U app` is written as a plain string instead of a list. How does Compose treat it?$$,
         $$A string `test` is equivalent to `["CMD-SHELL", "..."]`, so the command runs through the container's default shell. The list form with `CMD` runs the program directly, without a shell.$$,
         'https://docs.docker.com/reference/compose-file/workload-spec/',
         ARRAY['healthcheck', 'compose', 'shell']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Like `CMD-SHELL` followed by the string, run through the container's default shell$$, true),
  (1, $$Like `CMD` followed by the string, run directly without any shell$$, false),
  (2, $$Like `NONE`, which disables the health check$$, false),
  (3, $$As an error, because `test` must always be a list$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'secrets-persist-in-image', 'medium',
         $$Why should a secret such as an API key not be passed into an image build with `ARG` or `ENV`?$$,
         $$Build arguments and environment variables persist in the final image, so anyone who can pull or inspect it can read the value. Secret mounts expose a secret to one build step without storing it in the image.$$,
         'https://docs.docker.com/build/building/secrets/',
         ARRAY['secrets', 'security', 'images']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Docker rejects any build where a variable name looks like a key$$, false),
  (1, $$They are only readable by root, which breaks images that run as another user$$, false),
  (2, $$They are stripped before the build starts, so the value is always empty$$, false),
  (3, $$The value persists in the final image, where anyone with the image can read it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'healthcheck-timeout-fails', 'medium',
         $$What happens when a single health check command runs for longer than the configured `timeout`?$$,
         $$A check that exceeds the timeout is counted as failed, and the command is killed. The `interval` setting only controls how often checks are started.$$,
         'https://docs.docker.com/reference/dockerfile/',
         ARRAY['healthcheck', 'timeout']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Docker waits for it to finish, however long it takes$$, false),
  (1, $$That check counts as a failure and the command is killed$$, true),
  (2, $$Docker restarts the container immediately$$, false),
  (3, $$The check is skipped and the status stays unchanged$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'healthcheck-start-period', 'hard',
         $$What does a health check's `start_period` setting do?$$,
         $$It gives a slow-starting container time to initialise: failures during that window do not count towards the `retries` limit. It does not delay the container's main process, and it is unrelated to how long a single check may run.$$,
         'https://docs.docker.com/reference/dockerfile/',
         ARRAY['healthcheck', 'start-period']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Delays launching the container's main process by that amount of time$$, false),
  (1, $$Sets the maximum time a single check command may run$$, false),
  (2, $$Failed checks during that window do not count towards the retry limit$$, true),
  (3, $$Sets how long Docker waits between restarts of an unhealthy container$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pg-env-only-empty-datadir', 'hard',
         $$A Postgres container was first started on a new data volume with `POSTGRES_PASSWORD=old`. Later the variable is changed to `new` and the container is recreated on the same volume. What happens to the existing database's password?$$,
         $$The image's setup variables, and its init scripts, only take effect when the data directory is empty. With an already initialised volume they are ignored, so the password must be changed inside the database or the volume recreated.$$,
         'https://hub.docker.com/_/postgres',
         ARRAY['postgres', 'volumes', 'initialization']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is updated to `new` when the container starts$$, false),
  (1, $$It stays `old`, because the variable is only applied to an empty data directory$$, true),
  (2, $$The container refuses to start because the values differ$$, false),
  (3, $$It is updated only if `POSTGRES_USER` is changed at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pg-major-upgrade-volume', 'hard',
         $$A stack runs `postgres:16` with a named volume. Changing the tag to `postgres:17` and recreating the container on the same volume is risky. Why?$$,
         $$Major PostgreSQL releases can change the internal data storage format, so an old data directory is not simply reusable. You upgrade with a dump and restore or with `pg_upgrade`, whereas minor releases keep the format.$$,
         'https://www.postgresql.org/docs/current/upgrading.html',
         ARRAY['postgres', 'upgrade', 'volumes']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Compose deletes named volumes whenever the image tag changes$$, false),
  (1, $$The new image ignores any volume mounted at its data directory$$, false),
  (2, $$Major versions share one storage format, so only role passwords need resetting$$, false),
  (3, $$Major versions may change the on-disk format, so the old data needs a dump and restore or `pg_upgrade`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interp-dash-vs-colon-dash', 'hard',
         $$The variable `VAR` is set to an empty string. What do `${VAR-fallback}` and `${VAR:-fallback}` produce, in that order?$$,
         $$The `-` form substitutes the default only when the variable is unset, so an empty value stays empty. The `:-` form also substitutes it when the value is empty.$$,
         'https://docs.docker.com/compose/how-tos/environment-variables/variable-interpolation/',
         ARRAY['compose', 'variables', 'interpolation']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`fallback` and an empty string$$, false),
  (1, $$`fallback` and `fallback`$$, false),
  (2, $$An empty string and `fallback`$$, true),
  (3, $$An empty string and an empty string$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'environment-beats-env-file', 'hard',
         $$A variable `LOG_LEVEL` is set to `debug` in a service's `env_file`, to `info` in its `environment:` mapping and to `warn` by an `ENV` instruction in the image. Which value does the container get?$$,
         $$A value set with the `environment` attribute takes precedence over one that only comes from `env_file`, and both override the image's `ENV` default.$$,
         'https://docs.docker.com/compose/how-tos/environment-variables/envvars-precedence/',
         ARRAY['compose', 'environment', 'precedence']
  FROM topics WHERE slug = 'docker-compose'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`info`$$, true),
  (1, $$`debug`$$, false),
  (2, $$`warn`$$, false),
  (3, $$None: Compose reports a conflict and stops$$, false)
) AS v(position, text, is_correct);
