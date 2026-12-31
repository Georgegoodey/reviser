INSERT INTO topics (slug, title, path, description) VALUES ('distributed-systems', $$Distributed systems: consistency and failure$$, ARRAY['Software engineering', 'System design'], $$How several computers work together when any of them, or the network between them, may fail: timeouts and clocks, leaders and followers, replication lag, quorums, linearisable and eventual consistency, the CAP theorem, consensus, split brain and fencing, delivery guarantees, message logs, sagas, two-phase commit and conflicting writes.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-failure', 'easy',
         $$What is a partial failure in a distributed system?$$,
         $$A single computer usually works or crashes as a whole. In a distributed system one node can be down while the rest carry on, so the software has to be written to cope with that.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=5',
         ARRAY['failure', 'definitions']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A node has stopped after doing only part of its work$$, false),
  (1, $$Some nodes or links have failed while others still work$$, true),
  (2, $$A node has crashed but still has the data on its disk$$, false),
  (3, $$All nodes have failed, but not at the same moment$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stale-follower-read', 'easy',
         $$A user saves a new profile name and reloads the page at once. The old name appears, and a few seconds later the new one. Writes go to a leader database and reads go to a follower. What is the likely cause?$$,
         $$A change takes some time to travel from the leader to a follower. Until it arrives, the same question can get different answers from the two.$$,
         'https://www.postgresql.org/docs/17/hot-standby.html#HOT-STANDBY-USERS',
         ARRAY['replication', 'replication-lag']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The leader had undone the change and made it again$$, false),
  (1, $$The follower had refused a change from the leader$$, false),
  (2, $$The two databases store text in different ways$$, false),
  (3, $$The follower had not yet received the change$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eventual-consistency', 'easy',
         $$What does eventual consistency promise about copies of the same data?$$,
         $$It sets no time limit. Until the copies agree, two readers may get different answers.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=77',
         ARRAY['consistency', 'replication']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If updates stop, all copies will in time hold the same data$$, true),
  (1, $$Every read returns the newest value, whichever copy answers$$, false),
  (2, $$After an update, all copies agree within a few seconds$$, false),
  (3, $$An update reaches either all of the copies or none of them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'split-brain', 'easy',
         $$A network fault cuts a cluster in two, and each half carries on with a leader of its own. Why is this "split brain" dangerous?$$,
         $$Each side takes writes that the other does not know about. When the network is repaired, there are two versions of the data and no simple way to join them.$$,
         'https://sre.google/sre-book/managing-critical-state/#case-study-3-faulty-group-membership-algorithms',
         ARRAY['split-brain', 'leader-election']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two leaders must both stop, so that nobody can read any data$$, false),
  (1, $$The followers get every change twice and run out of space$$, false),
  (2, $$The two leaders may accept changes that contradict each other$$, true),
  (3, $$One leader does the work of both, so requests become slow$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'log-keeps-messages', 'easy',
         $$A traditional queue deletes a message once it has been handled. A message log keeps it for a while, and each consumer remembers its own position in the log. What does the log make possible?$$,
         $$The position is just a number, so moving it back plays the messages again. This helps when a bug in the consumer has been fixed and old messages must be handled once more.$$,
         'https://kafka.apache.org/41/design/design/#consumer-position',
         ARRAY['message-logs', 'queues']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A sender can change a message after sending it$$, false),
  (1, $$A consumer can be sure to see no message twice$$, false),
  (2, $$A message can be stored without using the disk$$, false),
  (3, $$A consumer can go back and read old messages again$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'synchronised-clocks-differ', 'easy',
         $$Two servers regularly set their clocks over the network from the same time service. Is it safe to put their events in order by comparing timestamps?$$,
         $$Network delays vary, so each clock is set with some error. The reply to a message can then carry an earlier timestamp than the message itself.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=33',
         ARRAY['clocks', 'ordering']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as both clocks are set from the same source$$, false),
  (1, $$No, as small differences between the clocks remain$$, true),
  (2, $$Yes, as long as both servers are in one time zone$$, false),
  (3, $$No, as the service gives each server a different time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multi-leader-conflict', 'easy',
         $$With a single leader, every write goes through one node. With several leaders, each accepts writes and passes them on to the others later. Which new problem does this bring?$$,
         $$Neither leader knew about the other write when it accepted its own. The system needs a rule for settling such conflicts.$$,
         'https://sre.google/sre-book/managing-critical-state/#cap-theorem',
         ARRAY['replication', 'conflicts']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No leader can answer a read without asking the others$$, false),
  (1, $$All writes have to stop as soon as one leader has failed$$, false),
  (2, $$Two leaders can change the same record in different ways$$, true),
  (3, $$Every leader can hold only a part of the data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'last-writer-wins', 'easy',
         $$Two clients set the same key to different values at the same time, on different replicas. The replicas settle this by "last writer wins". What happens to the value that loses?$$,
         $$The replicas keep the value with the highest timestamp. This is simple, but an update disappears without a warning, so it suits only data where that does no harm.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=51',
         ARRAY['conflicts', 'replication']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is thrown away, and no one is told of the loss$$, true),
  (1, $$It is kept beside the winner until a user chooses$$, false),
  (2, $$It is merged with the winner into a new value$$, false),
  (3, $$It is sent back to its client to be tried again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-reply-within-timeout', 'medium',
         $$A node asks another for a sign of life and gets no reply within ten seconds. What does it know for certain?$$,
         $$A crashed node, a slow node, a lost message and a late message all look the same from outside. A system that replaces a "dead" node has to cope if it turns out to be alive.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=23',
         ARRAY['timeouts', 'failure-detection']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That the other node has crashed or been shut down$$, false),
  (1, $$That the network between the two nodes is broken$$, false),
  (2, $$Only that no reply has reached it in that time$$, true),
  (3, $$That the other node is running but is overloaded$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linearisability', 'medium',
         $$What does linearisability promise about a store that keeps several copies of its data?$$,
         $$Users cannot tell that there is more than one copy, although the copies themselves may differ for a moment.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=70',
         ARRAY['linearisability', 'consistency']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It acts like a single copy: once a write is done, later reads see it or a newer one$$, true),
  (1, $$It acts like a set of mirrors: at any moment, all of the copies hold exactly the same data$$, false),
  (2, $$It acts like a single user: whole transactions run strictly one after another$$, false),
  (3, $$It acts like a cache: a read may be a little old, but never by more than a set time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'confirmed-write-lost', 'medium',
         $$A leader confirms each write before any follower has received it. The leader is then destroyed, and a follower takes its place. What may be lost?$$,
         $$This is asynchronous replication. With synchronous replication, the leader waits for a follower before it confirms a write. That is safer but makes each write slower.$$,
         'https://www.postgresql.org/docs/17/warm-standby.html#SYNCHRONOUS-REPLICATION',
         ARRAY['replication', 'durability']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only writes that had not yet been confirmed$$, false),
  (1, $$Nothing, as clients keep a copy of each write$$, false),
  (2, $$All writes that were ever sent to the old leader$$, false),
  (3, $$Some writes that clients have been told are safe$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cap-healthy-network', 'medium',
         $$What does the CAP theorem say about a replicated system while its network is working normally?$$,
         $$The choice between up-to-date answers and an answer from every node is forced only while the network is split. The slogan "pick two out of three" hides this.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=76',
         ARRAY['cap', 'consistency', 'availability']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It must give up consistency or availability$$, false),
  (1, $$It can be both consistent and available$$, true),
  (2, $$It must choose two of three properties for good$$, false),
  (3, $$It can be consistent only if it has one leader$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fourth-server', 'medium',
         $$Three servers take decisions by majority vote, so they can go on after one failure. A fourth server is added. How many failures can the group survive now?$$,
         $$Three of the four must be up, so only one may be down. This is why such groups usually have an odd number of servers.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=53',
         ARRAY['quorums', 'consensus']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two, as half of the servers are enough$$, false),
  (1, $$One, as a majority is now three servers$$, true),
  (2, $$Two, as the new server can stand in for any other$$, false),
  (3, $$None, as four servers can be split into equal halves$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'saga-half-done', 'medium',
         $$A saga does one job as a series of local transactions in different services. If a step fails, new transactions undo the effect of the earlier steps. What does a saga lack, compared with a single database transaction?$$,
         $$Each step commits on its own, so its changes are visible before the whole job has finished. Someone may act on a step that is undone later.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/saga#potential-data-anomalies-in-sagas',
         ARRAY['sagas', 'isolation']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Durability: finished steps are lost if a service restarts$$, false),
  (1, $$Any way back: once a step has committed, the job must go on$$, false),
  (2, $$Isolation: others can see the job while it is half done$$, true),
  (3, $$Atomic steps: a step that fails may leave half of its change behind$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'position-saved-first', 'medium',
         $$A consumer takes a message from a log, saves its new position and only then handles the message. It crashes between saving and handling. What happens when it starts again?$$,
         $$The saved position says that the message is done, so it may be lost: at-most-once handling. If the position is saved last, nothing is lost, but a message may be handled twice: at-least-once handling.$$,
         'https://kafka.apache.org/41/design/design/#message-delivery-semantics',
         ARRAY['delivery-guarantees', 'message-logs']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The message is skipped and never handled$$, true),
  (1, $$The message is handled, as it was not marked as done$$, false),
  (2, $$The message is handled twice, once for each start$$, false),
  (3, $$The log waits until someone removes the message$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'effectively-once', 'medium',
         $$A network can lose messages and also their acknowledgements. How can a system still make each message take effect exactly once?$$,
         $$The sender cannot tell a lost message from a lost acknowledgement, so it must be ready to repeat itself. The receiver makes repeats harmless, for example by remembering which message numbers it has seen.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=48',
         ARRAY['delivery-guarantees', 'idempotence']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Send it once only, and wait as long as it takes for the acknowledgement$$, false),
  (1, $$Send it again until it is acknowledged, with a new number each time$$, false),
  (2, $$Send two copies at once, and act on each copy that arrives$$, false),
  (3, $$Send it again until it is acknowledged, and ignore repeats on arrival$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'order-within-key', 'medium',
         $$Many workers share a stream of messages. Messages about the same customer must be handled in order. What is the usual solution?$$,
         $$Order is kept within each customer, while different customers are handled in parallel. The choice of key, here the customer, decides how far the work can be spread.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/sequential-convoy#solution',
         ARRAY['ordering', 'partitioning']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Send all messages of one customer to the same worker$$, true),
  (1, $$Send each message to whichever worker is free first$$, false),
  (2, $$Send every message to all workers, and keep the fastest result$$, false),
  (3, $$Send all messages of all customers to a single worker$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lamport-larger-number', 'hard',
         $$Each node has a counter that goes up with every event. Each message carries the sender's number, and the receiver moves its own counter past it. Event A has number 3. Event B, on another node, has number 7. What follows?$$,
         $$This is a Lamport clock. A cause always has a smaller number than its effect, so B cannot be the cause of A. But a smaller number alone does not show that there is any link.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=36',
         ARRAY['logical-clocks', 'causality']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A caused B, through at least one message$$, false),
  (1, $$A took place earlier than B in real time$$, false),
  (2, $$A and B have no link, as they are on different nodes$$, false),
  (3, $$B did not cause A, but A need not have caused B$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quorum-read-goes-back', 'hard',
         $$A value is stored on three replicas. Each read asks any two of them and returns the newer answer. A write is still in progress and has reached only one replica. What can readers get in the meantime?$$,
         $$It depends on whether a read happens to ask the replica that has the new value. So one reader can see the new value and a later reader the old one, and asking a majority is not enough to make a store linearisable.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=72',
         ARRAY['quorums', 'linearisability']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Always the old value, as the write has not been confirmed yet$$, false),
  (1, $$The new value in one read and the old value in the next$$, true),
  (2, $$Always the new value, as two replicas out of three are a majority$$, false),
  (3, $$No value at all, as reads have to wait until the write is done$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'old-leader-needs-majority', 'hard',
         $$A consensus group's leader is cut off from the others, and they elect a new one. The old leader does not know this and still tries to lead. Why does this do no harm?$$,
         $$Two nodes may well believe that they lead at the same time. It is safe because winning an election is not enough: every single decision needs a majority as well.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=60',
         ARRAY['consensus', 'leader-election']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It loses its role at the moment that a new vote begins$$, false),
  (1, $$It has no copy of the log, so it has nothing to send$$, false),
  (2, $$Each decision needs a majority, which it cannot get$$, true),
  (3, $$The others obey both leaders and merge what they decide$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fencing-token', 'hard',
         $$A worker holds a lock that expires after a set time. The worker freezes, the lock expires, and a second worker takes it and writes to a file store. The first one wakes up and sends its write too. How does a fencing token prevent damage?$$,
         $$The store has to make this check, because the first worker does not know that it was frozen. Even if it checked the lock just before writing, it could freeze again after the check.$$,
         'https://martin.kleppmann.com/2016/02/08/how-to-do-distributed-locking.html#making-the-lock-safe-with-fencing',
         ARRAY['fencing', 'locks']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each new lock has a higher number, and the store refuses lower ones$$, true),
  (1, $$The first worker compares the token with the time just before it writes$$, false),
  (2, $$The lock is not passed on until the first worker has given its token back$$, false),
  (3, $$The token makes the lock last until the first worker has finished$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-phase-commit-in-doubt', 'hard',
         $$In two-phase commit, a database has told the coordinator that it is able to commit. The coordinator crashes before this database hears the decision. Why may the database not just undo its part?$$,
         $$After saying yes, it has to be ready for either outcome, so it waits and keeps its locks until the coordinator is back. This is the main weakness of two-phase commit.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=68',
         ARRAY['two-phase-commit', 'atomic-commit']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its changes are already visible to all of its users$$, false),
  (1, $$Its locks were released when it gave its answer$$, false),
  (2, $$Another database may already have been told to commit$$, true),
  (3, $$A coordinator always commits once one database agrees$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'consensus-without-timing', 'hard',
         $$Consensus algorithms such as Raft use timeouts to notice that a leader has failed. The network then becomes far slower than the timeouts allow for. What can suffer?$$,
         $$The nodes may hold one election after another and decide nothing for a while. But the rules that keep decisions safe do not depend on time, so no two nodes ever decide differently.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=58',
         ARRAY['consensus', 'timeouts']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Agreement but not progress: nodes may decide differently$$, false),
  (1, $$Progress but not agreement: decisions may have to wait$$, true),
  (2, $$Both: past decisions may be reversed, and new ones may wait$$, false),
  (3, $$Neither: a majority vote takes the same time on any network$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deletion-marker', 'hard',
         $$Replicas compare their data from time to time, and each copies records that it lacks. A deleted record is not removed but kept with a mark that says "deleted". Why?$$,
         $$A record that is absent looks the same whether it was deleted or never arrived. The mark, called a tombstone, tells the two cases apart.$$,
         'https://www.cl.cam.ac.uk/teaching/2122/ConcDisSys/dist-sys-notes.pdf#page=50',
         ARRAY['replication', 'conflicts']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A user who made the deletion could otherwise not take it back$$, false),
  (1, $$The records after it would otherwise lose their timestamps$$, false),
  (2, $$The replicas could otherwise not tell which of them is the leader$$, false),
  (3, $$A replica that missed the deletion could otherwise bring it back$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cap-strict-availability', 'hard',
         $$A network fault cuts one replica off from the other two. Those two go on serving most users. The third is running, but it refuses all requests so that it never gives old data. Is this system "available" in the sense of the CAP theorem?$$,
         $$The theorem's meaning is much stricter than "little downtime". A system can fail this test and still serve nearly all of its users.$$,
         'https://martin.kleppmann.com/2015/05/11/please-stop-calling-databases-cp-or-ap.html#cap-uses-very-narrow-definitions',
         ARRAY['cap', 'availability']
  FROM topics WHERE slug = 'distributed-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, as every node that has not failed would have to answer$$, true),
  (1, $$No, as the replicas no longer all hold the same data$$, false),
  (2, $$Yes, as a majority of the nodes still give answers$$, false),
  (3, $$Yes, as no user is ever given an answer that is wrong$$, false)
) AS v(position, text, is_correct);
