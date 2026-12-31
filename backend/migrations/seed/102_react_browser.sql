INSERT INTO topics (slug, title, path, description) VALUES ('react-browser', $$React and the browser$$, ARRAY['Programming', 'Web front end'], $$How React 19 function components work: state in each render, keys, shared and derived state, effects, refs, `memo`, context, error boundaries, hydration and transitions. It also covers the browser underneath: the DOM, scripts, events, layout, CSS specificity, accessible HTML and caching.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'state-fixed-within-a-render', 'easy',
         $$A component has `const [n, setN] = useState(0)`. Its click handler calls `setN(n + 1)` three times. What is `n` in the next render, after one click?$$,
         $$Each render has its own fixed `n`, so all three calls ask for 0 + 1. With an updater function, as in `setN(x => x + 1)`, each call builds on the one before it, and the result is 3.$$,
         'https://react.dev/learn/state-as-a-snapshot#rendering-takes-a-snapshot-in-time',
         ARRAY['state', 'snapshots']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$3, because each call adds 1 to the latest value$$, false),
  (1, $$1, because `n` stays 0 all through the handler$$, true),
  (2, $$1, because React drops repeated calls to a setter$$, false),
  (3, $$0, because state changes only on a second click$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-object-no-render', 'easy',
         $$State holds an object `user`, and the page shows its name. A click handler runs `user.name = "Bob"; setUser(user);`. Why does the page still show the old name?$$,
         $$React compares the new state with the old by identity, and this is the very same object. Treat state as read-only and pass a new object: `setUser({ ...user, name: "Bob" })`.$$,
         'https://react.dev/reference/react/useState#ive-updated-the-state-but-the-screen-doesnt-update',
         ARRAY['state', 'immutability']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$React shows changes in objects only after a reload$$, false),
  (1, $$React needs to be given the new name, not the whole object$$, false),
  (2, $$React makes objects in state impossible to change$$, false),
  (3, $$React was given the same object, so it saw no change$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lift-state-to-common-parent', 'easy',
         $$Two sibling components must always show the same value, and the user can change it in either of them. Where does React advise you to keep it?$$,
         $$Each piece of state should have one owner. The parent passes the value down, along with a function that the children call to change it, so the two can never disagree.$$,
         'https://react.dev/learn/sharing-state-between-components#lifting-state-up-by-example',
         ARRAY['state', 'props']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In their closest common parent, which passes it down$$, true),
  (1, $$In both of them, with effects that copy each change across$$, false),
  (2, $$In the first one, which passes it to the second as a prop$$, false),
  (3, $$In the page itself, from which both read it as they render$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compute-instead-of-storing', 'easy',
         $$A form keeps `firstName` and `lastName` in state, and also shows the full name. How does React advise you to handle the full name?$$,
         $$Anything that can be worked out from props or state should not be state itself. A stored copy has to be kept up to date by hand, and sooner or later it will be wrong.$$,
         'https://react.dev/learn/choosing-the-state-structure#avoid-redundant-state',
         ARRAY['state', 'derived-values']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep it in state too, and update it in an effect$$, false),
  (1, $$Keep it in state too, and set it in each handler$$, false),
  (2, $$Work it out from the two names each time it renders$$, true),
  (3, $$Keep it in a ref, so that it needs no extra render at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'value-without-on-change', 'easy',
         $$React renders `<input value={name} />`, where `name` is state. There is no `onChange` handler. What happens when the user types in the box?$$,
         $$An input with a `value` is controlled: it always shows what React was told to show. To let the user type, `onChange` has to put the new text into the state.$$,
         'https://react.dev/reference/react-dom/components/input#my-text-input-doesnt-update-when-i-type-into-it',
         ARRAY['forms', 'controlled-inputs']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The text changes, and `name` changes with it$$, false),
  (1, $$The text stays as it was, whatever the user types$$, true),
  (2, $$The text changes, but `name` keeps the value that it had$$, false),
  (3, $$The text changes once the user leaves the box$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-as-key-mixes-up-boxes', 'medium',
         $$A list renders an `Item` component for each entry, with the entry's index as the `key`. Each `Item` has a text box, and keeps the typed text in its own state. The user types in the first box, and then a new entry is added at the front of the list. Where is the typed text now?$$,
         $$React matches components by key. Key 0 used to mean the old first entry and now means the new one, so the new entry gets the old component and its text. A key that belongs to the entry, such as its id, avoids this.$$,
         'https://www.freecodecamp.org/news/react-fun-with-keys-68f4c8c36f3e/',
         ARRAY['keys', 'lists']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the first box, which now belongs to the new entry$$, true),
  (1, $$In the second box, which still belongs to the old entry$$, false),
  (2, $$In no box, as React builds the whole list again$$, false),
  (3, $$In both boxes, as the new entry copies the old one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'new-key-resets-state', 'medium',
         $$`<Draft contact={c} />` keeps the text that the user types in its own state. When the user picks another contact, the old text is still there. Which change gives each contact an empty box?$$,
         $$React keeps the state of a component while the same kind of component stays in the same place. A different key tells React that this is a different component, so it starts with fresh state.$$,
         'https://react.dev/learn/preserving-and-resetting-state#resetting-a-form-with-a-key',
         ARRAY['keys', 'state']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Wrap `Draft` in `memo`, so that it is compared$$, false),
  (1, $$Pass the contact to `Draft` through a context$$, false),
  (2, $$Move the text that is typed in `Draft` from state to a ref$$, false),
  (3, $$Give `Draft` a `key` that holds the id of the contact$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cleanup-before-next-effect', 'medium',
         $$An effect depends on `roomId`. It connects to that room, and returns a function that disconnects. The component stays on the page while `roomId` changes from `a` to `b`. What does React do?$$,
         $$React runs the clean-up with the old values before it runs the effect with the new ones. An effect describes how to stay in step with something outside React, and not only what to do when the component appears.$$,
         'https://react.dev/reference/react/useEffect#connecting-to-an-external-system',
         ARRAY['effects', 'clean-up']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It connects to `b`, and then disconnects from `a`$$, false),
  (1, $$It connects to `b`, and leaves `a` when it unmounts$$, false),
  (2, $$It disconnects from `a`, and then connects to `b`$$, true),
  (3, $$It stays with `a`, as the effect has already run$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ref-does-not-render', 'medium',
         $$A component displays `count.current`, where `count` is a ref. A click handler adds 1 to `count.current` and does nothing else. What does the user see after the click?$$,
         $$A ref keeps a value between renders, but React does not watch it. Use state for anything that is displayed, and a ref for things such as a timer's id.$$,
         'https://react.dev/learn/referencing-values-with-refs#differences-between-refs-and-state',
         ARRAY['refs', 'state']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new number, as a ref is shown as soon as it changes$$, false),
  (1, $$The old number, as changing a ref starts no render$$, true),
  (2, $$The old number, as a ref is reset by each render$$, false),
  (3, $$An error, as a ref can hold only a page element$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strict-mode-calls-twice', 'medium',
         $$In development, React's Strict Mode calls each component function twice when it renders. Which kind of mistake does this help you to notice?$$,
         $$Rendering should be pure: the same props and state give the same output, and nothing else is changed. A pure component does not care about the second call, while an impure one often shows it. The extra call is not made in production.$$,
         'https://react.dev/reference/react/StrictMode#fixing-bugs-found-by-double-rendering-in-development',
         ARRAY['strict-mode', 'purity']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rendering code that takes too long for a smooth page$$, false),
  (1, $$State that is kept much higher in the tree than it needs to be$$, false),
  (2, $$Event handlers that are attached to the wrong element$$, false),
  (3, $$Rendering code that also changes something outside itself$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'context-gets-past-memo', 'medium',
         $$A component is wrapped in `memo` and takes no props. It reads the theme with `useContext`. What happens to it when the theme changes?$$,
         $$`memo` only skips a render when the parent renders and the props are the same. A change in the component's own state, or in a context that it reads, still renders it.$$,
         'https://react.dev/reference/react/memo#updating-a-memoized-component-using-a-context',
         ARRAY['context', 'memo']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It renders again, as `memo` only compares its props$$, true),
  (1, $$It keeps the old theme, as its props are the same$$, false),
  (2, $$It renders again only if its parent component does so too$$, false),
  (3, $$It throws an error, as `memo` rules out contexts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'timer-with-stale-count', 'hard',
         $$An effect with an empty list of dependencies starts a timer that calls `setN(n + 1)` every second. `n` starts at 0 and is shown on the page. What does the user see?$$,
         $$The effect ran once, so its function always sees the `n` of the first render and keeps setting 1. `setN(x => x + 1)` does not read the old `n`, and counts correctly.$$,
         'https://react.dev/learn/removing-effect-dependencies#why-is-suppressing-the-dependency-linter-so-dangerous',
         ARRAY['effects', 'closures']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It goes up by 1 every second$$, false),
  (1, $$It stays at 0 the whole time$$, false),
  (2, $$It goes to 1 and stays there$$, true),
  (3, $$It goes to 1, and then back to 0$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'new-object-defeats-memo', 'hard',
         $$`Chart` is wrapped in `memo`. Its parent renders `<Chart size={{ w: 300 }} />`, and the React Compiler is not in use. `Chart` still renders each time that its parent does. Why?$$,
         $$`memo` compares each prop with the old one by identity. Two objects with the same content are still two objects, so the prop looks new. Pass the number itself, or keep one object between renders.$$,
         'https://react.dev/reference/react/memo#my-component-rerenders-when-a-prop-is-an-object-or-array',
         ARRAY['memo', 'props']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A parent always renders all of its children along with it$$, false),
  (1, $$Each render of the parent makes a new `size` object$$, true),
  (2, $$`memo` only works on components without any props$$, false),
  (3, $$`memo` compares only the names of the props it gets$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'late-answer-overwrites', 'hard',
         $$Whenever the text in a search box changes, an effect fetches results and stores whatever arrives in state. The user types `hell` and then `hello`. How can the page end up with the results for `hell`?$$,
         $$Requests need not finish in the order in which they were sent, and the last answer to arrive wins. The effect's clean-up function should mark its own request as out of date, so that a late answer is ignored.$$,
         'https://react.dev/learn/you-might-not-need-an-effect#fetching-data',
         ARRAY['effects', 'race-conditions']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The effect for `hello` does not run until `hell` has finished$$, false),
  (1, $$The browser refuses the second request while one is running$$, false),
  (2, $$React may run the effect for `hello` before the one for `hell`$$, false),
  (3, $$The answer for `hell` may arrive after the one for `hello`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'boundary-ignores-handlers', 'hard',
         $$An error boundary is a component that shows other content when something inside it fails. It wraps a button whose click handler throws an error. What does React do?$$,
         $$A boundary catches errors that are thrown while its children render. A handler runs later, when the page is already drawn, so React still knows what to show. Use `try` and `catch` in the handler.$$,
         'https://react.dev/reference/react/Component#catching-rendering-errors-with-an-error-boundary',
         ARRAY['error-boundaries', 'events']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It leaves the button in place, and the boundary does nothing$$, true),
  (1, $$It replaces the button by the other content of the boundary$$, false),
  (2, $$It removes the whole app from the page, as with any error$$, false),
  (3, $$It renders the button again, to see if the error goes away$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hydration-needs-the-same-output', 'hard',
         $$A page is rendered on the server and then hydrated in the browser, where React attaches itself to the finished HTML. A component shows the current time, taken from the clock while it renders. Why is this a problem?$$,
         $$React expects its first render in the browser to match the HTML from the server, and does not promise to repair every difference. Show the time only after hydration, for example from an effect.$$,
         'https://react.dev/reference/react-dom/client/hydrateRoot#hydrating-server-rendered-html',
         ARRAY['hydration', 'server-rendering']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The server cannot read a clock while it is rendering$$, false),
  (1, $$The first render in the browser differs from the HTML$$, true),
  (2, $$The component can no longer be updated after hydration$$, false),
  (3, $$The browser shows no HTML until hydration is complete$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transition-can-be-interrupted', 'hard',
         $$Typing in a box updates the box, and also a chart that is slow to render. The update of the chart is marked as a transition. What does this change?$$,
         $$A transition marks an update as less urgent. React can stop rendering the chart to handle a key press, and then starts on the chart again with the latest text. The chart itself does not get any faster.$$,
         'https://react.dev/reference/react/useTransition#starttransition-caveats',
         ARRAY['transitions', 'rendering']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The chart is rendered on a separate thread$$, false),
  (1, $$The render of the chart needs less work in total$$, false),
  (2, $$A key press can interrupt the render of the chart$$, true),
  (3, $$The chart waits until the user leaves the box$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'native-button-has-keyboard', 'easy',
         $$A `<div>` has a click handler and is styled to look like a button. It has no other attributes. What does a real `<button>` add?$$,
         $$The browser lets the user reach a `<button>` with the Tab key and press it with Enter or Space, and tells a screen reader that it is a button. A `<div>` has none of this unless you build it yourself.$$,
         'https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/Accessibility/HTML#use_semantic_ui_controls_where_possible',
         ARRAY['html', 'accessibility']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can be pressed by touch as well as by mouse$$, false),
  (1, $$It can hold an icon as well as a line of text$$, false),
  (2, $$It can pass clicks on to the elements around it$$, false),
  (3, $$It can be reached and pressed with the keyboard$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'page-source-is-not-the-dom', 'easy',
         $$A script adds a paragraph to a page after it has loaded. Is the paragraph in the HTML that the server sent for this page?$$,
         $$The browser builds a tree of objects, the DOM, from the HTML that it receives. Scripts change the tree, and the page on the screen follows the tree. The HTML that was sent stays as it was.$$,
         'https://developer.chrome.com/docs/devtools/dom#html_dom',
         ARRAY['dom', 'html']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as the script also changes the file on the server$$, false),
  (1, $$Yes, as the browser keeps the HTML and the DOM the same$$, false),
  (2, $$No, the script changed the browser's DOM, not that HTML$$, true),
  (3, $$No, as a script can change styles but not add elements$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'debounce-waits-for-a-pause', 'easy',
         $$A search function is debounced by 300 milliseconds, in the usual form that runs at the end. A user types for five seconds without ever pausing for that long, and then stops. When does the search run?$$,
         $$Debouncing waits until the calls have stopped for the given time, and then runs once. Throttling would run the search at a steady rate while the user was still typing.$$,
         'https://developer.mozilla.org/en-US/docs/Glossary/Debounce',
         ARRAY['debounce', 'events']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Once, 300 milliseconds after the last key press$$, true),
  (1, $$Once, 300 milliseconds after the first key press$$, false),
  (2, $$Every 300 milliseconds while the user is typing$$, false),
  (3, $$After every key press, but 300 milliseconds late$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'defer-keeps-the-order', 'medium',
         $$Two classic scripts are in separate files, and the second needs the first. Neither may hold up the parsing of the HTML. Which attribute should both have, and why?$$,
         $$Both attributes let the browser download the files while it parses. `defer` runs them after parsing and in order, while `async` runs each one as soon as it arrives, so the second could run first.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/script#defer',
         ARRAY['scripts', 'parsing']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`async`, because the scripts then run in the order written$$, false),
  (1, $$`async`, because each script then waits for the whole page$$, false),
  (2, $$`defer`, because the scripts then run in the order written$$, true),
  (3, $$`defer`, because each script then runs as soon as it arrives$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-listener-on-the-list', 'medium',
         $$A page has one click listener, on a `<ul>`. Later, a script adds a new `<li>` to the list, and the user clicks this item. What happens?$$,
         $$By default, a click is handled on the element that was clicked, and then on each element around it. One listener on the parent can therefore serve all the items, including later ones. This is called event delegation.$$,
         'https://javascript.info/event-delegation#summary',
         ARRAY['events', 'delegation']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, as the new item has no listener of its own$$, false),
  (1, $$The listener runs, as the click bubbles up to the list$$, true),
  (2, $$Nothing, as the item was added after the listener$$, false),
  (3, $$The listener runs, as new items get a copy of it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-id-beats-many-classes', 'medium',
         $$In one style sheet, a rule for `#menu` sets the text to red, and a rule for `.a.b.c.d` sets it to blue. Both match the same element directly. There are no layers, and nothing is marked `!important`. Which colour wins?$$,
         $$Specificity is compared in steps: first the number of ids, then classes, then element names. A later step counts only if the earlier ones are equal. The order in the file matters only when all of them are equal.$$,
         'https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Cascade/Specificity#three-column_comparison',
         ARRAY['css', 'specificity']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Red, as one id outweighs any number of classes$$, true),
  (1, $$Blue, as four classes outweigh a single id$$, false),
  (2, $$Red, but only if its rule is the later of the two$$, false),
  (3, $$Blue, but only if its rule is the later of the two$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'layout-thrashing-loop', 'hard',
         $$A loop goes through 500 paragraphs. In each pass, it reads `box.offsetWidth` and then sets the width of one paragraph. Why is this slow?$$,
         $$The browser would normally work out the layout once, after the script. But after a change in style, a question about size can be answered only with a fresh layout. Read the width once before the loop, and then do all the writes.$$,
         'https://web.dev/articles/avoid-large-complex-layouts-and-layout-thrashing#avoid_layout_thrashing',
         ARRAY['layout', 'performance']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each read copies the whole page into a script object$$, false),
  (1, $$Each write shows a new picture before the loop goes on$$, false),
  (2, $$Each write makes the browser parse the styles again$$, false),
  (3, $$Each read forces a new layout, as styles have changed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'html-address-cannot-change', 'hard',
         $$The names of a site's script files contain a hash of their content, and browsers may keep the files for a year. The page `/index.html` names these files. Why should browsers not keep that page for a year without asking again?$$,
         $$A changed script gets a new address, so an old copy does no harm. The address of the page stays the same, and a browser that trusts its old copy never learns the new names. The page should be checked with the server each time.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching#main_resources',
         ARRAY['http-caching', 'assets']
  FROM topics WHERE slug = 'react-browser'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An old copy of the page would load each script again every time$$, false),
  (1, $$An old copy of the page would go on asking for the old script files$$, true),
  (2, $$A page has to be sent again before any of its scripts are allowed to run$$, false),
  (3, $$A page is too large to be kept, while script files are small$$, false)
) AS v(position, text, is_correct);
