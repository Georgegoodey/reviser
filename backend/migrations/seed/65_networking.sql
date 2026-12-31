INSERT INTO topics (slug, title, path, description) VALUES ('networking', $$Networking: TCP, DNS, HTTP and TLS$$, ARRAY['Computer science', 'Operating systems and networking'], $$How data gets from one machine to another: layers, IP addresses and ports, TCP and UDP, the handshake, flow and congestion control, DNS lookups and caching, HTTP methods, status codes and caching, HTTP/2 and HTTP/3, what TLS and certificates do, latency and bandwidth, and network address translation.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'segment-inside-packet', 'easy',
         $$A browser sends a request over TCP. How do the TCP layer and the IP layer below it fit together?$$,
         $$Each layer wraps what it gets from the layer above and adds its own header. IP carries the TCP segment from one machine to the other without needing to understand it.$$,
         'https://www.rfc-editor.org/rfc/rfc9293.html#section-2.2',
         ARRAY['layers', 'tcp', 'ip']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each IP packet travels inside a TCP segment$$, false),
  (1, $$TCP is used near home, and IP on longer routes$$, false),
  (2, $$Each TCP segment travels inside an IP packet$$, true),
  (3, $$TCP sends the data, and IP sends back the replies$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'port-number-purpose', 'easy',
         $$An IP address says which machine network data should go to. What does the port number add?$$,
         $$One machine can run many network programs at once. The port number lets it pass arriving data to the right one, for example port 443 for a web server that uses HTTPS.$$,
         'https://www.rfc-editor.org/rfc/rfc9293.html#section-2.2',
         ARRAY['ports', 'ip']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Which program on that machine should get it$$, true),
  (1, $$Which network the machine is connected to$$, false),
  (2, $$Which route the data should take to get there$$, false),
  (3, $$Which cable or aerial the machine receives it on$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tcp-adds-reliable-order', 'easy',
         $$What does TCP give an application that plain UDP does not?$$,
         $$TCP numbers the data, sends lost parts again and hands everything over in order. UDP only delivers separate messages, some of which may be lost or arrive out of order.$$,
         'https://hpbn.co/building-blocks-of-udp/#null-protocol-services',
         ARRAY['tcp', 'udp']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Data is encrypted before it leaves the machine$$, false),
  (1, $$Data is certain to arrive within a set time$$, false),
  (2, $$Data can be sent to a chosen port number$$, false),
  (3, $$Lost data is sent again and arrives in order$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dns-address-record', 'easy',
         $$A browser wants to open `https://example.com`. What does it need from the Domain Name System (DNS) first?$$,
         $$Packets are sent to IP addresses, not to names. DNS looks the name up and returns the address. For an IPv4 address, the answer is called an A record.$$,
         'https://www.rfc-editor.org/rfc/rfc1034.html#section-5.2.1',
         ARRAY['dns']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The certificate that proves who owns the name$$, false),
  (1, $$The IP address that belongs to the name$$, true),
  (2, $$The list of pages that the site offers$$, false),
  (3, $$The port number that the site listens on$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'latency-not-bandwidth', 'easy',
         $$A link between two distant cities is upgraded to carry ten times as much data per second, over the same route. What stays about the same?$$,
         $$Bandwidth is how much data fits through per second. Latency is how long data takes to get there, and over a long route that is mostly set by distance and the speed of light.$$,
         'https://hpbn.co/primer-on-latency-and-bandwidth/#the-many-components-of-latency',
         ARRAY['latency', 'bandwidth']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The time a huge file takes to arrive$$, false),
  (1, $$The amount of data that is sent per second$$, false),
  (2, $$The time one small packet takes to arrive$$, true),
  (3, $$The number of big downloads that fit at once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nat-remembers-port', 'easy',
         $$All the devices in a home share one public IPv4 address through a router that does network address translation (NAT). A reply arrives from the internet. How does the router know which device it is for?$$,
         $$For each outgoing connection the router notes the device's private address and port, and the public port it used instead. The port in the reply leads back to that note.$$,
         'https://www.rfc-editor.org/rfc/rfc3022.html#section-2.2',
         ARRAY['nat', 'ports']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It finds the device's private address inside the reply$$, false),
  (1, $$It noted which public port it used for each connection$$, true),
  (2, $$It sends the reply to every device, and one accepts it$$, false),
  (3, $$It asks a DNS server which device made the request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'valid-certificate-meaning', 'easy',
         $$A browser accepts a site's certificate. It was issued correctly, after a check of the domain name only. What does this tell the visitor?$$,
         $$Such a certificate ties a public key to a domain name. It says nothing about the content of the site or who runs it. A dishonest site can have a valid certificate for its own name.$$,
         'https://letsencrypt.org/2015/10/29/phishing-and-malware.html#cas-make-poor-content-watchdogs',
         ARRAY['tls', 'certificates']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The people who run the site have been found to be honest$$, false),
  (1, $$The pages of the site have been checked for harmful code$$, false),
  (2, $$The server is well protected against being broken into$$, false),
  (3, $$The visitor has reached the site named in the address bar$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'safe-method-meaning', 'easy',
         $$HTTP calls some methods, such as `GET`, "safe". What does this mean?$$,
         $$A safe method is meant for reading only. That is why browsers and search engines may follow links freely, and why a link that deletes something is a mistake.$$,
         'https://www.rfc-editor.org/rfc/rfc9110.html#section-9.2.1',
         ARRAY['http', 'methods']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The client does not ask for anything to be changed$$, true),
  (1, $$The request is always encrypted on its way to the server$$, false),
  (2, $$The client must log in before it can send the request$$, false),
  (3, $$The response never contains any personal information$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'handshake-old-duplicates', 'medium',
         $$A server receives a request to open a TCP connection (a SYN) and answers it. Why does it wait for the client to confirm that answer before it treats the connection as open?$$,
         $$Networks can delay and repeat packets, so an old request may turn up long after the client has given up on it. A client that did not just ask for a connection will reject the answer.$$,
         'https://www.rfc-editor.org/rfc/rfc9293.html#section-3.5',
         ARRAY['tcp', 'handshake']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The client must first send its certificate$$, false),
  (1, $$The request may be an old copy that was delayed$$, true),
  (2, $$The server needs time to choose the best route back$$, false),
  (3, $$The client has to agree on an encryption key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'flow-versus-congestion-control', 'medium',
         $$TCP limits how much data a sender may have on its way in two ways: flow control and congestion control. What does each protect?$$,
         $$The receiver announces how much buffer space it has left, and flow control respects that. Nobody announces the state of the network, so the sender has to work it out, for example from lost packets.$$,
         'https://hpbn.co/building-blocks-of-tcp/#slow-start',
         ARRAY['tcp', 'flow-control', 'congestion-control']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Flow control protects the network, congestion control the receiver$$, false),
  (1, $$Flow control protects the sender, congestion control the receiver$$, false),
  (2, $$Both protect the receiver, but at the start and the end of a transfer$$, false),
  (3, $$Flow control protects the receiver, congestion control the network$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tcp-has-no-message-boundaries', 'medium',
         $$A program sends two short messages over one TCP connection, with a separate write for each. What can the other side rely on when it reads them?$$,
         $$TCP carries a stream of bytes and does not keep the borders between writes. The application must mark where each message ends, for example by sending its length first.$$,
         'https://man7.org/linux/man-pages/man7/tcp.7.html#DESCRIPTION',
         ARRAY['tcp', 'streams']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The bytes come in order, but a read may stop anywhere in them$$, true),
  (1, $$Each read returns exactly one message, as it was written$$, false),
  (2, $$Each message arrives whole, but the second one may arrive first$$, false),
  (3, $$Both messages always arrive together in a single read$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dns-ttl-old-address', 'medium',
         $$You change the IP address in a site's DNS record. The record had a time to live (TTL) of one day. Why may some visitors still be sent to the old address for hours?$$,
         $$Resolvers keep answers so that they do not have to ask each time. The TTL says how long they may do so. Lowering it well before a planned move makes the change take effect sooner.$$,
         'https://www.rfc-editor.org/rfc/rfc1034.html#section-3.6',
         ARRAY['dns', 'caching']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new record becomes valid only when its own full TTL has run out$$, false),
  (1, $$The new record is sent out to all resolvers just once a day$$, false),
  (2, $$Resolvers may go on using the old answer until its TTL runs out$$, true),
  (3, $$The old server has to release the address before it can change$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unknown-status-code-class', 'medium',
         $$An HTTP client receives the status code 471, which it has never heard of. How should it treat the response?$$,
         $$The first digit gives the class of the response, and every client must understand the classes. An unknown code counts as the `x00` code of its class, so new codes can be added without breaking old clients.$$,
         'https://www.rfc-editor.org/rfc/rfc9110.html#section-15',
         ARRAY['http', 'status-codes']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Like a 500, since the server sent an unknown code$$, false),
  (1, $$Like a 400, since the first digit gives the class$$, true),
  (2, $$Like a 200, since the server did send a response$$, false),
  (3, $$As a broken response, which it should ignore$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-cache-means-revalidate', 'medium',
         $$A response has the header `Cache-Control: no-cache`. What does this tell a cache?$$,
         $$The name is misleading. The response may be stored, but it must be checked with the server each time before it is used again. The directive that forbids storing is `no-store`.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Cache-Control#no-cache',
         ARRAY['http', 'caching']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It must not keep a copy of the response at all$$, false),
  (1, $$It may keep a copy, but only in one user's browser$$, false),
  (2, $$It may keep a copy, but must check it before each use$$, true),
  (3, $$It must delete any copies of other pages from the site$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'connections-share-server-port', 'medium',
         $$A web server has thousands of clients connected at once over TCP, all to its port 443. How does its system tell the connections apart?$$,
         $$A TCP connection is identified by both ends together: an address and a port on each side. The server's end can be the same for all of them, because the client's end differs.$$,
         'https://www.rfc-editor.org/rfc/rfc9293.html#section-3.3.1',
         ARRAY['tcp', 'ports']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By the client's address and port, as well as its own$$, true),
  (1, $$By a new server port that each client moves to$$, false),
  (2, $$By the server process that handles each of them$$, false),
  (3, $$By the order in which the clients first connected to it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'public-key-then-symmetric', 'medium',
         $$TLS uses public-key cryptography when a connection is set up, and then a shared secret key to encrypt the data. Why does it not use public-key encryption for all the data?$$,
         $$Public-key cryptography lets two strangers agree on a secret and prove who they are, but it takes far more computing. With the shared key in place, a fast symmetric cipher does the rest.$$,
         'https://hpbn.co/transport-layer-security-tls/#performance-of-public-vs-symmetric-key-cryptography',
         ARRAY['tls', 'encryption']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It works only while a certificate is being checked$$, false),
  (1, $$It can be used only once for each certificate$$, false),
  (2, $$It works only if both the client and the server have a certificate$$, false),
  (3, $$It needs far more computing for the same amount of data$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tls-does-not-hide-length', 'medium',
         $$Someone can watch all the packets of a TLS 1.3 connection but has none of its keys. The two ends add no padding. What can the watcher still learn about a web page that is sent over it?$$,
         $$TLS hides what is sent, not how much. The size and timing of the traffic can sometimes be enough to guess which page of a public site was opened.$$,
         'https://www.rfc-editor.org/rfc/rfc8446.html#appendix-E.3',
         ARRAY['tls', 'privacy']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Which cookies came with it$$, false),
  (1, $$Roughly how large it is$$, true),
  (2, $$The path in its web address$$, false),
  (3, $$The status code of the response$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-lost-packet-stalls-http2', 'hard',
         $$A browser loads several files at once over a single HTTP/2 connection. One packet is lost, and it held data for only one of the files. Why can all of the files stall?$$,
         $$HTTP/2 mixes many responses in one TCP connection, but TCP sees only one stream of bytes and must hand them over in order. HTTP/3 uses QUIC, where a loss holds up only the streams it affects.$$,
         'https://www.rfc-editor.org/rfc/rfc9114.html#section-1.1',
         ARRAY['http2', 'http3', 'tcp']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$HTTP/2 sends all of the files again from the beginning$$, false),
  (1, $$HTTP/2 allows only one file to be on its way at a time$$, false),
  (2, $$TCP holds back everything that follows the missing data$$, true),
  (3, $$The browser must open a new connection after each loss$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'slow-start-small-file', 'hard',
         $$A page fetches one small file over a new TCP connection to a distant server. The link has plenty of spare bandwidth. Why would doubling the bandwidth hardly help?$$,
         $$A new connection starts with a small amount of data and sends more after each round trip, which is called slow start. A small file is finished before the full speed is reached, so round trips decide the time.$$,
         'https://hpbn.co/building-blocks-of-tcp/#cwnd-growth',
         ARRAY['tcp', 'slow-start', 'latency']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The receiver cannot accept data faster than it is displayed$$, false),
  (1, $$The transfer is over before TCP has built up to its full speed$$, true),
  (2, $$The server divides all of its bandwidth equally between its clients$$, false),
  (3, $$The handshake sets a fixed speed for the whole connection$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quic-connection-id', 'hard',
         $$A phone moves from Wi-Fi to mobile data during a download, so its IP address changes. An ordinary TCP connection breaks. Why can a QUIC connection, as used by HTTP/3, carry on?$$,
         $$A TCP connection is tied to the addresses and ports at both ends. QUIC puts a connection ID in its packets, so the server can recognise the connection when it continues from a new address.$$,
         'https://www.rfc-editor.org/rfc/rfc9000.html#section-9',
         ARRAY['quic', 'http3']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps the old IP address until the download has ended$$, false),
  (1, $$It does not set up any connection, so there is nothing that could break$$, false),
  (2, $$It opens a connection over each network at the very start$$, false),
  (3, $$It is recognised by an ID of its own and not by the addresses$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ack-is-not-processing', 'hard',
         $$A client sends an order over TCP, and the server's TCP software acknowledges every byte of it. What does the client know for certain at this point?$$,
         $$The acknowledgement comes from the TCP software, not from the application. The application may crash before it reads the data, so an order needs a reply from the application itself.$$,
         'https://www.rfc-editor.org/rfc/rfc9293.html#section-3.10.7.4-2.7.2.3.2.2',
         ARRAY['tcp', 'acknowledgements']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The bytes have reached the TCP software at the other end$$, true),
  (1, $$The server application has read all of the bytes$$, false),
  (2, $$The server application has understood the order$$, false),
  (3, $$The order has been saved where a crash cannot lose it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'copied-certificate-useless', 'hard',
         $$A web server sends its certificate to anyone who connects, so an attacker can easily get a copy. In TLS 1.3, why can the attacker not use the copy to pretend to be that server?$$,
         $$The public key in a certificate is no secret. During the handshake the server must also sign the exchange with the matching private key, which the attacker does not have.$$,
         'https://www.rfc-editor.org/rfc/rfc8446.html#section-4.4.3',
         ARRAY['tls', 'certificates']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its copy lacks the signature of the certificate authority$$, false),
  (1, $$The certificate works for only one connection at a time$$, false),
  (2, $$It cannot sign the handshake, as it lacks the private key$$, true),
  (3, $$The certificate authority has to approve every new connection$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stolen-key-old-traffic', 'hard',
         $$An attacker recorded a TLS 1.3 connection in which the server proved its identity with a certificate, and both sides made a new temporary Diffie-Hellman key. The session keys have been erased. Later the attacker steals the server's private key. What does it reveal about the recording?$$,
         $$The private key only signed the handshake, to prove who the server was. The secret came from temporary keys that no longer exist, so old traffic stays safe. This property is called forward secrecy.$$,
         'https://www.rfc-editor.org/rfc/rfc8446.html#appendix-E.1',
         ARRAY['tls', 'forward-secrecy']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All of it, as the session keys can be worked out from it$$, false),
  (1, $$Only the client's data, as that was encrypted for the server$$, false),
  (2, $$Only the handshake, as the data that followed used other keys$$, false),
  (3, $$Nothing, as that key was used only for signing$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'early-data-replay', 'hard',
         $$In TLS 1.3, a returning client may send data together with its very first message, before the handshake is finished (0-RTT). Why is this data a bad place for a request to make a payment?$$,
         $$Early data is encrypted, but TLS alone does not promise that a copy of it will be refused on another connection. It suits requests that do no harm when repeated.$$,
         'https://www.rfc-editor.org/rfc/rfc8446.html#section-2.3',
         ARRAY['tls', 'replay']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Anyone on the network could read it, as no key exists yet$$, false),
  (1, $$An attacker could send a copy of it to the server again$$, true),
  (2, $$An attacker could change the amount without being noticed$$, false),
  (3, $$The server has to throw it away when the handshake is finished$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dns-negative-caching', 'hard',
         $$You look up `new.example.com` before it has a DNS record, and the answer is that no such name exists. You add the record at once, but lookups through the same resolver keep failing for a while. Why?$$,
         $$Resolvers also keep negative answers, for a time that is set by the domain's own DNS data. Until it runs out, the resolver repeats the old answer without asking again.$$,
         'https://www.rfc-editor.org/rfc/rfc2308.html#section-5',
         ARRAY['dns', 'caching']
  FROM topics WHERE slug = 'networking'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The resolver has stored the answer that the name does not exist$$, true),
  (1, $$A new record can be used only when its time to live has run out$$, false),
  (2, $$The resolver downloads the list of all new names at fixed times$$, false),
  (3, $$A name that has failed once is blocked until its owner unblocks it$$, false)
) AS v(position, text, is_correct);
