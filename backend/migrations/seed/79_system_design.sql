INSERT INTO topics (slug, title, path, description) VALUES ('system-design', $$Scaling, caching and load balancing$$, ARRAY['Software engineering', 'System design'], $$How to keep a service fast and available as its load grows: latency and throughput, queues and busy servers, bottlenecks, scaling out, stateless servers, load balancing and health checks, caches, consistent hashing, hot keys, read replicas, rate limits, backpressure and load shedding, redundancy, and planning spare capacity.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'latency-and-throughput', 'easy',
         $$After a change, a service completes twice as many requests per second, but each request still takes 200 milliseconds. What has improved?$$,
         $$Throughput is how much work gets done in a given time. Latency is how long one request takes. Handling more requests side by side raises the first without changing the second.$$,
         'https://sre.google/sre-book/service-level-objectives/#indicators-o8seIAcZ',
         ARRAY['latency', 'throughput']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its latency, but not its throughput$$, false),
  (1, $$Both its latency and its throughput$$, false),
  (2, $$Its throughput, but not its latency$$, true),
  (3, $$Neither, as each request takes as long as before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bottleneck', 'easy',
         $$A site's database is working at its limit, while its web servers are half idle. You double the number of web servers. What happens to the number of requests that the site can handle?$$,
         $$The slowest part, the bottleneck, limits the whole system. More of anything else does not help, and extra web servers may even put more pressure on the database.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/guide/design-principles/scale-out#recommendations',
         ARRAY['bottlenecks', 'scaling']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does not rise, as the database still sets the limit$$, true),
  (1, $$It doubles, as each web server has a fixed capacity$$, false),
  (2, $$It rises a little, as the database now has less to do$$, false),
  (3, $$It doubles, but only while the web servers are half idle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'scaling-out', 'easy',
         $$Scaling up means moving to a bigger machine. Scaling out means adding more machines. What can scaling out offer that scaling up cannot?$$,
         $$If the machines that remain have enough capacity, the work goes on. In return, the software has to be built so that any machine can take any request.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/guide/design-principles/scale-out#recommendations',
         ARRAY['scaling', 'redundancy']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each request is handled by a faster processor$$, false),
  (1, $$The software can stay as it is, whatever it does$$, false),
  (2, $$All of the data can be kept in one place$$, false),
  (3, $$The service can go on when one machine fails$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stateless-servers', 'easy',
         $$Several web servers stand behind a load balancer. Why are users' sessions often kept in a shared store and not in each server's own memory?$$,
         $$A server that keeps nothing important in its memory is called stateless. Such servers can be added, replaced or restarted without anyone losing a session.$$,
         'https://12factor.net/processes',
         ARRAY['stateless-services', 'load-balancing']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading from a shared store is faster than reading memory$$, false),
  (1, $$Any server can then handle any request from any user$$, true),
  (2, $$Each user then always comes back to the same server$$, false),
  (3, $$The load balancer can then answer requests by itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'new-name-for-new-content', 'easy',
         $$A content delivery network (CDN) and users' browsers keep copies of `logo.png` for a month. The page that shows it is never cached. You change the picture. What makes sure that every visitor gets the new one at once?$$,
         $$Copies that are already stored stay valid until they expire, and you cannot reach those in browsers. A new address has no old copies, so everyone has to fetch it.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching#cache_busting',
         ARRAY['cdn', 'cache-invalidation']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Put the new file on your server under the old name$$, false),
  (1, $$Set a shorter caching time for the file from now on$$, false),
  (2, $$Delete the old file, so that its copies expire at once$$, false),
  (3, $$Give the new file a new name, and use that in the page$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'queue-absorbs-bursts', 'easy',
         $$Orders arrive in short bursts that overload the service that handles them. On average, the service is fast enough. What changes if orders are put in a queue first?$$,
         $$The queue turns bursts into a steady flow, so the service can be sized for the average load and not for the peak. If orders came in faster than that all the time, the queue would only keep growing.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/queue-based-load-leveling#solution',
         ARRAY['queues', 'asynchronous-work']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Orders are handled at the moment they arrive, even in a burst$$, false),
  (1, $$Orders wait their turn, and the service works at its own pace$$, true),
  (2, $$Orders above the limit are dropped, so the service stays fast$$, false),
  (3, $$Orders need less work, as the queue handles part of each one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'single-point-of-failure', 'easy',
         $$Two web servers use one database. Either web server could do all of the work alone. Which part is a single point of failure?$$,
         $$A single point of failure is a part whose loss stops the whole system. One web server can fail without that, but there is nothing to take over from the database.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=22',
         ARRAY['redundancy', 'availability']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The database$$, true),
  (1, $$Each of the web servers$$, false),
  (2, $$The pair of web servers$$, false),
  (3, $$No part, as there are two servers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'graceful-degradation', 'easy',
         $$A shop's home page shows products, prices and personal recommendations. The recommendation service is down. What would graceful degradation mean here?$$,
         $$The core job still works, so losing an extra should not take the whole page down. The page has to be written to expect this and to give up on the missing part quickly.$$,
         'https://docs.aws.amazon.com/wellarchitected/latest/reliability-pillar/rel_mitigate_interaction_failure_graceful_degradation.html#implementation-guidance',
         ARRAY['graceful-degradation']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Showing an error page until the service is back$$, false),
  (1, $$Holding the page back until the service answers$$, false),
  (2, $$Showing the page without recommendations$$, true),
  (3, $$Restarting all services so that they agree again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'littles-law', 'medium',
         $$Requests reach a service at a steady rate. A slow database then makes each request take twice as long, but all of them still finish. What happens to the average number of requests in progress at one time?$$,
         $$By Little's law, the number in progress is the arrival rate times the time that each one takes. This is why a slow dependency can use up all of a service's threads or connections.$$,
         'https://en.wikipedia.org/wiki/Little%27s_law',
         ARRAY['littles-law', 'latency']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays the same$$, false),
  (1, $$It doubles$$, true),
  (2, $$It halves$$, false),
  (3, $$It quadruples$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'availability-in-series', 'medium',
         $$A page can be shown only if three services all work. Each one works 99% of the time, and they fail independently. How often can the page be shown?$$,
         $$The chances multiply, and 0.99 three times gives about 0.97. A system cannot be more available than any part that it needs in order to work.$$,
         'https://docs.aws.amazon.com/whitepapers/latest/availability-and-beyond-improving-resilience/availability-with-dependencies.html#availability-with-dependencies',
         ARRAY['availability', 'dependencies']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 99% of the time$$, false),
  (1, $$About 90% of the time$$, false),
  (2, $$About 99.9% of the time$$, false),
  (3, $$About 97% of the time$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'write-back-cache', 'medium',
         $$A cache in front of a data store uses write-back, not write-through. A write has just been reported as done. What is the state of the data?$$,
         $$Write-back sends the change to the store later, which makes writes quick. Until then, only the cache holds the latest value. Write-through updates both before it reports success.$$,
         'https://en.wikipedia.org/wiki/Cache_(computing)#Write_policies',
         ARRAY['caching', 'write-policies']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The store has the new value, but the cache may still have the old one$$, false),
  (1, $$Both have the new value, as the store was updated before the cache$$, false),
  (2, $$The cache has the new value, but the store may still have the old one$$, true),
  (3, $$Neither has the new value yet, as the write is still in a queue$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'consistent-hashing', 'medium',
         $$Items in a cache are spread over ten servers by the rule `hash(key) mod 10`. An eleventh server is added, and the rule becomes `mod 11`. Which problem appears that consistent hashing would avoid?$$,
         $$Items are then looked for on servers that do not have them, so the cache is almost useless for a while. With consistent hashing, only a small share of the keys move.$$,
         'https://en.wikipedia.org/wiki/Consistent_hashing',
         ARRAY['consistent-hashing', 'sharding']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nearly all keys now belong to a different server$$, true),
  (1, $$The new server gets no keys until the others are full$$, false),
  (2, $$Many different keys now have the same hash$$, false),
  (3, $$All of the keys now belong to the new server$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'token-bucket-size', 'medium',
         $$A rate limiter adds 10 tokens per second to a bucket that can hold 50. Each request uses up one token, and is refused if there is none. What does the size of the bucket decide?$$,
         $$Tokens that are not used are saved, but only until the bucket is full. The rate at which tokens are added sets the long-term average.$$,
         'https://en.wikipedia.org/wiki/Token_bucket#Overview',
         ARRAY['rate-limiting']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many requests get through per second in the long run$$, false),
  (1, $$How many clients can use the service at the same time$$, false),
  (2, $$How big a burst can get through after a quiet time$$, true),
  (3, $$How long a client is banned after a refused request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hot-key', 'medium',
         $$A store holds one copy of each user's data and spreads users over ten servers by a hash of the user ID. One user suddenly gets half of all requests. How much does going to twenty servers relieve the busiest one?$$,
         $$All requests for one key go to the one server that holds it. A hash spreads many keys evenly, but it cannot split a single hot key. Copies of that user's data on several servers would help.$$,
         'https://en.wikipedia.org/wiki/Consistent_hashing#Practical_extensions',
         ARRAY['sharding', 'hot-keys']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A great deal, as each server gets half as many requests$$, false),
  (1, $$Hardly at all, as one server still holds that user$$, true),
  (2, $$A great deal, as the hash spreads that user's requests$$, false),
  (3, $$Not at all, as a hash can only be used with ten servers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'replicas-and-writes', 'medium',
         $$A database has one leader, which takes all the writes. You add five followers that serve reads. What do they not improve?$$,
         $$Every write still goes through the one leader, which then sends it to all the followers. More followers take reads off the leader, but no writes.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=56',
         ARRAY['read-replicas', 'scaling']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many reads the system can answer$$, false),
  (1, $$How likely the data is to survive a disk failure$$, false),
  (2, $$How close the data can be to users far away$$, false),
  (3, $$How many writes per second the system can take$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backpressure', 'medium',
         $$One part of a system produces work faster than the next part can handle it. What does backpressure do about this?$$,
         $$Without it, work piles up in buffers until memory runs out or items are lost. The signal can travel all the way back to the user, who then has to wait.$$,
         'https://www.reactivemanifesto.org/glossary#Back-Pressure',
         ARRAY['backpressure', 'overload']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It tells the producer to slow down$$, true),
  (1, $$It stores all the extra work until the night$$, false),
  (2, $$It makes the slower part skip some of its steps$$, false),
  (3, $$It moves the producer to a machine of its own$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'splitting-a-monolith', 'medium',
         $$Part of a large program is moved into a service of its own. A plain function call becomes a call over the network. What does the calling code have to deal with now?$$,
         $$Inside one process, a call to working code simply returns. Over a network, it is slower and can fail at any time, so the caller needs time limits and a plan for failure. This is a main cost of splitting a program into services.$$,
         'https://martinfowler.com/articles/microservice-trade-offs.html#distribution',
         ARRAY['microservices', 'monolith']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The call can return a result only after the caller has ended$$, false),
  (1, $$The call can be slow or fail, even if both sides are correct$$, true),
  (2, $$The call can be made only from code in the same language$$, false),
  (3, $$The call can no longer return a value, only start some work$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tail-latency-fan-out', 'hard',
         $$A page asks 100 servers at the same time and needs every answer. Each server is fast 99 times out of 100 and slow once, independently of the others. About how often is the page slow?$$,
         $$The page is as slow as its slowest answer, and with 100 chances a slow one is likely: about 63%. This is why rare delays matter so much in large systems.$$,
         'https://www.barroso.org/publications/TheTailAtScale.pdf#page=3',
         ARRAY['tail-latency', 'fan-out']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$More than half of the time$$, true),
  (1, $$About once in 100 times$$, false),
  (2, $$About once in 10,000 times$$, false),
  (3, $$Every single time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'waiting-near-full-load', 'hard',
         $$Requests reach a single server at random moments and wait in line. More and more requests arrive, until the server is busy 90% of the time and not 50% as before. What happens to the average wait in line?$$,
         $$A server with little spare time is slow to catch up after a cluster of arrivals. In the usual model, the wait grows with busy time divided by idle time: 50/50 is 1, but 90/10 is 9.$$,
         'https://en.wikipedia.org/wiki/M/M/1_queue#Response_time',
         ARRAY['queueing', 'utilisation']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It becomes nearly twice as long$$, false),
  (1, $$It hardly changes until the server reaches 100%$$, false),
  (2, $$It becomes many times longer$$, true),
  (3, $$It gets shorter, as the server is idle less often$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'redundancy-common-cause', 'hard',
         $$Two servers each work 99% of the time, and either one is enough. A simple calculation gives 99.99% for the pair. Why is the real figure usually lower?$$,
         $$The calculation multiplies the two chances of failure, which is right only if the failures are independent. Two servers on the same power supply, for example, can fail together.$$,
         'https://en.wikipedia.org/wiki/Redundancy_(engineering)#Calculating_the_probability_of_system_failure',
         ARRAY['redundancy', 'availability']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The pair needs both servers to agree on every answer$$, false),
  (1, $$The two figures should be added up and not multiplied$$, false),
  (2, $$Each server works half as long when the load is shared$$, false),
  (3, $$One cause, such as a bad update, can stop both at once$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deep-health-check', 'hard',
         $$A load balancer removes every web server whose health check fails, with no limit on how many. Every server's check also tests the one database that they all share. The database is down for a minute. What is the danger?$$,
         $$A shared fault makes every check fail, although no web server is broken. Checks of things that belong to one server alone, such as its own disk, rarely fail on many servers at once.$$,
         'https://builder.aws.com/content/3Ev53O39izHCtWLzp4XU6t8PC1O/implementing-health-checks',
         ARRAY['health-checks', 'load-balancing']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One server is removed, and the others cannot carry its load$$, false),
  (1, $$All servers are removed, even for pages that need no database$$, true),
  (2, $$No server is removed, as the web servers themselves still work$$, false),
  (3, $$The database is removed and is not used again when it is back$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'failing-server-attracts-load', 'hard',
         $$A load balancer looks only at how many requests each server has in progress, and picks the server with the fewest. One server breaks and answers everything with an error at once. What happens?$$,
         $$Failing is quicker than doing the work, so the broken server always looks free. The balancer has to take errors into account, for example by counting recent ones as requests in progress.$$,
         'https://sre.google/sre-book/load-balancing-datacenter/#least-loaded-round-robin-WEswh9CN',
         ARRAY['load-balancing', 'health-checks']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gets hardly any requests, as it seems to be the busiest$$, false),
  (1, $$It gets its usual share, as the balancer takes turns$$, false),
  (2, $$It gets no more requests, as errors take it off the list$$, false),
  (3, $$It gets most of the requests, as it always seems free$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'refuse-early', 'hard',
         $$A server gets more requests than it can handle for ten minutes. Why is it better to refuse some of them at once than to hold them all in a very long queue?$$,
         $$The server then spends its time on answers that nobody is waiting for. A short queue and quick refusals, called load shedding, keep the accepted requests fast enough to be useful.$$,
         'https://sre.google/sre-book/addressing-cascading-failures/#xref_cascading-failure_load-shed-graceful-degredation',
         ARRAY['load-shedding', 'queueing']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By the time a queued request is handled, its client may have given up$$, true),
  (1, $$By the time a queue is long, the server cannot take requests out of it$$, false),
  (2, $$A request that has been in a queue takes more work than a new one$$, false),
  (3, $$A request that is refused will not be sent a second time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cold-cache', 'hard',
         $$A cache answers 95% of all reads, and the database answers the rest. The cache restarts empty at a busy time. What does the database face at first?$$,
         $$It normally sees 5 reads in 100, and now it sees all 100. A database that was sized with the cache in mind may fail under this, so the cache has become something that the service cannot do without.$$,
         'https://sre.google/sre-book/addressing-cascading-failures/#slow-startup-and-cold-caching',
         ARRAY['caching', 'hit-rate']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 5% more reads than usual$$, false),
  (1, $$About twice as many reads as usual$$, false),
  (2, $$About 20 times as many reads as usual$$, true),
  (3, $$About 95% more reads than usual$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'capacity-to-lose-a-site', 'hard',
         $$A service runs at three equal sites that share the load evenly. If one site is lost, the other two must be able to carry the peak load. How much of its capacity may each site use at the peak?$$,
         $$Two full sites must equal the work of three, so each of the three may do two thirds of what it could. The spare third is the price of losing a site without trouble.$$,
         'https://builder.aws.com/content/3K9SiqiJ369TGkkGzqPM95BuYWI/static-stability-using-availability-zones',
         ARRAY['capacity-planning', 'redundancy']
  FROM topics WHERE slug = 'system-design'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At most a half$$, false),
  (1, $$At most two thirds$$, true),
  (2, $$At most a third$$, false),
  (3, $$Almost all of it$$, false)
) AS v(position, text, is_correct);
