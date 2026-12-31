WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'instructions-and-data-share-channel', 'easy',
         $$Why can a language model treat a sentence inside a document as an order to follow?$$,
         $$The model simply predicts the next token from all the text it was given. Nothing inside it enforces a border between what the developer asked for and what the document says.$$,
         'https://www.ncsc.gov.uk/blog-post/prompt-injection-is-not-sql-injection',
         ARRAY['prompt-injection', 'basics']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The document is added to its training data before it answers$$, false),
  (1, $$Its instructions and the document reach it as one stream of text$$, true),
  (2, $$Documents always rank above the request that the user typed in$$, false),
  (3, $$It runs any program code that it comes across in the document$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'private-data-untrusted-content-way-out', 'easy',
         $$An assistant can read a user's private notes. It also reads documents written by strangers. Which extra ability would let an instruction hidden in a document steal the notes?$$,
         $$Theft needs three things together: private data, text from an attacker and a way out. Taking away any one of them breaks the chain.$$,
         'https://simonwillison.net/2025/Jun/16/the-lethal-trifecta/',
         ARRAY['data-leaks', 'agents']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sending data out, for example by opening a web address$$, true),
  (1, $$Searching the notes by meaning and not only by keyword$$, false),
  (2, $$Remembering the last conversation with the same user$$, false),
  (3, $$Writing its answers in more than one human language$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unbounded-use-cost', 'easy',
         $$A public chatbot sets no limit on how much one visitor can send. Its owner pays for every model call. Which attack does this invite?$$,
         $$Model calls are costly, so a flood of requests can drain a budget even if the service stays up. This is sometimes called denial of wallet. Limits per user, size caps and spending alerts reduce the risk.$$,
         'https://genai.owasp.org/llmrisk/llm102025-unbounded-consumption/',
         ARRAY['cost', 'rate-limits']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading the passwords stored in other visitors' browsers$$, false),
  (1, $$Changing the model's weights by repeating one question$$, false),
  (2, $$Taking over the web address that the chatbot runs on$$, false),
  (3, $$Running up a huge bill by sending a flood of requests$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hidden-text-reaches-model', 'easy',
         $$A web page holds an instruction in white letters on a white background. An assistant is given the text of the page, not a picture of it. Why can the instruction still influence the assistant?$$,
         $$Colours and tiny letters hide text only from human eyes. Anything that is passed to the model can act as an instruction, so a page that looks harmless to a person may still hold an attack.$$,
         'https://genai.owasp.org/llmrisk/llm01-prompt-injection/',
         ARRAY['prompt-injection', 'hidden-text']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Assistants give hidden text more weight than visible text$$, false),
  (1, $$The assistant adds the page's text to its training data first$$, false),
  (2, $$The text reaches the model, whether or not people can see it$$, true),
  (3, $$The assistant changes the page's colours before it reads it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sandbox-for-generated-code', 'easy',
         $$A data assistant writes Python code and runs it. What is the main reason to run that code in a sandbox, an isolated space with few permissions?$$,
         $$Generated code may be wrong, or shaped by an attacker's hidden instruction. A sandbox does not make the code safe, but it limits what the code can reach.$$,
         'https://docs.cloud.google.com/kubernetes-engine/docs/concepts/sandbox-pods#overview',
         ARRAY['sandbox', 'generated-code']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To limit the harm that bad code can do to other systems$$, true),
  (1, $$To find and repair the mistakes in the code before it runs$$, false),
  (2, $$To make sure that the code gives the same result every time$$, false),
  (3, $$To stop hidden instructions from reaching the model$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'full-prompt-logs-risk', 'easy',
         $$To investigate attacks, a team logs every prompt and every answer in full. Which new risk does this create?$$,
         $$People type names, health details and passwords into prompts, and logs are often open to more staff and kept for longer. Record what an investigation needs, and mask or drop the rest.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html#data-to-exclude',
         ARRAY['logging', 'privacy']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model starts to repeat text that it has read in the logs$$, false),
  (1, $$The logs let an attacker change answers that were already sent$$, false),
  (2, $$The prompts can no longer be used once they are logged$$, false),
  (3, $$The logs become another place where private data can leak$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'threat-model-definition', 'easy',
         $$A team makes a threat model for its new assistant before it writes any code. What is a threat model?$$,
         $$The team maps the system and its data flows, asks what could go wrong and decides how to respond. Done early, it shapes the design, and it is updated as the system changes.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Threat_Modeling_Cheat_Sheet.html#overview',
         ARRAY['threat-modelling', 'design']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A model trained to spot attacks in the messages that users send$$, false),
  (1, $$A structured study of what could go wrong and how to respond$$, true),
  (2, $$A record of the attacks that have already hit the live product$$, false),
  (3, $$A contract that says who pays for the damage after an attack$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'jailbreak-versus-injected-instruction', 'medium',
         $$How does a jailbreak usually differ from an instruction hidden in a web page that an assistant reads?$$,
         $$In a jailbreak, the person typing tries to get output that the model should refuse. In the other case the attacker is a third party, and the user is a victim whose data and permissions are at stake. Some guides call both of them prompt injection.$$,
         'https://simonwillison.net/2024/Mar/5/prompt-injection-jailbreaking/',
         ARRAY['prompt-injection', 'jailbreaking']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A jailbreak changes the model's weights for good; a hidden instruction changes one answer$$, false),
  (1, $$A jailbreak needs access to the servers; a hidden instruction needs the user's password$$, false),
  (2, $$In a jailbreak the user attacks the safety rules; a hidden instruction attacks the user$$, true),
  (3, $$A jailbreak works only on open models; a hidden instruction works only on paid services$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'approval-fatigue', 'medium',
         $$An agent asks for approval before every step, even before reading a harmless file. Why can this be less safe than asking only before risky steps?$$,
         $$Approval protects only if someone really looks at the request. Saving it for steps that are costly or hard to undo keeps people's attention for the requests that matter.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/LLM_Prompt_Injection_Prevention_Cheat_Sheet.html#human-in-the-loop-hitl-controls',
         ARRAY['human-approval', 'agents']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$People get used to approving and soon stop reading$$, true),
  (1, $$Each approval permanently widens the agent's access$$, false),
  (2, $$The agent skips any step that was approved before$$, false),
  (3, $$Hidden instructions work only on approved steps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'image-address-data-leak', 'medium',
         $$A chat app displays any image that the model puts in its answer. How could private data leak even though the user clicks nothing?$$,
         $$A hidden instruction can make the model write an image link that points to the attacker's server, with the data inside the link. Showing the image sends that request. Blocking images from unknown addresses closes this route.$$,
         'https://www.microsoft.com/en-us/msrc/blog/2025/07/how-microsoft-defends-against-indirect-prompt-injection-attacks',
         ARRAY['data-leaks', 'rendered-output']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model draws the data into the picture, and the picture is used for training$$, false),
  (1, $$The image covers part of the answer, so the user misses a security warning$$, false),
  (2, $$The image file is stored on the user's computer, where the model can read it$$, false),
  (3, $$The data is written into the image's web address, which the app then requests$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'invented-package-names', 'medium',
         $$A coding assistant suggests installing a package that does not exist. Why is this a security risk and not just an annoyance?$$,
         $$A model often invents the same name more than once. Anyone may register such a name in a public package registry, and the next person who follows the suggestion installs the attacker's code.$$,
         'https://arxiv.org/html/2406.10279#S1',
         ARRAY['supply-chain', 'packages']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The installer picks a random package with a similar name$$, false),
  (1, $$The failed install leaves the computer open to outsiders$$, false),
  (2, $$An attacker can publish a harmful package under that name$$, true),
  (3, $$The assistant writes the missing package and publishes it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-file-runs-code-on-load', 'medium',
         $$Why can it be dangerous merely to load a model file from an unknown source, before asking the model anything?$$,
         $$Python's pickle format, long used for model weights, can carry instructions that run during loading. Formats that hold only numbers avoid this, though the model itself may still behave badly.$$,
         'https://huggingface.co/docs/hub/security-pickle#why-is-it-dangerous',
         ARRAY['supply-chain', 'model-files']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model begins to learn from your files as soon as it loads$$, false),
  (1, $$Some file formats can run code while they are being loaded$$, true),
  (2, $$Loading a model always sends its maker a copy of your data$$, false),
  (3, $$The new weights mix with those of the models you already have$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'embeddings-can-leak-text', 'medium',
         $$To search private documents by meaning, a team stores an embedding of each one: a list of numbers that represents its meaning. Why must these embeddings be protected as carefully as the documents?$$,
         $$Embeddings are made to keep the meaning of a text, so they are not anonymous. A model trained for the purpose can recover words, and sometimes whole sentences, from the numbers.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/RAG_Security_Cheat_Sheet.html#embedding-privacy',
         ARRAY['embeddings', 'privacy']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Much of the text can sometimes be rebuilt from its embedding$$, true),
  (1, $$An embedding holds an exact copy of the text as well$$, false),
  (2, $$Anyone who reads the numbers can alter the search model$$, false),
  (3, $$The numbers work as a password that opens the original documents$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'privileges-drop-to-content-author', 'hard',
         $$An agent with wide permissions must read a message from an unknown sender. Which rule best limits what an instruction hidden in the message can achieve?$$,
         $$Assume that the hidden instruction works. What it can then do depends on the agent's permissions at that moment, so they should drop to what you would trust the sender with. This holds even when the model is fooled.$$,
         'https://www.ncsc.gov.uk/blog-post/prompt-injection-is-not-sql-injection',
         ARRAY['least-privilege', 'prompt-injection', 'agents']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$While reading it, the agent may do anything that it can justify in writing$$, false),
  (1, $$Before each action, the agent is reminded not to obey the message it has read$$, false),
  (2, $$Before each action, a second agent reads the message and says if it is harmless$$, false),
  (3, $$While reading it, the agent may do only what the sender would be trusted to do$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adaptive-attacks-against-filters', 'hard',
         $$A filter for hidden instructions blocks every attack on a long public list. How should a red team, people who attack a system to test it, find out how strong the filter really is?$$,
         $$A fixed list shows only that known attacks fail. Real attackers see what is blocked and try again in new ways, and filters that look perfect on old attacks often fall to ones made for them. A filter is one layer, not a guarantee.$$,
         'https://arxiv.org/abs/2510.09023',
         ARRAY['red-teaming', 'filters']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run the same list many times over to rule out luck$$, false),
  (1, $$Design new attacks aimed at this particular filter$$, true),
  (2, $$Add more known attacks from other public lists$$, false),
  (3, $$Count how many harmless messages it lets through$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'few-poisoned-documents-suffice', 'hard',
         $$An assistant answers from a store of millions of documents. Why can an attacker who adds only a few documents still control the answer to a chosen question?$$,
         $$The size of the store gives no protection. A planted text needs only to be close enough to the question to be retrieved, and convincing enough for the model to use it. So control who can add documents.$$,
         'https://arxiv.org/html/2402.07867#S4.SS1',
         ARRAY['poisoning', 'retrieval']
  FROM topics WHERE slug = 'llm-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model gives new documents more weight than older ones$$, false),
  (1, $$Each added document changes the weights of the model a little$$, false),
  (2, $$Only the few documents found for that question reach the model$$, true),
  (3, $$The model reads the whole store and favours repeated claims$$, false)
) AS v(position, text, is_correct);
