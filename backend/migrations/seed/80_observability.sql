INSERT INTO topics (slug, title, path, description) VALUES ('observability', $$Observability: logs, metrics and traces$$, ARRAY['Software engineering', 'System design'], $$How to see what a running system is doing: what logs, metrics, traces and profiles each show, counters, gauges and histograms, percentiles, labels, sampling, the golden signals, service level objectives and error budgets, alerts that deserve attention, checks from outside, and learning from incidents without blame.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trace-shows-where-time-went', 'easy',
         $$One request passes through six services and is slow. Which kind of data best shows how much of the time was spent in each of them?$$,
         $$A trace follows one request through the whole system. It is made of spans, one for each piece of work, with a start time and a length.$$,
         'https://opentelemetry.io/docs/concepts/observability-primer/#understanding-distributed-tracing',
         ARRAY['traces', 'signals']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A count of all requests per service$$, false),
  (1, $$A log line from the start of the request$$, false),
  (2, $$A health check of each of the services$$, false),
  (3, $$A trace of that request$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gauge-goes-down', 'easy',
         $$A counter is a metric that only goes up, apart from starting again at zero after a restart. A gauge can go up and down. Which of these needs a gauge?$$,
         $$The number in progress falls whenever a request ends. The others are running totals, which can only grow.$$,
         'https://prometheus.io/docs/concepts/metric_types/#gauge',
         ARRAY['metrics', 'counters', 'gauges']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Requests that are in progress now$$, true),
  (1, $$Requests that have been answered so far$$, false),
  (2, $$Errors that have been returned so far$$, false),
  (3, $$Bytes that have been sent so far$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'structured-logs', 'easy',
         $$What is the main advantage of log records with named fields, such as `status=500` and `route=/pay`, over free sentences?$$,
         $$To get a value out of a sentence, a program has to match its exact wording, which breaks when the wording changes. Fields with fixed names and types avoid this.$$,
         'https://opentelemetry.io/docs/concepts/signals/logs/#structured-logs',
         ARRAY['structured-logs']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Programs can write them without using any disk space$$, false),
  (1, $$They show how one request moved between services$$, false),
  (2, $$Programs can search, count and group them by field$$, true),
  (3, $$They need no agreement on what the fields are called$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'request-id-in-logs', 'easy',
         $$Several services write to one shared log store, and many requests are handled at the same time. What is the reliable way to find all the log lines of one request?$$,
         $$The ID is created when the request arrives and is sent along with each call to another service. It is often called a correlation ID, and every service writes it in its log lines.$$,
         'https://microsoft.github.io/code-with-engineering-playbook/observability/correlation-id/#solution',
         ARRAY['correlation-ids', 'logs']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By the time, as lines of one request are written together$$, false),
  (1, $$By an ID that the request takes along to every service$$, true),
  (2, $$By the order, as each request ends before the next begins$$, false),
  (3, $$By the name of the server, as it is in every line$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'objective-or-agreement', 'easy',
         $$A team aims for 99.9% of requests to succeed. This target is a service level objective (SLO). What would a service level agreement (SLA) add?$$,
         $$An SLA is a contract with users, for example with money back if the target is missed. The measured share of successful requests is the service level indicator (SLI).$$,
         'https://sre.google/sre-book/service-level-objectives/#agreements-q8sZhAcV',
         ARRAY['slo', 'sla']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A promise to users, with consequences if it is broken$$, true),
  (1, $$A stricter target, such as 99.99% instead of 99.9%$$, false),
  (2, $$A graph that shows the measured figure over time$$, false),
  (3, $$An alert that goes off when the target is in danger$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'wake-for-symptoms', 'easy',
         $$Which of these is the best reason to wake an engineer in the middle of the night?$$,
         $$Failing requests are a symptom: users are being hurt now. The others may be causes of trouble or may mean nothing, so they can wait until someone is at work.$$,
         'https://prometheus.io/docs/practices/alerting/#what-to-alert-on',
         ARRAY['alerting', 'symptoms']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One server's processor is 90% busy$$, false),
  (1, $$One of twenty servers was restarted and works again$$, false),
  (2, $$One nightly report took longer than last week$$, false),
  (3, $$One in ten requests from users is failing$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'blameless-review', 'easy',
         $$An engineer types one wrong command, and the site goes down. What does a blameless review of the incident try to find out?$$,
         $$People who fear punishment hide their mistakes, and then nobody learns from them. You cannot fix people, but you can fix tools, checks and processes.$$,
         'https://sre.google/sre-book/postmortem-culture/#googles-postmortem-philosophy',
         ARRAY['incident-review']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Why this engineer was less careful than the others$$, false),
  (1, $$Why one wrong command was able to do so much harm$$, true),
  (2, $$Whether the engineer should lose the right to run commands$$, false),
  (3, $$Whether users noticed, as there is nothing to learn otherwise$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'saturation', 'easy',
         $$The monitoring of a service often starts with four "golden signals": latency, traffic, errors and saturation. What does saturation tell you?$$,
         $$It looks at the resource that is most likely to run out, such as memory or disk. Many systems get slower well before they are completely full.$$,
         'https://sre.google/sre-book/monitoring-distributed-systems/#xref_monitoring_golden-signals',
         ARRAY['golden-signals', 'dashboards']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many requests come in per second$$, false),
  (1, $$How long a typical request takes$$, false),
  (2, $$How close the service is to its limits$$, true),
  (3, $$How many of the requests go wrong$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'few-requests-at-night', 'medium',
         $$An alert fires when more than 5% of the requests in the last hour have failed. It works well by day, but at night the service gets only ten requests an hour. What goes wrong at night?$$,
         $$One failure in ten is 10%, but a single request can fail for reasons that do not matter. A longer window helps, and so do regular test requests that add to the traffic.$$,
         'https://sre.google/workbook/alerting-on-slos/#low-traffic-services-and-error-budget-alerting',
         ARRAY['alerting', 'low-traffic']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A single failed request is enough to make it fire$$, true),
  (1, $$It can no longer fire, however many requests fail$$, false),
  (2, $$It fires every night, even if no request has failed$$, false),
  (3, $$It fires only after half of the requests have failed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'average-hides-slow-requests', 'medium',
         $$The average response time of a site is almost the same as last month, yet more users complain that it is slow. How can both be true?$$,
         $$If 1 request in 100 takes ten times as long as the rest, the average rises by only 9%. A high percentile, such as the 99th, is a better guide to the slowest requests.$$,
         'https://sre.google/sre-book/service-level-objectives/#aggregation-1Ls9hQin',
         ARRAY['percentiles', 'latency']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An average always leaves out the slowest requests$$, false),
  (1, $$An average counts failed requests but not slow ones$$, false),
  (2, $$A few very slow requests hardly change the average$$, true),
  (3, $$A few very slow requests make the average go down$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'logs-grow-with-traffic', 'medium',
         $$A service writes one log line for each request. It also counts all requests in one counter, whose value is stored once a minute. Traffic grows tenfold. What happens to the amount of data stored per day?$$,
         $$A log records each event, so it grows with the traffic. A metric sums the events up into one number, which is stored as often as before, however large it is.$$,
         'https://peter.bourgon.org/blog/2017/02/21/metrics-tracing-and-logging.html',
         ARRAY['logs', 'metrics', 'cost']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both the log and the counter data grow about tenfold$$, false),
  (1, $$The log grows about tenfold, the counter data hardly at all$$, true),
  (2, $$The counter data grows about tenfold, the log hardly at all$$, false),
  (3, $$Neither grows much, as there is still only one service$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'labels-multiply', 'medium',
         $$A metrics system stores a separate series for each combination of label values. A metric has 200 series. You add a label that can have 10 values. How many series can there be now?$$,
         $$Each of the 200 can appear with each of the 10 values. A label with a few values is cheap, but one with a new value for each user or address can swamp the system.$$,
         'https://prometheus.io/docs/practices/naming/#labels',
         ARRAY['cardinality', 'metrics']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Up to 210$$, false),
  (1, $$Still only 200$$, false),
  (2, $$No more than 20$$, false),
  (3, $$Up to 2,000$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'error-budget', 'medium',
         $$The goal is that 99.9% of the requests in a month succeed. The service gets a million requests in that month. What is its error budget?$$,
         $$The budget is what the goal leaves over: 0.1% of the requests. While some of it is left, a team can take risks such as new releases. When it is used up, reliability comes first.$$,
         'https://sre.google/sre-book/embracing-risk/#forming-your-error-budget-vJs8iDio',
         ARRAY['error-budget', 'slo']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$100 failed requests$$, false),
  (1, $$1,000 failed requests$$, true),
  (2, $$10,000 failed requests$$, false),
  (3, $$No failed requests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'red-and-use', 'medium',
         $$One checklist for monitoring is RED: rate, errors and duration. Another is USE: utilisation, saturation and errors. What is each of them best suited to?$$,
         $$RED shows what the users of a service experience. USE shows whether a part such as a processor, disk or network link is running out. The two go well together.$$,
         'https://grafana.com/blog/the-red-method-how-to-instrument-your-services/#the-red-method',
         ARRAY['red-method', 'use-method']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$RED suits services that answer requests, and USE suits hardware$$, true),
  (1, $$RED suits hardware, and USE suits services that answer requests$$, false),
  (2, $$RED suits systems under test, and USE suits systems in real use$$, false),
  (3, $$RED suits what is written to logs, and USE suits traces$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'beyond-known-problems', 'medium',
         $$Monitoring often means watching for problems that you thought of in advance. What more does observability aim at?$$,
         $$A new kind of problem has no graph or alert of its own yet. If the system already sends out rich enough data, you can still find out what is happening without changing the code first.$$,
         'https://opentelemetry.io/docs/concepts/observability-primer/#what-is-observability',
         ARRAY['observability', 'monitoring']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Repairing all known problems without the help of a person$$, false),
  (1, $$Showing all the data about a system on a single screen$$, false),
  (2, $$Predicting every failure of a system before it takes place$$, false),
  (3, $$Explaining new problems from the data that the system sends out$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'histogram-range', 'medium',
         $$A histogram counts requests in three ranges: under 100 ms, 100 ms to 1 s, and over 1 s. The 99th percentile falls in the middle range. What do you know about its value?$$,
         $$A histogram keeps only the number of requests in each range, so any single figure is an estimate. Narrower ranges near the values that matter make it more accurate.$$,
         'https://prometheus.io/docs/practices/histograms/#errors-of-quantile-estimation',
         ARRAY['histograms', 'percentiles']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That it is 550 ms, the middle of the range$$, false),
  (1, $$That it is just under 1 s, the end of the range$$, false),
  (2, $$Only that it lies between 100 ms and 1 s$$, true),
  (3, $$That 99% of the requests took over 100 ms$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alert-without-action', 'medium',
         $$An alert goes off several times a week, and nobody ever needs to do anything about it. What is the best response?$$,
         $$People who get many useless alerts begin to skim or ignore them all, and a real one is then missed. An alert that interrupts someone should need a person to act.$$,
         'https://sre.google/sre-book/being-on-call/#xref_oncall_overload',
         ARRAY['alert-fatigue', 'alerting']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep it, as an alert that is not needed does no harm$$, false),
  (1, $$Change or remove it, as it teaches people to ignore alerts$$, true),
  (2, $$Send it to more people, so that someone looks into it$$, false),
  (3, $$Make it louder, so that it cannot be overlooked$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'percentiles-do-not-average', 'hard',
         $$Ten servers each report the 99th percentile of their own response times. Why is the average of the ten figures not the 99th percentile of the whole service?$$,
         $$A server with a few slow requests would count as much as a busy one. If each server sends a histogram, the counts can be added up first and the percentile worked out from the total.$$,
         'https://prometheus.io/docs/practices/histograms/#overview',
         ARRAY['percentiles', 'histograms']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They have to be added up and not averaged, as each server had only some requests$$, false),
  (1, $$They are all below the real value, as each server sees only a tenth of the requests$$, false),
  (2, $$They do not show how many requests each server had, or how the times were spread$$, true),
  (3, $$They are right for one server, so the highest one is right for the service as a whole$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tail-sampling-cost', 'hard',
         $$Keeping every trace costs too much. You want to keep all the traces that contain an error, and only 1% of the rest. Why is this harder than keeping a random 1% of all traces?$$,
         $$A random choice can be made when the request begins, which is called head sampling. Choosing by the outcome is called tail sampling, and it needs somewhere to store all the data in the meantime.$$,
         'https://opentelemetry.io/docs/concepts/sampling/#tail-sampling',
         ARRAY['sampling', 'traces']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Errors are rare, so far more requests are needed to find even one of them$$, false),
  (1, $$A random choice needs no trace ID, while a choice by error needs a new one$$, false),
  (2, $$A trace with an error has gaps, so its parts can no longer be put together$$, false),
  (3, $$Errors may come late, so the parts of every trace must be held until then$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'burn-rate', 'hard',
         $$The goal is that 99.9% of requests succeed over 30 days. Traffic is steady, and from the first day 1% of requests fail. After how long is the error budget used up?$$,
         $$The goal allows 0.1% to fail, so 1% uses up the budget ten times too fast. This is a burn rate of 10. Alerts on a high burn rate react to the problems that threaten the goal.$$,
         'https://sre.google/workbook/alerting-on-slos/#ways-to-alert-on-significant-events',
         ARRAY['burn-rate', 'error-budget']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$3 days$$, true),
  (1, $$1 day$$, false),
  (2, $$10 days$$, false),
  (3, $$30 days$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fast-failures', 'hard',
         $$A database goes down. At the same moment, the graph of a web service's average response time looks better than ever. What is the most likely reason?$$,
         $$An error page takes far less work than a real answer. This is why the times of failed and successful requests should be shown separately.$$,
         'https://sre.google/sre-book/monitoring-distributed-systems/#xref_monitoring_golden-signals',
         ARRAY['latency', 'errors']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Many requests now wait, and a waiting request counts as zero$$, false),
  (1, $$Many requests now fail at once, and these are counted too$$, true),
  (2, $$The database had a graph of its own, which has now stopped$$, false),
  (3, $$The web service has more free memory without the database$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'not-one-hundred-percent', 'hard',
         $$Why is 100% rarely a sensible reliability target for an online service?$$,
         $$A user's own phone and network fail more often than a very reliable service does. Each further step costs more and leaves less room for new features.$$,
         'https://sre.google/sre-book/embracing-risk/#chapter_risk-management',
         ARRAY['slo', 'reliability']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Users lose trust in a service that never has any faults$$, false),
  (1, $$It can be reached, but only by services with few users$$, false),
  (2, $$It cannot be reached if the servers are ever updated$$, false),
  (3, $$Users hardly notice the last step, and it costs the most$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'probe-from-outside', 'hard',
         $$The error rate and response times that a service reports about itself look perfect. But a wrong DNS record keeps many users from reaching it. Which check would show the problem?$$,
         $$A service can report only on the requests that reach it. A test from outside, called black-box monitoring, goes the same way as a user's request, so it fails when theirs do.$$,
         'https://sre.google/sre-book/practical-alerting/#black-box-monitoring',
         ARRAY['black-box-monitoring']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Regular test requests sent from outside, as a user would$$, true),
  (1, $$More detailed log lines for every request that arrives$$, false),
  (2, $$A lower limit for the alert on the service's error rate$$, false),
  (3, $$A health check in which the server calls itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'short-window-in-alert', 'hard',
         $$An alert fires while the error rate over the last hour is too high. Why might you add the condition that the last five minutes must be too high as well?$$,
         $$After a bad spell, the figure for the hour stays high long after the errors have stopped. The short window shows whether the problem is still going on.$$,
         'https://sre.google/workbook/alerting-on-slos/#ways-to-alert-on-significant-events',
         ARRAY['alerting', 'burn-rate']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The alert then fires before the first errors take place$$, false),
  (1, $$The alert then also finds errors that are few but steady$$, false),
  (2, $$The alert then stops soon after the errors have stopped$$, true),
  (3, $$The alert then no longer needs a target for the service$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'profile-shows-little', 'hard',
         $$A request takes two seconds. A profile of the processor time that the program uses shows only 20 milliseconds for this request. What follows?$$,
         $$A processor profile sees only code that is running. The rest of the time has to be looked for in what the program waits for, and a faster processor would hardly help.$$,
         'https://www.brendangregg.com/offcpuanalysis.html#Introduction',
         ARRAY['profiling', 'latency']
  FROM topics WHERE slug = 'observability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It was mostly computing, but in code from a library$$, false),
  (1, $$It was mostly waiting, for example for a lock or a disk$$, true),
  (2, $$It would take about one second on a processor twice as fast$$, false),
  (3, $$It was measured wrongly, as the two times must be equal$$, false)
) AS v(position, text, is_correct);
