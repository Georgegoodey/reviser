WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'more-context-is-not-free', 'easy',
         $$A document might be useful, and it still fits in the context window. Why can it be a mistake to add it anyway?$$,
         $$Fitting is not the same as helping. Text that is off the subject uses up tokens, slows the reply and can distract the model from what matters.$$,
         'https://docs.langchain.com/oss/python/concepts/memory#manage-short-term-memory',
         ARRAY['context-budget', 'distraction']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model ignores any text it did not ask for$$, false),
  (1, $$Added text stays in the model for all of its later users$$, false),
  (2, $$It costs tokens and can make the answers worse$$, true),
  (3, $$A model can read only one document in each conversation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'short-vs-long-term-memory', 'easy',
         $$What makes an agent's long-term memory different from its short-term memory?$$,
         $$Short-term memory belongs to one conversation or run. Long-term memory is stored outside it, so facts and preferences can be used again in a later one.$$,
         'https://docs.langchain.com/oss/python/langgraph/persistence#checkpointer-vs-store',
         ARRAY['long-term-memory', 'short-term-memory']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It holds only the current conversation$$, false),
  (1, $$It is stored in the model's weights$$, false),
  (2, $$It can hold only numbers and dates, not ordinary text$$, false),
  (3, $$It is kept from one conversation to the next$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'semantic-memory-fact', 'easy',
         $$An agent stores the note "This customer is allergic to nuts". Which kind of memory is this?$$,
         $$Semantic memory holds facts. Episodic memory holds past events, procedural memory holds how to do things, and working memory holds what is in use at the moment.$$,
         'https://docs.langchain.com/oss/python/concepts/memory#semantic-memory',
         ARRAY['semantic-memory', 'memory-types']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Semantic memory, which holds facts$$, true),
  (1, $$Episodic memory, which holds past events$$, false),
  (2, $$Procedural memory, which holds ways of working$$, false),
  (3, $$Working memory, which holds the current step only$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'progress-notes-outside-context', 'easy',
         $$On a long task, an agent keeps a file that lists its goals and what it has done so far. How does this help?$$,
         $$The context is limited and older messages may be dropped or summarised. A file stays complete, and reading or updating it brings the goals back to the model's attention.$$,
         'https://manus.im/blog/Context-Engineering-for-AI-Agents-Lessons-from-Building-Manus',
         ARRAY['note-taking', 'external-memory']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It no longer has to send any text to the model at each step$$, false),
  (1, $$It makes the context window larger by the size of the file$$, false),
  (2, $$It can read its goals again once old messages are gone$$, true),
  (3, $$It lets the model remember the task without reading the file$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'several-agents-use-more-tokens', 'easy',
         $$Several agents that work together on one job often use more tokens than a single agent would. Why?$$,
         $$Each agent is run with its own prompt, tools and results, and the agents also have to exchange information. The gain in speed or quality has to be worth this extra cost.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/ai-ml/guide/ai-agent-design-patterns#cost-optimization',
         ARRAY['token-cost', 'multi-agent']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each one has to be trained on the job before it can start to work on it$$, false),
  (1, $$A token costs more when two or more agents are running at the same time$$, false),
  (2, $$Each one needs its own instructions and context, and they exchange messages$$, true),
  (3, $$Every agent must repeat the whole job, so that their results can be compared at the end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'handoff-vs-agent-as-tool', 'easy',
         $$A support agent can hand a conversation over to a billing agent, or call the billing agent as a tool. What is the difference?$$,
         $$In a handoff, control moves to the specialist, which then talks to the user. As a tool, the specialist does one bounded job and the first agent stays in charge of the reply.$$,
         'https://openai.github.io/openai-agents-python/multi_agent/#core-sdk-patterns',
         ARRAY['handoffs', 'orchestration']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$After a handoff both agents answer the user; as a tool neither of them does$$, false),
  (1, $$After a handoff the billing agent takes over; as a tool it only returns a result$$, true),
  (2, $$A handoff is always made by a person; a tool call is always made by a model$$, false),
  (3, $$A handoff deletes the conversation; a tool call copies it into long-term memory$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'agent-protocol-purpose', 'easy',
         $$What is the main purpose of an open protocol for communication between agents?$$,
         $$A shared protocol lets agents find each other, exchange messages and follow tasks without custom code for every pair. How each agent works inside does not matter.$$,
         'https://a2a-protocol.org/latest/topics/what-is-a2a/#what-is-a2a',
         ARRAY['agent-protocols', 'interoperability']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To make every agent use the same model and the same framework$$, false),
  (1, $$To let agents from different makers work together$$, true),
  (2, $$To let one agent read the private memory of another agent$$, false),
  (3, $$To merge several agents into one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'vague-delegation', 'easy',
         $$A main agent tells three subagents only to "look into the shortage". Each one starts with an empty context. What is the most likely result?$$,
         $$A subagent knows only what it is told. It needs a clear goal, the limits of its part, useful sources and the form of the answer, or the parts will overlap and leave gaps.$$,
         'https://www.anthropic.com/research/multi-agent-research-system#prompt-engineering-and-evaluations-for-research-agents',
         ARRAY['delegation', 'subagents']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They refuse to start until they have received the full conversation$$, false),
  (1, $$They divide the work fairly, as subagents can see each other's plans$$, false),
  (2, $$They all give the same correct answer, which confirms the result$$, false),
  (3, $$They misread the task, repeat each other's work or leave gaps$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lost-in-the-middle', 'medium',
         $$A long prompt contains one fact that the answer depends on. According to research on long inputs, where is the fact most likely to be overlooked?$$,
         $$Studies found that models often used information best near the start or the end of a long input, and worse in the middle. This is one reason to put key points at the edges, or to repeat them.$$,
         'https://arxiv.org/html/2307.03172#S2.SS3',
         ARRAY['long-context', 'position']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At the very start of the prompt$$, false),
  (1, $$At the very end of the prompt$$, false),
  (2, $$Anywhere, as the position makes no difference$$, false),
  (3, $$In the middle of the prompt$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'drop-what-can-be-fetched-again', 'medium',
         $$An agent must free some space in its context. Which item can it remove with the least risk?$$,
         $$If the address or path stays in the context, the agent can fetch the content again when it needs it. Information that exists nowhere else is lost for good.$$,
         'https://manus.im/blog/Context-Engineering-for-AI-Agents-Lessons-from-Building-Manus',
         ARRAY['context-reduction', 'recoverable-context']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The text of a saved file, if the path to the file is kept$$, true),
  (1, $$A limit that the user gave earlier and that is noted nowhere else$$, false),
  (2, $$The error from an approach that failed, if there is no other record of it$$, false),
  (3, $$The reason for an earlier decision, if only the decision was noted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'load-on-demand-trade-off', 'medium',
         $$Instead of loading all reports at the start, an agent gets a list of titles and a tool that opens one. What is the price of this saving in context?$$,
         $$Looking things up while working takes additional steps, and it depends on the agent choosing well. Some systems therefore load a little key material at the start and leave the rest to be fetched.$$,
         'https://www.anthropic.com/research/effective-context-engineering-for-ai-agents#context-retrieval-and-agentic-search',
         ARRAY['loading-on-demand', 'retrieval']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It uses more context in the end, as every title takes more room than its report$$, false),
  (1, $$It gives older data, as the reports are copied before the run starts$$, false),
  (2, $$It needs a larger model, as small models cannot read lists of titles$$, false),
  (3, $$It takes extra steps, and the agent may fail to open a report it needs$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'memory-in-background', 'medium',
         $$An agent can save new memories before it replies, or leave this to a separate job that runs later. What is the trade-off of the later job?$$,
         $$Deciding what to remember takes time and attention, so moving it out of the reply speeds the reply up. Until the job has run, other conversations do not know the new facts.$$,
         'https://docs.langchain.com/oss/python/concepts/memory#in-the-background',
         ARRAY['writing-memories', 'latency']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Replies are slower, but new memories are more likely to be saved$$, false),
  (1, $$Memories are saved at once, but the user can no longer correct them$$, false),
  (2, $$Memories take no space, but they are lost when the conversation ends$$, false),
  (3, $$Replies are faster, but new memories are not available straight away$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recency-in-memory-ranking', 'medium',
         $$An agent's memory search ranks notes only by how similar they are to the question. Which bad result can it help to avoid if the age of a note also counts?$$,
         $$Similarity says nothing about whether a note is still true. Many memory systems therefore combine similarity with recency, and often with importance.$$,
         'https://docs.crewai.com/en/concepts/memory#composite-scoring',
         ARRAY['memory-retrieval', 'recency']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An old note that matches well but has been replaced by a newer one$$, true),
  (1, $$A new note that matches well but is written in simple language$$, false),
  (2, $$A recent note that has nothing to do with the question or with its subject$$, false),
  (3, $$A note that is too long to fit into the context of the model$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-agents-separate-keys', 'medium',
         $$Three agents run in parallel and save their findings in a shared store. Which design best avoids lost or mixed-up results?$$,
         $$If several agents write to the same place, one can overwrite another or read a half-finished value. Separate places and a later step that combines them avoid this.$$,
         'https://developers.googleblog.com/developers-guide-to-multi-agent-patterns-in-adk/#3.-parallel-fan-outgather-pattern-(aka-the-octopus)',
         ARRAY['shared-state', 'parallel-agents']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All write to one key, and the last value stays$$, false),
  (1, $$Each writes to its own key, and a later step combines them$$, true),
  (2, $$All write to one key, after reading what the others wrote so far$$, false),
  (3, $$Each writes to its own key, and the last to finish deletes the rest$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'artifact-reference-not-retelling', 'medium',
         $$A subagent has written a long report. Why may it be better to save it to a file and give the main agent only the location and a short summary?$$,
         $$Every retelling by a model can drop or change details, and it costs tokens. With a file, the final reader gets the original, while the main agent keeps a small context.$$,
         'https://www.anthropic.com/research/multi-agent-research-system#appendix',
         ARRAY['artifacts', 'handover']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Details are not lost or changed by being passed on from model to model$$, true),
  (1, $$Files are checked for errors, while text between agents never is$$, false),
  (2, $$The main agent can then finish its work without knowing that the report exists$$, false),
  (3, $$A model writes better text when it writes to a file$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'context-pattern-imitation', 'hard',
         $$An agent judges 50 job applications one after another, and every judgement stays in its context. Which risk grows as the row of similar steps gets longer?$$,
         $$Models tend to imitate the patterns in their context. A long row of similar steps can lead to hasty repetition, even when a new case is different. Some systems vary the form of the steps to break the pattern.$$,
         'https://manus.im/blog/Context-Engineering-for-AI-Agents-Lessons-from-Building-Manus',
         ARRAY['context', 'long-tasks']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It copies the pattern of its earlier judgements and looks less closely$$, true),
  (1, $$Its weights change after each case, so the model is slowly retrained$$, false),
  (2, $$It can no longer call its tools, as each one works only once in a run$$, false),
  (3, $$Each new judgement overwrites an older one, so its context stays empty$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compaction-cannot-foresee', 'hard',
         $$An agent replaces its old messages with a summary, and the originals are deleted. Why can no choice of what to keep be completely safe?$$,
         $$What matters depends on steps that have not happened yet. This is why it is safer to keep a way back to the originals, such as a file or a link.$$,
         'https://manus.im/blog/Context-Engineering-for-AI-Agents-Lessons-from-Building-Manus',
         ARRAY['compaction', 'information-loss']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A summary always takes up more tokens than the messages it replaces$$, false),
  (1, $$Nobody can know in advance which detail a later step will need$$, true),
  (2, $$A model cannot read a summary that was written by a model$$, false),
  (3, $$The most recent messages are always lost first when a summary is made$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'expire-old-fact-not-delete', 'hard',
         $$A user has moved from Leeds to York. A memory system marks the Leeds address as "true until May" instead of deleting it. What does this make possible?$$,
         $$The new address is used for current questions, while the old one still explains the past. Deleting it would lose this, and keeping both without dates would leave a contradiction.$$,
         'https://arxiv.org/html/2501.13956#S2.SS2.SSS3',
         ARRAY['stale-memory', 'temporal-facts']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Questions about the user can be answered without searching the memory$$, false),
  (1, $$Questions about the past can still be answered, without treating Leeds as current$$, true),
  (2, $$Both addresses can be treated as current, and the model picks one of them$$, false),
  (3, $$The old address can be restored automatically if the new one is not used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'procedural-memory-risk', 'hard',
         $$An agent may be allowed to store new facts, or to rewrite its own instructions and code. Why is the second riskier?$$,
         $$Instructions and code are procedural memory: they decide how the agent works. A bad change can add faults to all later work or lead the agent away from what its designers intended.$$,
         'https://arxiv.org/html/2309.02427#S4.SS1',
         ARRAY['procedural-memory', 'self-modification']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A bad change is lost when the task ends$$, false),
  (1, $$Instructions take up more storage space than facts do$$, false),
  (2, $$A bad change alters how it acts in every later task$$, true),
  (3, $$Facts are always checked by the model, but instructions never are$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'wrong-memory-repeats', 'hard',
         $$An agent saves a record of each finished task and looks up similar records when a new task arrives. Why does saving a wrong result do lasting harm?$$,
         $$Agents tend to follow the examples that they retrieve. A stored mistake is therefore repeated, and the new wrong results may be saved as well, so it pays to check results before storing them.$$,
         'https://arxiv.org/html/2505.16067#S3.SS4',
         ARRAY['episodic-memory', 'error-propagation']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Later tasks tend to copy it, and their wrong results may be saved too$$, true),
  (1, $$Later tasks ignore all of the records as soon as one of them is wrong$$, false),
  (2, $$The wrong result pushes the correct records out of the model's weights$$, false),
  (3, $$The agent stops saving records, as it notices the mistake each time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-writers-hidden-choices', 'hard',
         $$Two subagents get the same full task description. Each writes half of a program at the same time, without seeing the other's work. Why may the halves still not fit together?$$,
         $$No description settles every detail, such as names, styles or how errors are handled. Each agent fills these gaps in its own way, and the choices can clash.$$,
         'https://cognition.com/blog/dont-build-multi-agents',
         ARRAY['conflicting-edits', 'parallel-agents']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each is given only one part of the description, so that neither of them knows the whole task$$, false),
  (1, $$Two subagents cannot run at the same time unless they use different models$$, false),
  (2, $$Each makes small decisions that the description leaves open and the other cannot see$$, true),
  (3, $$The first to finish locks the program, so that the second one cannot save its half$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sequential-tasks-suffer', 'hard',
         $$For which of these tasks is a team of agents the worst fit, compared with a single agent?$$,
         $$Splitting a tightly linked chain gives no parallel work, but it spends tokens on messages and spreads knowledge of the current state. Teams gain most when the parts can be worked on separately.$$,
         'https://www.anthropic.com/research/multi-agent-research-system#benefits-of-a-multi-agent-system',
         ARRAY['multi-agent', 'coordination-cost']
  FROM topics WHERE slug = 'agent-context-memory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A market study with separate questions on prices, laws and rivals$$, false),
  (1, $$A plan in which each step depends on the state that the last one left$$, true),
  (2, $$A search for the same detail in many documents that are not linked$$, false),
  (3, $$A review in which security, speed and wording are judged separately$$, false)
) AS v(position, text, is_correct);
