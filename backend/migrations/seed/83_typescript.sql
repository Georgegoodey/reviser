INSERT INTO topics (slug, title, path, description) VALUES ('typescript', $$TypeScript: types and the language$$, ARRAY['Programming', 'TypeScript'], $$How TypeScript checks JavaScript: erased types and structural typing, narrowing and discriminated unions, literal and generic types, types built from other types, and the limits of the checks at run time. It also covers the JavaScript behaviour underneath: equality, `this`, promises, the event loop and modules.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'types-erased', 'easy',
         $$A TypeScript function has the parameter `age: number`. At run time, plain JavaScript code calls it with the string `"36"`. What happens?$$,
         $$The compiler removes type annotations, so the running code contains no trace of `number` and nothing checks the argument. Types only find mistakes while the code is being compiled.$$,
         'https://www.typescriptlang.org/docs/handbook/2/basic-types.html#erased-types',
         ARRAY['types', 'run-time']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$TypeScript converts the string to the number 36$$, false),
  (1, $$A `TypeError` is thrown before the body runs$$, false),
  (2, $$The function runs, and `age` holds the string$$, true),
  (3, $$The call is skipped and returns `undefined`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'structure-not-name', 'easy',
         $$A function is declared as `greet(p: { name: string })`. The class `Dog` has a `name: string` and a `bark` method, and has no `implements` clause. Does TypeScript accept `greet(new Dog())`?$$,
         $$TypeScript compares types by their structure: a value fits if it has at least the members that are asked for. A declared link between the two types is not needed.$$,
         'https://www.typescriptlang.org/docs/handbook/type-compatibility.html#starting-out',
         ARRAY['structural-typing']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, because a `Dog` has the `name` that is needed$$, true),
  (1, $$Yes, because any object fits every other object type$$, false),
  (2, $$No, because `Dog` must first implement that type$$, false),
  (3, $$No, because `Dog` has a method that the type lacks$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'any-versus-unknown', 'easy',
         $$The variable `a` has the type `any` and `u` has the type `unknown`. How does TypeScript treat the calls `a.save()` and `u.save()`?$$,
         $$`any` switches checking off for that value. `unknown` also accepts every value, but you must find out what it is, for example with `typeof`, before you may use it.$$,
         'https://www.typescriptlang.org/docs/handbook/2/functions.html#unknown',
         ARRAY['any', 'unknown']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It rejects `a.save()` and accepts `u.save()`$$, false),
  (1, $$It accepts both, as neither type is known$$, false),
  (2, $$It rejects both until a check has been made$$, false),
  (3, $$It accepts `a.save()` and rejects `u.save()`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alias-can-name-union', 'easy',
         $$Which of these types can you declare with `type`, but not with `interface`?$$,
         $$A type alias can name any type, while an interface describes the shape of an object or function. In return, an interface can be declared again elsewhere to add members, and an alias cannot.$$,
         'https://www.typescriptlang.org/docs/handbook/2/everyday-types.html#differences-between-type-aliases-and-interfaces',
         ARRAY['type-aliases', 'interfaces']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`{ id: number }`, an object with one property$$, false),
  (1, $$`string | number`, a union of two basic types$$, true),
  (2, $$`(x: number) => string`, a type of function$$, false),
  (3, $$`{ id?: number }`, with an optional property$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strict-null-search', 'easy',
         $$With `strictNullChecks` on, `names.find(n => n === "Ada")` has the type `string | undefined`. What does the compiler do if you call `.toUpperCase()` directly on the result?$$,
         $$`find` returns `undefined` when nothing matches, and the option makes that part of the type. With the option off, the call would compile and could fail at run time.$$,
         'https://www.typescriptlang.org/docs/handbook/2/everyday-types.html#strictnullchecks-on',
         ARRAY['strict-null-checks', 'narrowing']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It accepts the call and adds a check for `undefined`$$, false),
  (1, $$It accepts the call, as `find` throws when it fails$$, false),
  (2, $$It reports an error, as `undefined` is not ruled out$$, true),
  (3, $$It reports an error, as `find` gives back an array$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'loose-and-strict-equality', 'easy',
         $$In JavaScript, `x` holds the string `"1"`. What are `x == 1` and `x === 1`?$$,
         $$`==` converts operands of different types before it compares them, here the string to a number. `===` never converts, so values of different types are not equal.$$,
         'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Equality_comparisons_and_sameness#loose_equality_using',
         ARRAY['javascript', 'equality']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`true` and `false`, as only `==` converts types$$, true),
  (1, $$`false` and `true`, as only `===` converts types$$, false),
  (2, $$`true` and `true`, as both of them convert types$$, false),
  (3, $$`false` and `false`, as neither converts types$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'module-runs-once', 'easy',
         $$A program loads an ES module (a file that uses `import` and `export`) whose top-level code creates a counter object. Two other files import that same module. How many counters are there?$$,
         $$A module is evaluated once, and everyone who imports it gets the same exports. State at the top level of a module is therefore shared by the whole program.$$,
         'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Modules/Module_graph#errors_from_evaluation',
         ARRAY['javascript', 'modules']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two, because each `import` runs the module again$$, false),
  (1, $$Two, because each file gets its own copy of the exports$$, false),
  (2, $$None, because an `import` loads types but no values$$, false),
  (3, $$One, because the module runs only once and is shared$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'typeof-narrows-union', 'easy',
         $$`id` has the type `string | number`. The code runs `if (typeof id === "string") { ... } else { ... }`. Which type does TypeScript give `id` in each branch?$$,
         $$TypeScript follows the test and narrows the type, so string methods are allowed in the first branch. What is left of the union remains for the `else` branch.$$,
         'https://www.typescriptlang.org/docs/handbook/2/narrowing.html#typeof-type-guards',
         ARRAY['narrowing', 'unions']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`string | number` in both, as that is its declared type$$, false),
  (1, $$`string` in the first, and `number` in the `else` branch$$, true),
  (2, $$`string` in the first, and `string | number` in the `else` branch$$, false),
  (3, $$`any` in both, as the type is known only at run time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exhaustive-never', 'medium',
         $$`shape` is a union of `Circle` and `Square`, told apart by the property `kind`. A `switch` on `shape.kind` handles both, and its `default` branch contains `const rest: never = shape;`. What is that line for?$$,
         $$Once every case is handled, nothing is left and `shape` has the type `never`, which has no values. A new shape would still be possible in `default`, and it does not fit `never`, so the compiler points to the missing case.$$,
         'https://www.typescriptlang.org/docs/handbook/2/narrowing.html#exhaustiveness-checking',
         ARRAY['discriminated-unions', 'never']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gives a compile error when a new shape is not handled$$, true),
  (1, $$It throws an error at run time when an unknown shape arrives$$, false),
  (2, $$It stops other files from adding a shape to the union$$, false),
  (3, $$It switches off type checking inside the `default` branch$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'guard-for-outside-data', 'medium',
         $$A program receives `const data: unknown = JSON.parse(text);` and wants to use it as a `User`. Which step makes sure, at run time, that the data has the right form?$$,
         $$A function with the return type `data is User` is a type guard: where it returns `true`, the compiler treats `data` as a `User`. It trusts the test you wrote, so the test itself must be right. An `as` assertion checks nothing at run time.$$,
         'https://www.typescriptlang.org/docs/handbook/2/narrowing.html#using-type-predicates',
         ARRAY['type-guards', 'validation']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Write `data as User`, which tests the fields when the line runs$$, false),
  (1, $$Call a function that tests the fields and returns `data is User`$$, true),
  (2, $$Turn on `strict`, which tests all data that comes from outside$$, false),
  (3, $$Declare the result as `User` instead, which tests it on assignment$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'readonly-is-shallow', 'medium',
         $$An interface `Post` has the property `readonly tags: string[]`, and `post` is a `Post`. Which line does TypeScript reject?$$,
         $$`readonly` protects the property, not the value inside it, and it has no effect at run time. To stop changes to the array too, use the type `readonly string[]`.$$,
         'https://www.typescriptlang.org/docs/handbook/2/objects.html#readonly-properties',
         ARRAY['readonly', 'mutability']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`post.tags.push("new");`$$, false),
  (1, $$`post.tags[0] = "new";`$$, false),
  (2, $$`post.tags.length = 0;`$$, false),
  (3, $$`post.tags = ["new"];`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'literal-type-widened', 'medium',
         $$`setTheme` accepts only `"light" | "dark"`. After `const opts = { theme: "dark" };` the call `setTheme(opts.theme)` is a compile error. Why?$$,
         $$`const` fixes the variable, not the properties of the object. Writing `{ theme: "dark" } as const` keeps the literal type `"dark"` and makes the property `readonly`, so the call is accepted.$$,
         'https://www.typescriptlang.org/docs/handbook/2/everyday-types.html#literal-inference',
         ARRAY['literal-types', 'as-const']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`const` makes `opts` private, so its fields are hidden$$, false),
  (1, $$`theme` got the type `string`, as it may be changed later$$, true),
  (2, $$`opts` has no interface, so its fields have no type at all$$, false),
  (3, $$A union of strings accepts only text typed in the call itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mapped-type-optional', 'medium',
         $$`T` is an object type. What does the mapped type `{ [K in keyof T]?: T[K] }` produce?$$,
         $$`keyof T` is the union of the property names, and the mapped type goes through them one by one. The `?` makes each property optional. TypeScript has this built in as `Partial<T>`, which suits functions that update some fields.$$,
         'https://www.typescriptlang.org/docs/handbook/2/mapped-types.html#mapping-modifiers',
         ARRAY['mapped-types', 'utility-types']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the properties of `T` that are optional$$, false),
  (1, $$The same properties as `T`, but all of the type `string`$$, false),
  (2, $$The same properties as `T`, but all of them optional$$, true),
  (3, $$Any properties at all, as long as `T` has one of them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'detached-method-this', 'medium',
         $$`const user = { name: "Ada", hello() { return this.name; } };` In a module, which always runs in strict mode, you write `const f = user.hello; f();`. What happens?$$,
         $$For an ordinary function, `this` is decided by how it is called, not by where it was written. `user.hello()` sets it to `user`, but a plain `f()` does not. An arrow function such as `() => user.hello()` avoids the problem.$$,
         'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/this#function_context',
         ARRAY['javascript', 'this']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns `"Ada"`, because `hello` was defined in `user`$$, false),
  (1, $$It returns `"Ada"`, because `f` holds a copy of `user`$$, false),
  (2, $$It returns `undefined`, because a copied method does not run$$, false),
  (3, $$It throws, because `this` is `undefined` in the call `f()`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'promise-before-timer', 'medium',
         $$What is the order of the output? `setTimeout(() => log("A"), 0); Promise.resolve().then(() => log("B")); log("C");`$$,
         $$The running code always finishes first. Promise callbacks are microtasks, and all of them run before the event loop takes the next task, such as a timer, even one with a delay of 0.$$,
         'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Using_promises#task_queues_vs._microtasks',
         ARRAY['javascript', 'event-loop', 'promises']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A, B, C$$, false),
  (1, $$C, A, B$$, false),
  (2, $$C, B, A$$, true),
  (3, $$B, C, A$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'template-literal-combinations', 'medium',
         $$A template literal type builds string types in the way that a template string builds strings. One joins the union `"top" | "bottom"`, a hyphen and the union `"left" | "right"`. What is the result?$$,
         $$With several unions, TypeScript takes every combination. A misspelt name such as `"top-lfet"` is then a compile error. The number of combinations multiplies, so large unions soon become a burden.$$,
         'https://www.typescriptlang.org/docs/handbook/2/template-literal-types.html',
         ARRAY['template-literal-types', 'unions']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A union of the four possible strings, such as `"top-right"`$$, true),
  (1, $$A union of two strings, `"top-left"` and `"bottom-right"`$$, false),
  (2, $$The type `string`, as joined text is never a literal type$$, false),
  (3, $$A compile error, as only one union can be used at a time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'declaration-file-is-trusted', 'medium',
         $$A package contains JavaScript and a declaration file (`.d.ts`). The declaration says that `getId()` returns a string, but the JavaScript returns a number. What happens in your TypeScript code?$$,
         $$The compiler assumes that the declaration file describes the JavaScript correctly, and does not look at the JavaScript itself. A wrong or outdated declaration therefore gives you types that do not match the real values.$$,
         'https://www.typescriptlang.org/docs/handbook/modules/theory.html#the-role-of-declaration-files',
         ARRAY['declaration-files', 'run-time']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The compiler reads the JavaScript and reports the mismatch$$, false),
  (1, $$It compiles as if you got a string, but you get a number$$, true),
  (2, $$The number is turned into a string as the package is loaded$$, false),
  (3, $$The call throws an error, because the files disagree$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'excess-property-in-literal', 'hard',
         $$`const p: { name: string } = { name: "Ada", age: 36 };` is a compile error. If you first store the object in a variable without a type, you can assign that variable to `p`. Why does TypeScript treat the two cases differently?$$,
         $$Structural typing allows extra properties, so the object does fit the type. In a fresh object literal, however, an unknown property is often a spelling mistake that nothing would ever read, so TypeScript adds a special check there.$$,
         'https://www.typescriptlang.org/docs/handbook/2/objects.html#excess-property-checks',
         ARRAY['excess-property-checks', 'structural-typing']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Storing the object in a variable first removes its extra property$$, false),
  (1, $$The rules of structural typing forbid extra properties in every object$$, false),
  (2, $$Only literals are compared with the type, and variables are trusted$$, false),
  (3, $$An unknown property in a new object literal is probably a mistake$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-signature-hides-undefined', 'hard',
         $$`strict` is on, but no other checking option. After `const ages: Record<string, number> = { Ada: 36 };` you write `const n = ages["Bob"];`. What do you get?$$,
         $$`Record<string, number>` says that any string key gives a number, and TypeScript does not warn you that a key may be missing. The separate option `noUncheckedIndexedAccess` adds `undefined` to the type, so that you have to test for it.$$,
         'https://www.typescriptlang.org/tsconfig/#noUncheckedIndexedAccess',
         ARRAY['index-signatures', 'undefined']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`n` has the type `number`, but its value is `undefined`$$, true),
  (1, $$`n` has the type `number | undefined`, and its value is `undefined`$$, false),
  (2, $$A compile error, because `Bob` is not a key of `ages`$$, false),
  (3, $$An error at run time, because the key does not exist$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'satisfies-keeps-own-type', 'hard',
         $$The object `palette` has an array in `red` and a string in `green`. What do you gain by writing `satisfies Record<string, string | number[]>` after it (TypeScript 4.9 or later), instead of giving the variable that type?$$,
         $$An annotation replaces the type of the variable, so `palette.green` would be `string | number[]` and string methods would be refused. `satisfies` checks the object against the type and then leaves the more precise type in place.$$,
         'https://www.typescriptlang.org/docs/handbook/release-notes/typescript-4-9.html#the-satisfies-operator',
         ARRAY['satisfies', 'inference']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The object is checked at run time as well as on compiling$$, false),
  (1, $$The object is not checked, but editors show its type to the reader$$, false),
  (2, $$The object is checked, but `green` is still known to be a string$$, true),
  (3, $$The object is checked, and it can no longer be changed afterwards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conditional-type-distributes', 'hard',
         $$Given `type NonString<T> = T extends string ? never : T;`, what is `NonString<string | number | boolean>`?$$,
         $$A conditional type on a bare type parameter is applied to each member of a union separately, and the results are joined again. `never` adds nothing to a union, so it drops out. The built-in `Exclude` works in this way.$$,
         'https://www.typescriptlang.org/docs/handbook/2/conditional-types.html#distributive-conditional-types',
         ARRAY['conditional-types', 'unions']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`never`, as one of the members is a `string`$$, false),
  (1, $$`number | boolean`, as each member is tested alone$$, true),
  (2, $$`string | number | boolean`, as the whole union is not a `string`$$, false),
  (3, $$`string`, as it is the only member that passes the test$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'key-as-type-parameter', 'hard',
         $$`function get<T, K extends keyof T>(obj: T, key: K): T[K]` returns one property of an object. Why does the key have its own type parameter `K`, instead of simply `key: keyof T`?$$,
         $$`K` stands for the one key that was passed, so `get(user, "age")` has the type of `age`. With `key: keyof T` alone, the compiler would know only that it is some key, and the result would be the union of all the property types.$$,
         'https://www.typescriptlang.org/docs/handbook/release-notes/typescript-2-1.html#keyof-and-lookup-types',
         ARRAY['generics', 'keyof']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The function then also accepts names that the object does not have$$, false),
  (1, $$The key is then checked again when the program is running$$, false),
  (2, $$The call then works without the caller passing the object itself$$, false),
  (3, $$The result then has the type of the property that was asked for$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'infer-names-a-part', 'hard',
         $$In `type Item<T> = T extends (infer U)[] ? U : never;`, what does `infer U` do?$$,
         $$`infer` works like pattern matching on types: if `T` fits the pattern of an array, `U` stands for the type found in that place. `Item<string[]>` is `string`, and `Item<number>` is `never`.$$,
         'https://www.typescriptlang.org/docs/handbook/2/conditional-types.html#inferring-within-conditional-types',
         ARRAY['conditional-types', 'infer']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gives a name to the element type found inside `T`$$, true),
  (1, $$It lets the caller pass `U` as a second type argument$$, false),
  (2, $$It makes every use of `Item` without an array an error$$, false),
  (3, $$It reads the type of the first element at run time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'returned-promise-escapes-catch', 'hard',
         $$An `async` function contains `try { return load(); } catch { return []; }`. `load()` returns a promise that is rejected later. What does the caller get?$$,
         $$`return load()` leaves the `try` block at once and hands the promise on, so its later failure happens outside. With `return await load()`, the rejection is thrown inside the block and `catch` can handle it.$$,
         'https://typescript-eslint.io/rules/return-await/#in-try-catch',
         ARRAY['javascript', 'promises', 'error-handling']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A promise of `[]`, because the `catch` block handles it$$, false),
  (1, $$A rejected promise, because the `catch` block never runs$$, true),
  (2, $$A promise that never settles, because the error is lost$$, false),
  (3, $$An immediate exception, because `load()` was not awaited$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'narrowing-lost-in-callback', 'hard',
         $$With `strict` on, `id` is a `let` variable of the type `string | null`. Inside `if (id !== null)` you start `setTimeout(() => send(id), 1000)`, and a later line sets `id = null`. Why does the compiler say that `id` may be `null` in the callback?$$,
         $$The test holds only for code that runs straight after it. Since TypeScript 5.4 the narrowed type is kept in such a callback if the variable is not assigned again afterwards. Copying the value into a `const` also solves it.$$,
         'https://www.typescriptlang.org/docs/handbook/release-notes/typescript-5-4.html#preserved-narrowing-in-closures-following-last-assignments',
         ARRAY['narrowing', 'closures']
  FROM topics WHERE slug = 'typescript'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `let` variable is never narrowed, only a `const` is$$, false),
  (1, $$A test with `!==` does not narrow, only `typeof` does$$, false),
  (2, $$The callback runs later, when `id` may have been changed$$, true),
  (3, $$A callback gets a copy of `id` in which `null` is allowed$$, false)
) AS v(position, text, is_correct);
