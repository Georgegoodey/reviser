INSERT INTO topics (slug, title, description)
VALUES ('python-data-modelling', $$Python: data modelling and idioms$$, $$Dataclasses, protocols, Decimal, immutability, typing, itertools, async iteration, regular expressions, idempotency, graph grouping, hashing and soft state.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'frozen-dataclass-hash', 'hard',
         $$Which statement about `__hash__` on a dataclass is correct?$$,
         $$With `eq=True` (the default) a non-frozen dataclass gets `__hash__ = None`, because it is mutable. Only when `eq` and `frozen` are both true does `@dataclass` generate a `__hash__`, so a frozen instance can be a set member or dict key.$$,
         'https://docs.python.org/3/library/dataclasses.html#dataclasses.dataclass',
         ARRAY['dataclasses', 'hashing']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A plain `@dataclass` is always hashable because every class inherits `object.__hash__`$$, false),
  (1, $$`frozen=True` alone makes the class unhashable, because frozen objects cannot be stored$$, false),
  (2, $$`@dataclass(frozen=True)` gets a generated `__hash__`, while a plain `@dataclass` is unhashable$$, true),
  (3, $$`__hash__` is generated only when you pass `unsafe_hash=True`, whatever the other options$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dataclass-mutable-default', 'medium',
         $$What happens when you write `items: list = []` as a field in a `@dataclass`, and what is the correct fix?$$,
         $$The decorator rejects unhashable (so assumed mutable) defaults with a `ValueError`, because every instance would otherwise share one list. Use `field(default_factory=list)` so a new list is built for each instance.$$,
         'https://docs.python.org/3/library/dataclasses.html#mutable-default-values',
         ARRAY['dataclasses', 'defaults']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It raises `ValueError` at class creation, and the fix is `items: list = field(default_factory=list)`$$, true),
  (1, $$It works, and each instance silently receives its own copy of the empty list$$, false),
  (2, $$It raises `TypeError` the first time an instance is created, and the fix is `items: list = list`$$, false),
  (3, $$It works, but every instance shares one list, which is fixed by marking the class `frozen=True`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dataclass-post-init', 'medium',
         $$When does a dataclass call its `__post_init__` method?$$,
         $$The generated `__init__` calls `self.__post_init__()` after it has assigned the fields, which makes it the place for validation or derived values. It is not a general hook for later assignments.$$,
         'https://docs.python.org/3/library/dataclasses.html#post-init-processing',
         ARRAY['dataclasses', 'init']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Before the generated `__init__` assigns any field, so it can supply the values itself$$, false),
  (1, $$Every time any field is assigned a new value after construction$$, false),
  (2, $$Only when the instance is copied with `dataclasses.replace()`$$, false),
  (3, $$At the end of the generated `__init__`, after the fields have been set$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dataclass-replace-post-init', 'hard',
         $$Why does `dataclasses.replace(obj, x=1)` on a dataclass that defines `__post_init__` also run that validation?$$,
         $$`replace()` builds the new object by calling the class's `__init__`, so `__post_init__` runs again on the new instance. It does not copy the old object's state around the constructor.$$,
         'https://docs.python.org/3/library/dataclasses.html#dataclasses.replace',
         ARRAY['dataclasses', 'init']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It clones the object with `copy.copy`, which re-runs every method that was defined$$, false),
  (1, $$It calls `__init__` to create the new object, so `__post_init__` runs again$$, true),
  (2, $$It mutates `obj` in place and then calls `__post_init__` on that same object$$, false),
  (3, $$Validation runs only because the class happens to be frozen$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutable-default-argument', 'medium',
         $$Given `def add(item, bucket=[]): bucket.append(item); return bucket`, what do the calls `add(1)` then `add(2)` return?$$,
         $$A default value is evaluated once, when the `def` statement runs, so every call that omits `bucket` shares the same list. The usual fix is `bucket=None` and creating `[]` inside the body when it is `None`.$$,
         'https://docs.python.org/3/tutorial/controlflow.html#default-argument-values',
         ARRAY['functions', 'defaults']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`[1]` then `[2]`, since each call builds a fresh empty list$$, false),
  (1, $$`[1]` then a `TypeError`, since the default list is consumed after one use$$, false),
  (2, $$`[1]` then `[1, 2]`, since the same default list is reused between calls$$, true),
  (3, $$`[1]` then `[2, 1]`, since the default list is prepended to$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'default-evaluated-at-definition', 'hard',
         $$A function is declared as `def log(msg, when=time.time()): ...`. When does `time.time()` run?$$,
         $$Default expressions are evaluated once, in the defining scope, at the point the function is defined. Every call that omits `when` therefore sees the same stale timestamp, and the fix is a `None` sentinel resolved inside the body.$$,
         'https://docs.python.org/3/tutorial/controlflow.html#default-argument-values',
         ARRAY['functions', 'defaults']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Once, when the `def` statement executes, so every defaulted call gets the same value$$, true),
  (1, $$On every call that omits `when`, so each call gets a fresh timestamp$$, false),
  (2, $$On the first call that omits `when`, and the result is then cached$$, false),
  (3, $$Lazily, the first time `when` is read inside the function body$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutable-class-attribute-shared', 'medium',
         $$A class declares `tricks = []` at class level and a method does `self.tricks.append(x)`. What is the consequence?$$,
         $$A class variable belongs to the class, so all instances see the same list and appends from one instance show up in the others. Mutable per-instance state belongs in `__init__` as `self.tricks = []`.$$,
         'https://docs.python.org/3/tutorial/classes.html#class-and-instance-variables',
         ARRAY['classes', 'defaults']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each instance gets its own copy of the list when it is created$$, false),
  (1, $$All instances share a single list, so a change through one appears in all$$, true),
  (2, $$Python raises `AttributeError`, because class attributes are read-only through `self`$$, false),
  (3, $$Only subclass instances share the list, while direct instances copy it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'protocol-structural-typing', 'easy',
         $$What distinguishes a `typing.Protocol` from an abstract base class when you use it as a type?$$,
         $$A protocol uses structural subtyping: any class that has the required methods and attributes is accepted by a type checker without inheriting from it. An ABC needs explicit inheritance or registration.$$,
         'https://docs.python.org/3/library/typing.html#typing.Protocol',
         ARRAY['typing', 'protocol']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A class must list the protocol as a base class before a type checker accepts it$$, false),
  (1, $$Python raises `TypeError` at call time when an argument lacks one of the methods$$, false),
  (2, $$Protocols can only describe data attributes, never methods$$, false),
  (3, $$A class matches by having the required members, with no inheritance needed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decimal-construct-from-str', 'medium',
         $$Which expression gives a `Decimal` that is exactly one tenth?$$,
         $$`Decimal('0.1')` keeps the digits you wrote. `Decimal(0.1)` and `Decimal.from_float(0.1)` capture the binary float's exact value, which is slightly more than one tenth, so build money values from strings or integers.$$,
         'https://docs.python.org/3/library/decimal.html#decimal.Decimal.from_float',
         ARRAY['decimal', 'money']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Decimal(0.1)`$$, false),
  (1, $$`Decimal.from_float(0.1)`$$, false),
  (2, $$`Decimal('0.1')`$$, true),
  (3, $$`Decimal(float('0.1'))`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decimal-quantize', 'easy',
         $$What does `Decimal('3.214').quantize(Decimal('0.01'))` return?$$,
         $$`quantize()` rounds the first value so that it has the exponent of the second, here two decimal places, which is the standard way to round money to cents. The result is `Decimal('3.21')`.$$,
         'https://docs.python.org/3/library/decimal.html#decimal.Decimal.quantize',
         ARRAY['decimal', 'rounding']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Decimal('3.21')`$$, true),
  (1, $$`Decimal('3.2')`$$, false),
  (2, $$`Decimal('3.214')`, because `quantize` never changes the digits$$, false),
  (3, $$`Decimal('3.22')`, because `quantize` always rounds up$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decimal-default-rounding', 'hard',
         $$With the default decimal context, what does `Decimal('2.665').quantize(Decimal('0.01'))` return?$$,
         $$The default context rounds with `ROUND_HALF_EVEN`, so a tie goes to the nearest even digit and 2.665 becomes 2.66. Pass `rounding=ROUND_HALF_UP` if you want the schoolbook result of 2.67.$$,
         'https://docs.python.org/3/library/decimal.html#decimal.ROUND_HALF_EVEN',
         ARRAY['decimal', 'rounding']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Decimal('2.67')`, because ties always round up by default$$, false),
  (1, $$`Decimal('2.66')`, because ties go to the nearest even digit by default$$, true),
  (2, $$`Decimal('2.665')`, because the value is already exact$$, false),
  (3, $$It raises `InvalidOperation`, because a tie cannot be rounded$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'frozenset-hashable', 'easy',
         $$Why would you choose a `frozenset` over a `set` for a constant collection?$$,
         $$A `frozenset` is immutable and hashable, so it can be a dictionary key or an element of another set, and it cannot be changed by accident. A `set` is mutable and therefore has no hash value.$$,
         'https://docs.python.org/3/library/stdtypes.html#frozenset',
         ARRAY['frozenset', 'immutability']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps its elements in insertion order, while a `set` does not$$, false),
  (1, $$It allows duplicate elements, which a `set` rejects$$, false),
  (2, $$It is mutable but faster, since it skips hash checks$$, false),
  (3, $$It is immutable and hashable, so it can be a dict key or a set member$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'literal-type', 'easy',
         $$What does the annotation `status: Literal['active', 'withdrawn']` express?$$,
         $$`Literal` tells type checkers that the value must be equal to one of the listed literals, so a typo such as `'activ'` is reported before the code runs. It is a type hint, not a runtime-enforced class.$$,
         'https://docs.python.org/3/library/typing.html#typing.Literal',
         ARRAY['typing', 'literal']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The attribute is an instance of a special class that raises `ValueError` for other strings$$, false),
  (1, $$The attribute may hold any string, but only these two have special meaning$$, false),
  (2, $$A type checker should accept only those exact values for `status`$$, true),
  (3, $$Both strings are compiled into integer codes for faster comparison$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'enum-comparison', 'medium',
         $$For a plain `Enum` class `Color`, what does `Color.RED < Color.BLUE` do?$$,
         $$Members of a plain `Enum` are compared by identity and support equality, but ordered comparisons are not defined, so `<` raises `TypeError`. Use `IntEnum` if you really need members to behave like ordered integers.$$,
         'https://docs.python.org/3/howto/enum.html#comparisons',
         ARRAY['enum', 'comparison']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It raises `TypeError`, because ordered comparisons are not supported on plain enum members$$, true),
  (1, $$It compares the member values and returns a boolean$$, false),
  (2, $$It compares the order in which the members were defined$$, false),
  (3, $$It returns `NotImplemented` to the caller as a value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'abstract-collection-parameters', 'medium',
         $$Following the Python typing documentation, how should you annotate a function parameter that the function only reads from?$$,
         $$The typing docs recommend an abstract collection type, such as `Sequence`, `Iterable` or `Mapping`, for arguments rather than `list` or `dict`. Callers can then pass tuples, generators or other mappings, while return types can stay concrete.$$,
         'https://docs.python.org/3/library/typing.html#typing.List',
         ARRAY['typing', 'abstract-types']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Always the concrete type, such as `list` or `dict`, so that mistakes are caught early$$, false),
  (1, $$An abstract type such as `Sequence`, `Iterable` or `Mapping`, whichever the function needs$$, true),
  (2, $$`Any`, so that a type checker never rejects a caller$$, false),
  (3, $$The `typing.List` or `typing.Dict` aliases, which accept every container$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zip-strict', 'medium',
         $$What does `zip(names, values, strict=True)` change compared with plain `zip(names, values)`?$$,
         $$By default `zip` stops silently at the shortest input, which can hide a bug that produced mismatched lengths. With `strict=True` it raises `ValueError` as soon as one iterable runs out before the others.$$,
         'https://docs.python.org/3/library/functions.html#zip',
         ARRAY['zip', 'builtins']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It pads the shorter iterable with `None` so no data is lost$$, false),
  (1, $$It converts the result from an iterator into a list$$, false),
  (2, $$It sorts both iterables first so the items pair up$$, false),
  (3, $$It raises `ValueError` if the iterables have different lengths$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'combinations-pair-count', 'medium',
         $$How many tuples does `list(itertools.combinations(range(5), 2))` produce, which is also the number of pairs to check in a group of five?$$,
         $$`combinations` yields r-length selections in which order does not matter and no element repeats, so there are 5! / (2! * 3!) = 10 of them. Counting ordered pairs would give 20 (permutations), and that is not what `combinations` does.$$,
         'https://docs.python.org/3/library/itertools.html#itertools.combinations',
         ARRAY['itertools', 'combinations']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$20, because `(a, b)` and `(b, a)` are both produced$$, false),
  (1, $$25, because every element is paired with every element$$, false),
  (2, $$10, because each unordered pair is produced once$$, true),
  (3, $$5, because there is one tuple per element$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'async-generator', 'easy',
         $$What do you get by calling an `async def` function whose body contains `yield`?$$,
         $$A `yield` inside `async def` makes it an asynchronous generator function, and calling it returns an asynchronous generator object. You consume it with `async for`, which lets the producer await between items.$$,
         'https://docs.python.org/3/reference/expressions.html#asynchronous-generator-functions',
         ARRAY['async', 'generators']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An asynchronous generator that you iterate with `async for`$$, true),
  (1, $$A coroutine that you `await` once to get a list of every yielded value$$, false),
  (2, $$An ordinary generator that you iterate with `for`$$, false),
  (3, $$A `SyntaxError`, because `yield` is not allowed in `async def`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 're-compile-reuse', 'easy',
         $$Why compile a regular expression once with `re.compile()` and keep the pattern object?$$,
         $$Saving the compiled object for reuse is more efficient when the same expression is used several times, and a module-level constant also names the pattern. The module-level `re.search` and friends work without it, and flags are accepted by both forms.$$,
         'https://docs.python.org/3/library/re.html#re.compile',
         ARRAY['regex', 're']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Without it, `re.search()` raises an error because patterns must be compiled first$$, false),
  (1, $$Compiled patterns are the only form that accepts flags such as `re.IGNORECASE`$$, false),
  (2, $$Compiling makes the pattern match case-insensitively and ignore whitespace$$, false),
  (3, $$The pattern is parsed once and the object is reused for many matches$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'optional-means-none-allowed', 'medium',
         $$What does `Optional[int]` (or equivalently `int | None`) mean in a type hint?$$,
         $$`Optional[X]` is just `X | None`: the value may be an `int` or `None`. It says nothing about whether the argument can be omitted, which is decided by having a default.$$,
         'https://docs.python.org/3/library/typing.html#typing.Optional',
         ARRAY['typing', 'none']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The argument may be left out of the call, even if it has no default$$, false),
  (1, $$The value may be an `int` or `None`, and it says nothing about having a default$$, true),
  (2, $$The value may be an `int` or any other falsy value, such as `0` or an empty string$$, false),
  (3, $$The value must be `None` unless an `int` is passed explicitly$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'truthiness-vs-none', 'hard',
         $$A function normalises an optional rent with `rent = rent or default_rent`. What goes wrong when `rent` is `Decimal(0)` or `0`?$$,
         $$Zero of any numeric type, including `Decimal(0)`, is false, and `or` returns the second operand when the first is false. So a real value of zero is replaced by the default, and `if rent is None:` is the correct test for missing data.$$,
         'https://docs.python.org/3/library/stdtypes.html#truth-value-testing',
         ARRAY['none', 'truthiness']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`or` raises `TypeError` when its left operand is a number$$, false),
  (1, $$Nothing, because `or` replaces only `None`$$, false),
  (2, $$Zero is false, so it is replaced by `default_rent`, though it is real data$$, true),
  (3, $$`or` returns `True` instead of a number, so `rent` becomes a bool$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'idempotent-operation', 'easy',
         $$What does it mean for an operation, such as an HTTP `PUT` or a repeatable import, to be idempotent?$$,
         $$An idempotent operation has the same intended effect on the server whether it is performed once or several times in a row. That makes it safe to retry or re-run after a failure.$$,
         'https://developer.mozilla.org/en-US/docs/Glossary/Idempotent',
         ARRAY['idempotency', 'retries']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Running it several times has the same effect as running it once$$, true),
  (1, $$It never changes any state, so it only reads data$$, false),
  (2, $$It runs at most once, and a second attempt is rejected with an error$$, false),
  (3, $$It always returns a different result so repeats can be told apart$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'union-find-purpose', 'easy',
         $$What problem does a union-find (disjoint-set) data structure solve efficiently?$$,
         $$It keeps a partition of items into disjoint sets, supports merging two sets, and can return a representative of an item's set. Comparing representatives tells you whether two items are already in the same group, which is how connected components are tracked.$$,
         'https://en.wikipedia.org/wiki/Disjoint-set_data_structure',
         ARRAY['graphs', 'union-find']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sorting items by a key in `O(n)` time$$, false),
  (1, $$Finding the shortest path between two vertices$$, false),
  (2, $$Storing items in a way that supports fast deletion$$, false),
  (3, $$Tracking which items belong to the same group while merging groups$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'component-vs-clique', 'hard',
         $$In a graph, items A and B are linked and items B and C are linked, but A and C are not. Which statement is correct?$$,
         $$A, B and C are in one connected component because there is a path from A to C through B. A clique requires every two vertices to be adjacent, so they are not a clique, and merging every connected group blindly can join items that do not match each other.$$,
         'https://en.wikipedia.org/wiki/Clique_(graph_theory)',
         ARRAY['graphs', 'clique']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They form a clique, because every vertex can reach every other vertex$$, false),
  (1, $$They are connected through B but are not a clique, because A and C are not adjacent$$, true),
  (2, $$They form two separate components, because A and C share no edge$$, false),
  (3, $$They form a clique as soon as B is the only link between the others$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hashlib-usedforsecurity', 'medium',
         $$A program computes `hashlib.sha1(data, usedforsecurity=False)` to fingerprint content for change detection. What does that flag tell Python?$$,
         $$`usedforsecurity=False` states that the hash is not used in a security context, for example as a plain content fingerprint. This allows algorithms such as MD5 or SHA-1 even in restricted environments, such as FIPS builds, that would otherwise block them. It does not make the hash stronger or faster.$$,
         'https://docs.python.org/3/library/hashlib.html#hashlib.new',
         ARRAY['hashlib', 'hashing']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The hash is a non-security fingerprint, so weaker algorithms may be allowed in restricted builds$$, true),
  (1, $$The digest is salted and stretched, so it is safe for storing passwords$$, false),
  (2, $$The digest is truncated to 64 bits, so it takes less space$$, false),
  (3, $$The call skips encoding, so it accepts a `str` instead of `bytes`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'soft-delete-filter-risk', 'medium',
         $$A table marks rows as removed with a flag or status value instead of running `DELETE`. What is a well-known cost of this design?$$,
         $$Every query must remember to exclude the flagged rows, and forgetting the filter can expose data that was meant to be gone. The database does not hide them or manage dependent rows for you.$$,
         'https://brandur.org/soft-deletion',
         ARRAY['databases', 'soft-delete']
  FROM topics WHERE slug = 'python-data-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The flagged rows are automatically excluded by the database from every `SELECT`$$, false),
  (1, $$Foreign keys cascade the flag to child rows, which deletes unrelated data$$, false),
  (2, $$Every query must remember to filter flagged rows, or removed data can leak$$, true),
  (3, $$Flagged rows can no longer be updated, so their history is lost$$, false)
) AS v(position, text, is_correct);
