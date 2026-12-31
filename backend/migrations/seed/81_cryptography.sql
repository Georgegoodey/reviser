INSERT INTO topics (slug, title, path, description) VALUES ('cryptography', $$Cryptography: core ideas$$, ARRAY['Computer science', 'Security'], $$What cryptography can and cannot promise: secrecy, integrity and authenticity, hashes, authentication codes and signatures, password storage, encryption modes and nonces, key exchange and forward secrecy, certificates, randomness, key strength and rotation, and what quantum computers would change.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tampering-breaks-integrity', 'easy',
         $$An attacker on the network cannot read an encrypted message, but changes some of its bits. The receiver decrypts it and accepts the altered text as genuine. Which protection has failed?$$,
         $$Integrity means that data has not been changed without permission, or at least that a change is noticed. Confidentiality means that others cannot read the data, and here it held. Encryption alone does not give both.$$,
         'https://csrc.nist.gov/glossary/term/integrity',
         ARRAY['integrity', 'confidentiality']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Confidentiality$$, false),
  (1, $$Availability$$, false),
  (2, $$Integrity$$, true),
  (3, $$Anonymity$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kerckhoffs-only-the-key-is-secret', 'easy',
         $$By Kerckhoffs's principle, a cipher should stay secure even if the attacker knows a great deal about it. How much may the attacker know?$$,
         $$A method that many people use will leak sooner or later, and inventing a new one is hard. Changing a key is easy. So the security should rest on the key alone.$$,
         'https://joyofcryptography.com/otp/#sec.the-problem',
         ARRAY['kerckhoffs', 'keys']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Everything about the method, but not the key$$, true),
  (1, $$Everything about the key, but not the method$$, false),
  (2, $$Which method is used, but not how it works$$, false),
  (3, $$Half of the key, but not the other half$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'public-key-needs-no-shared-secret', 'easy',
         $$Two people who have never met want to send each other private messages. What does public key encryption spare them, compared with using symmetric encryption alone?$$,
         $$Anyone may know the key that encrypts, but only its owner holds the key that decrypts. The two people must still make sure that each public key really belongs to the other.$$,
         'https://toc.cryptobook.us/book.pdf#page=450',
         ARRAY['public-key', 'symmetric']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Checking whose key they are using$$, false),
  (1, $$Keeping any of their keys secret$$, false),
  (2, $$Protecting their own devices from theft$$, false),
  (3, $$Agreeing on a secret key beforehand$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'base64-is-not-encryption', 'easy',
         $$A settings file holds a password as Base64 text, so that it cannot be read at a glance. Someone copies the file. How well does the Base64 protect the password?$$,
         $$Base64 is an encoding: a public way of writing any data with ordinary characters. It uses no key, so everyone can reverse it. Encryption can be reversed only with the right key.$$,
         'https://www.rfc-editor.org/rfc/rfc4648.html#section-12',
         ARRAY['encoding', 'encryption']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Well, until the thief guesses the key$$, false),
  (1, $$Not at all, because anyone can decode it$$, true),
  (2, $$Well, if the password is long enough$$, false),
  (3, $$Partly, because decoding it takes very long$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signature-private-signs-public-checks', 'easy',
         $$A software maker adds a digital signature to its updates, and every user's device checks it. Which keys do they use?$$,
         $$Only the holder of the private key can make the signature, while anyone can check it with the public key. So users learn who signed the update, but cannot sign updates themselves.$$,
         'https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.186-5.pdf#page=4',
         ARRAY['signatures', 'public-key']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The maker signs with its private key, and users check with its public key$$, true),
  (1, $$The maker signs with its public key, and users check with its private key$$, false),
  (2, $$The maker signs with its private key, and users check with a copy of that key$$, false),
  (3, $$The maker signs with each user's public key, and users check with their own private key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ordinary-random-is-predictable', 'easy',
         $$A site makes password reset codes with a random number generator that was designed for games and simulations. What is the danger?$$,
         $$Such a generator only has to look random in statistical tests. Its output follows from a small hidden state, which an attacker may guess or work out. Secrets need a generator designed for cryptography.$$,
         'https://www.rfc-editor.org/rfc/rfc4086.html#section-6.1.3',
         ARRAY['randomness']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some digits will turn up far more often than others$$, false),
  (1, $$The codes will be too long for users to type$$, false),
  (2, $$An attacker may be able to predict the codes$$, true),
  (3, $$The site will run out of random numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ecb-equal-blocks-show', 'easy',
         $$An uncompressed picture with large areas of one colour is encrypted block by block. Each block goes through the same cipher with the same key and nothing else (ECB mode). Why can the outlines still be seen?$$,
         $$The cipher hides what each block contains, but not which blocks are the same. Better modes mix in something that differs from block to block, so that equal blocks no longer look equal.$$,
         'https://joyofcryptography.com/cpa/#sec.ecb',
         ARRAY['block-ciphers', 'modes']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The cipher leaves blocks of a single colour unencrypted$$, false),
  (1, $$Equal blocks of the picture give equal encrypted blocks$$, true),
  (2, $$The key can be worked out from the largest area of colour$$, false),
  (3, $$The encrypted blocks are stored in a different order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'plain-hash-stops-no-attacker', 'easy',
         $$A message is sent together with its SHA-256 hash, and the receiver checks that the two match. An attacker can change anything on the way. Why does the check not stop the attacker?$$,
         $$Computing a hash needs no secret, so anyone can do it. A plain hash catches accidental errors. To catch an attacker who can change everything that is sent, the check must depend on a secret key, as in a message authentication code or a signature.$$,
         'https://toc.cryptobook.us/book.pdf#page=232',
         ARRAY['hashing', 'integrity', 'mac']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They can change the message so that its hash stays the same$$, false),
  (1, $$They can work out the message by reversing the hash$$, false),
  (2, $$They can encrypt the hash so that it is not checked$$, false),
  (3, $$They can change the message and send a new hash with it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'salt-need-not-be-secret', 'medium',
         $$A site stores each password as a slow hash with its own random salt, a value that is mixed in before hashing. A thief copies the table, which also holds the salts in plain view. What do the salts still achieve?$$,
         $$Without salts, the thief could hash one guess and compare it with every user, or use tables made in advance. A salt is not meant to be secret. A secret value mixed into every hash is called a pepper.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html#salting',
         ARRAY['passwords', 'salt']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The thief cannot test any guesses without asking the site$$, false),
  (1, $$The thief must attack each password separately$$, true),
  (2, $$A common password becomes as hard to guess as a random one$$, false),
  (3, $$The thief cannot tell which hash belongs to which user$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-file-many-recipients', 'medium',
         $$You want to keep one encrypted copy of a large file that only ten people can read. You know a public key for each of them. How is this usually done?$$,
         $$The large file is encrypted only once, with a fast symmetric cipher. Each person uses their private key to unlock the short file key. Adding a reader takes only one more small encrypted key.$$,
         'https://toc.cryptobook.us/book.pdf#page=451',
         ARRAY['hybrid-encryption', 'public-key']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Encrypt the file with your own private key, which all ten can then undo$$, false),
  (1, $$Encrypt the file with the first public key, the result with the second, and so on$$, false),
  (2, $$Encrypt the file with a new symmetric key, and that key with each public key$$, true),
  (3, $$Encrypt the file with a new symmetric key, and store that key beside it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mac-cannot-convince-a-judge', 'medium',
         $$Alice and Bob share a secret key. Alice sends Bob a message with a message authentication code (MAC), a short tag computed from the message and that key. Bob is convinced that it is from her. Why can he not use the tag to prove this to a judge?$$,
         $$Whoever can check a MAC can also make one, because both need the same key. A digital signature is different: only the holder of the private key can make it, while others can only check it.$$,
         'https://toc.cryptobook.us/book.pdf#page=544',
         ARRAY['mac', 'signatures']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Bob could have made the same tag himself$$, true),
  (1, $$Anyone who read the message could have made the tag$$, false),
  (2, $$The tag would be the same for any other message$$, false),
  (3, $$Only Alice is able to check whether the tag is right$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'memory-hard-password-hash', 'medium',
         $$Some password hashes are designed to need a lot of memory for every guess. Which advantage of an attacker who has stolen the hashes is this meant to reduce?$$,
         $$A plain hash needs so little space that one chip can hold a huge number of hashing units. If every guess needs its own large block of memory, only a few fit, and special hardware loses much of its advantage.$$,
         'https://toc.cryptobook.us/book.pdf#page=742',
         ARRAY['passwords', 'memory-hard']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The chance to test guesses without contacting the site$$, false),
  (1, $$The use of tables of hashes that were worked out in advance$$, false),
  (2, $$The success of guessing short and common passwords first$$, false),
  (3, $$The gain from special chips that test many guesses at once$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'root-certificate-trust', 'medium',
         $$A website's chain of certificates leads up to a root certificate, which a certificate authority has signed with its own key. Why does a browser trust that root?$$,
         $$Anyone can sign a certificate for themselves, so the root's own signature proves nothing. Trust starts from the roots already on the device, and is passed down the chain from there.$$,
         'https://toc.cryptobook.us/book.pdf#page=583',
         ARRAY['certificates', 'trust']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The root's own signature shows that the authority is honest$$, false),
  (1, $$The authorities further down the chain have all signed the root$$, false),
  (2, $$The root is already on a list of trusted roots on the device$$, true),
  (3, $$The website confirms the root at the start of the connection$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'diffie-hellman-man-in-the-middle', 'medium',
         $$Two people agree on a key with a Diffie–Hellman exchange that uses large enough numbers, but have no way to check who they are talking to. An attacker controls the network between them. What can the attacker do?$$,
         $$This is a man-in-the-middle attack. The exchange protects against someone who only listens, but says nothing about who is at the other end. That is why it is combined with signatures and certificates, or with a secret that both sides already share.$$,
         'https://toc.cryptobook.us/book.pdf#page=433',
         ARRAY['diffie-hellman', 'authentication']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Listen to the exchange, and work out their shared key from it$$, false),
  (1, $$Agree on one key with each of them, and pass their messages on$$, true),
  (2, $$Record the exchange, and find the secret number that each one chose$$, false),
  (3, $$Nothing useful, because the key itself is never sent$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'constant-time-comparison', 'medium',
         $$A server compares the secret tag that it expects with the one it receives, one byte at a time, and stops at the first wrong byte. An attacker can send many guesses for the same tag and time each reply exactly. What can they learn?$$,
         $$A longer check means that more bytes were right, so the attacker can find the tag one byte after another. The time taken should not depend on the secret, so a safe comparison always looks at every byte.$$,
         'https://www.chosenplaintext.ca/articles/beginners-guide-constant-time-cryptography.html',
         ARRAY['timing', 'mac']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many bytes the server's secret key has$$, false),
  (1, $$Which bytes of a guess are right, wherever they are$$, false),
  (2, $$Nothing, because every wrong guess is refused$$, false),
  (3, $$How many bytes at the start of a guess are right$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'key-rotation-limits-damage', 'medium',
         $$A service changes to a new, unrelated encryption key every month. Each key encrypts only that month's data, and old data is left as it is. A thief copies all the data and one month's key, and nobody notices. What did changing the key achieve?$$,
         $$Changing keys limits how much one leaked key gives away. It does not repair the past: data that was encrypted with the stolen key stays readable to anyone who has that key and the data.$$,
         'https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-57pt1r5.pdf#page=47',
         ARRAY['key-management', 'key-rotation']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The thief can read only the data from that month$$, true),
  (1, $$The thief can read nothing once the key is replaced$$, false),
  (2, $$The thief can be identified by the key that was used$$, false),
  (3, $$The thief can read new data, but nothing older$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'associated-data-readable-but-protected', 'medium',
         $$The address on a data packet must stay readable, so that the packet can be delivered, but any change to it must be noticed. The content must be secret and protected against changes too. How does authenticated encryption with associated data (AEAD) do this?$$,
         $$The address is the associated data: it is covered by the tag, but not encrypted. The receiver checks the tag with the secret key, and rejects the packet if the address or the content was changed.$$,
         'https://www.rfc-editor.org/rfc/rfc5116.html#section-2.1',
         ARRAY['authenticated-encryption', 'integrity']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It encrypts the content, and adds a tag that covers only the content$$, false),
  (1, $$It encrypts both parts, and gives the network a key for the address$$, false),
  (2, $$It encrypts the content, and adds a tag that covers both parts$$, true),
  (3, $$It encrypts neither part, and adds a tag that covers both of them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'birthday-bound-counts-pairs', 'hard',
         $$An ideal hash function gives 128-bit results. Finding a message with one given hash takes about 2^128 tries. Why does it take only about 2^64 random messages to find two that share a hash?$$,
         $$Among 2^64 messages there are about 2^127 pairs, and any pair will do. This is the birthday effect, and it is why a hash needs about twice as many bits as the strength you want against collisions.$$,
         'https://toc.cryptobook.us/book.pdf#page=310',
         ARRAY['hashing', 'birthday-bound', 'collisions']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any two of the messages may match, and the number of pairs grows much faster$$, true),
  (1, $$Any message fixes half of the bits of its hash, so only half must be guessed$$, false),
  (2, $$Any two messages that look alike will also have hashes that look alike$$, false),
  (3, $$Any hash can be reversed in half of the steps once it has been seen$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'collision-attack-hits-signatures', 'hard',
         $$Attackers learn to make two files that share a hash. They still cannot find a file that matches the hash of someone else's file. Why is it now unsafe to sign the hash of a file that a stranger has prepared?$$,
         $$The stranger prepares a harmless file and a harmful one with the same hash, and gets the harmless one signed. The signature covers only the hash, so it fits the harmful file too. For files that no attacker helped to prepare, this trick does not work.$$,
         'https://www.rfc-editor.org/rfc/rfc4270.html#section-4',
         ARRAY['hashing', 'collisions', 'signatures']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The stranger can work out your private key from the signed hash$$, false),
  (1, $$The stranger can change the hash after you have signed it$$, false),
  (2, $$The stranger can make a second file for anything you signed before$$, false),
  (3, $$The stranger may have a second file that your signature also fits$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nonce-reuse-leaks-xor', 'hard',
         $$A stream cipher turns a key and a nonce into a long string of bits, and combines it with the message by XOR. By mistake, two messages are encrypted with the same key and the same nonce. What can an eavesdropper work out at once?$$,
         $$Both messages were combined with the same bits, so these cancel out when the two encrypted texts are combined. Ordinary text is so regular that this often reveals both messages. The key itself stays hidden.$$,
         'https://www.rfc-editor.org/rfc/rfc8439.html#section-4',
         ARRAY['nonces', 'stream-ciphers']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The key that was used for both messages$$, false),
  (1, $$The XOR of the two messages$$, true),
  (2, $$The next nonce that the sender will use$$, false),
  (3, $$Nothing about the messages except their lengths$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-time-pad-can-be-altered', 'hard',
         $$A one-time pad combines a message with a random, secret key of the same length by XOR, and never uses the key again. An attacker intercepts an encrypted order and knows only that it starts with the number `100`. What can they do before passing it on?$$,
         $$Flipping a bit of the encrypted text flips the same bit of the message, so a known part can be turned into anything of the same length. Perfect secrecy says nothing about integrity.$$,
         'https://toc.cryptobook.us/book.pdf#page=70',
         ARRAY['one-time-pad', 'integrity']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Read the rest of the order by using the known start$$, false),
  (1, $$Work out the key for the order that will be sent next$$, false),
  (2, $$Change the number to `900` without knowing the key$$, true),
  (3, $$Nothing, because the pad cannot be broken$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'key-length-is-not-strength', 'hard',
         $$Against ordinary computers, a 3,072-bit RSA key is rated about as strong as a 128-bit key for a good symmetric cipher. Why does RSA need so many more bits?$$,
         $$A key of `n` bits gives `n` bits of strength only if nothing beats trying every key. An RSA key can be attacked by factoring a large number, and the known methods for that are far faster than trying every key.$$,
         'https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-57pt1r5.pdf#page=67',
         ARRAY['key-length', 'rsa']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$RSA keys are used for years, so most of the bits are kept in reserve$$, false),
  (1, $$Only 128 of the bits in an RSA key are ever used for encryption$$, false),
  (2, $$Trying one RSA key takes much less time than trying one symmetric key$$, false),
  (3, $$There are attacks on RSA that are much faster than trying every key$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'record-now-decrypt-later', 'hard',
         $$A large enough quantum computer, if one is ever built, could break the older public key methods for key exchange and signatures. Some messages must stay secret for decades. Why is it more urgent to replace the key exchange that protects them than the signatures used to log in?$$,
         $$An attacker can store encrypted traffic now and wait. A login signature that is forged years later cannot change a login that is already over, so those signatures only need replacing before such a computer exists.$$,
         'https://www.rfc-editor.org/rfc/rfc9958.html#section-7',
         ARRAY['post-quantum', 'key-exchange']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Traffic recorded today could be decrypted in the future$$, true),
  (1, $$Signatures are safe from any quantum computer$$, false),
  (2, $$Key exchanges made today could be altered in the future$$, false),
  (3, $$Signatures protect the messages if the key exchange fails$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quantum-only-speeds-up-search', 'hard',
         $$A large quantum computer would break RSA and elliptic curve cryptography. Why is encryption with a 256-bit AES key still expected to hold?$$,
         $$RSA and elliptic curves rest on mathematical problems that a quantum computer could solve quickly. For a good symmetric cipher, it would only make the search for the key faster. A 256-bit key would still take about 2^128 steps.$$,
         'https://www.rfc-editor.org/rfc/rfc9958.html#section-3.1',
         ARRAY['post-quantum', 'symmetric', 'key-length']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A quantum computer is unable to run any symmetric cipher$$, false),
  (1, $$The best known quantum attack on it is only a faster search for the key$$, true),
  (2, $$A 256-bit key is longer than the keys used with RSA$$, false),
  (3, $$An AES key is replaced before a quantum computer can start on it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-way-key-chain', 'hard',
         $$A messaging app keeps a current secret. For each message, a one-way function turns it into a message key and the next secret. The app adds nothing else, and deletes the old secret and key after use. A thief copies the current secret from the phone. Which message keys can they work out?$$,
         $$The thief can run the function forwards, but not backwards. Keeping the past safe in this way is called forward secrecy. To shut the thief out again, the app must mix in new randomness, for example from a new key exchange.$$,
         'https://joyofcryptography.com/msg/#sec.fs',
         ARRAY['forward-secrecy', 'key-management']
  FROM topics WHERE slug = 'cryptography'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Those of later messages, but not of earlier ones$$, true),
  (1, $$Those of earlier messages, but not of later ones$$, false),
  (2, $$Those of all messages, both earlier and later$$, false),
  (3, $$That of the next message, but no others$$, false)
) AS v(position, text, is_correct);
