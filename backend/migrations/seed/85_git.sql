INSERT INTO topics (slug, title, path, description) VALUES ('git', $$Git: commits, branches and history$$, ARRAY['Programming', 'Git'], $$The model behind Git: commits as snapshots with parents, objects named by their contents, and branches, tags and `HEAD` as names for commits. It covers the index, merging and rebasing, undoing and recovering work, working with a remote repository, and the traps of rewriting shared history.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'commit-is-snapshot', 'easy',
         $$What does a Git commit record about the files of a project?$$,
         $$A commit points to a snapshot of the whole project and to its parent commits. The changes that Git shows for a commit are worked out by comparing its snapshot with that of its parent.$$,
         'https://git-scm.com/docs/gitdatamodel#commit',
         ARRAY['commits', 'data-model']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the lines that changed since the last commit$$, false),
  (1, $$A snapshot of every tracked file, changed or not$$, true),
  (2, $$Only the files that changed since the last commit$$, false),
  (3, $$The commands that turn the old files into the new$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'branch-moves-tag-stays', 'easy',
         $$You have `main` checked out, and the tag `v1` points to its newest commit. You make another commit. What happens to `main` and `v1`?$$,
         $$A branch is a movable name for a commit, and committing moves the current branch forward. A tag is a name that is meant to stay on one commit, which makes it suitable for marking a release.$$,
         'https://git-scm.com/docs/gitdatamodel#tag',
         ARRAY['branches', 'tags']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`main` moves to the new commit, and `v1` stays$$, true),
  (1, $$`v1` moves to the new commit, and `main` stays$$, false),
  (2, $$Both of them move forward to the new commit$$, false),
  (3, $$Both of them stay put until the commit is pushed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fetch-updates-tracking-branches', 'easy',
         $$Which branches does a plain `git fetch` update?$$,
         $$A remote-tracking branch such as `origin/main` records where the branch was on the server when you last contacted it. `git pull` goes one step further: it fetches and then merges into, or rebases, your current branch.$$,
         'https://git-scm.com/docs/gitdatamodel#remote-tracking-branch',
         ARRAY['fetch', 'remote-tracking-branches']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Your current branch, which gets the new commits$$, false),
  (1, $$All of your own branches that exist on the server$$, false),
  (2, $$The branches on the server, which get your commits$$, false),
  (3, $$Your records of the server, such as `origin/main`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'revert-on-shared-branch', 'easy',
         $$A faulty commit is on a shared branch, and other people have already built on it. What is the usual safe way to undo it?$$,
         $$A revert leaves the existing history alone, so nobody else has to repair their copy. `git reset` and a rebase that drops the commit rewrite the history, and `git restore` only changes files.$$,
         'https://git-scm.com/book/en/v2/Git-Tools-Advanced-Merging#_reverse_commit',
         ARRAY['revert', 'undoing']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`git reset`, which moves the branch back before the commit$$, false),
  (1, $$`git rebase`, which removes the commit from the history$$, false),
  (2, $$`git revert`, which adds a commit that undoes the change$$, true),
  (3, $$`git restore`, which deletes the commit on the server$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conflict-same-part', 'easy',
         $$In which case does Git normally stop a merge with a conflict?$$,
         $$Git can combine changes to different files, or to separate parts of one file, by itself. If both branches changed the same part in different ways, a person has to decide what the result should be.$$,
         'https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging#_basic_merge_conflicts',
         ARRAY['merging', 'conflicts']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both branches changed separate parts of the same file$$, false),
  (1, $$Both branches changed the same lines in different ways$$, true),
  (2, $$Both branches contain commits by more than one author$$, false),
  (3, $$One branch has many more new commits than the other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stash-sets-work-aside', 'easy',
         $$You have half-finished changes to some tracked files and must fix something else first. What does `git stash` do?$$,
         $$You can switch branches with clean files, and bring the changes back later with `git stash pop`. By default, new files that Git does not track yet are left where they are.$$,
         'https://git-scm.com/book/en/v2/Git-Tools-Stashing-and-Cleaning#_git_stashing',
         ARRAY['stash', 'working-tree']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It commits the changes to the branch you are on$$, false),
  (1, $$It throws the changes away to give you clean files$$, false),
  (2, $$It moves the changes to a new branch and opens it$$, false),
  (3, $$It puts the changes aside and leaves clean files$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ignoring-a-tracked-file', 'easy',
         $$`config.json` is already part of the repository. You add its name to `.gitignore` and then edit the file. What does Git do?$$,
         $$Ignore rules apply only to files that Git does not track yet. To stop tracking the file but keep it on your disk, run `git rm --cached config.json` and commit that.$$,
         'https://git-scm.com/docs/gitfaq#files-in-gitignore-are-tracked',
         ARRAY['gitignore', 'tracked-files']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It still shows the edit, because the file is tracked$$, true),
  (1, $$It hides the edit, because the file is now ignored$$, false),
  (2, $$It removes the file from the next commit you make$$, false),
  (3, $$It refuses to commit until the file has been deleted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hooks-are-not-cloned', 'easy',
         $$You put a script in `.git/hooks` that runs the tests before each commit. A colleague then clones the repository. Does the script run for them?$$,
         $$Hooks belong to one copy of a repository, and a user can also skip this one with `--no-verify`. A rule that must always hold is better checked on the server or in continuous integration (CI).$$,
         'https://git-scm.com/book/en/v2/Customizing-Git-Git-Hooks#_client_side_hooks',
         ARRAY['hooks', 'cloning']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, because hooks are committed with the files$$, false),
  (1, $$Yes, but only after they have pulled once more$$, false),
  (2, $$No, because cloning does not copy these hooks$$, true),
  (3, $$No, because hooks can run only on the server$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'edit-after-staging', 'medium',
         $$You run `git add notes.txt`, then edit the file again, and then run a plain `git commit`. What does the commit contain?$$,
         $$`git add` copies the contents at that moment into the index, also called the staging area, and a commit is made from the index. The later edit stays in your working tree until you add it too.$$,
         'https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository#_staging_modified_files',
         ARRAY['index', 'staging']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The file as it is when you run `git commit`$$, false),
  (1, $$The file as it was when you ran `git add`$$, true),
  (2, $$No version of the file, as the edit undoes the `add`$$, false),
  (3, $$The file as it was in the commit before this one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'commits-on-detached-head', 'medium',
         $$`HEAD` is detached: it points directly to a commit instead of to a branch. You make two commits and then switch to `main`. What happens to the two commits if you do nothing else?$$,
         $$Only `HEAD` pointed to them, and it has moved away. Creating a branch before you leave keeps them. Afterwards you can still find them for a while in the reflog, Git's record of where `HEAD` has been.$$,
         'https://git-scm.com/docs/git-checkout#DETACHED_HEAD',
         ARRAY['head', 'detached-head']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No branch leads to them, and in time Git deletes them$$, true),
  (1, $$Git adds them to the end of `main` while it switches$$, false),
  (2, $$Git deletes them at the moment when you switch away$$, false),
  (3, $$Git gives them a new branch, named after the first one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'when-fast-forward-is-possible', 'medium',
         $$When can Git merge `feature` into `main` by a fast-forward, which only moves `main` forward and creates no merge commit?$$,
         $$Then the newest commit of `main` is an ancestor of `feature`, so there is no separate work to combine. If `main` has moved on in the meantime, the histories have split and a merge needs a commit with two parents.$$,
         'https://git-scm.com/docs/gitglossary#def_fast_forward',
         ARRAY['merging', 'fast-forward']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the two branches changed different files$$, false),
  (1, $$When `feature` contains only a single new commit$$, false),
  (2, $$When both branches have equally many new commits$$, false),
  (3, $$When `main` has no commits that `feature` lacks$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rebase-gives-new-ids', 'medium',
         $$You rebase your branch onto `main`, which has gained new commits. There are no conflicts. Why do your commits get new IDs?$$,
         $$The ID is a hash of everything in the commit: its snapshot, parents, author, dates and message. A commit can never be changed, so a rebase makes new ones that repeat the same changes on another base.$$,
         'https://git-scm.com/docs/gitdatamodel#object-id',
         ARRAY['rebase', 'content-addressing']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The ID is a number that counts the commits on the branch$$, false),
  (1, $$The ID is chosen at random whenever a branch is changed$$, false),
  (2, $$The ID is a hash that covers the parent, which has changed$$, true),
  (3, $$The ID is made from the branch name, which has changed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'soft-and-hard-reset', 'medium',
         $$`git reset --soft HEAD~1` and `git reset --hard HEAD~1` both move the current branch back by one commit. How do they differ?$$,
         $$With `--soft`, the index and the files stay as they are, so you can commit the work again in another form. The default, `--mixed`, resets the index but keeps the files. `--hard` resets both.$$,
         'https://git-scm.com/book/en/v2/Git-Tools-Reset-Demystified#_recap',
         ARRAY['reset', 'index']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`--soft` moves only this branch, and `--hard` moves all branches$$, false),
  (1, $$`--soft` keeps the changes, staged, and `--hard` discards them$$, true),
  (2, $$`--soft` hides the commit, and `--hard` deletes it from the disk$$, false),
  (3, $$`--soft` changes your copy, and `--hard` changes the server too$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cherry-pick-copies-change', 'medium',
         $$You cherry-pick one commit from another branch. What does your branch get?$$,
         $$Git works out what the commit changed and applies that to your current files. The new commit has another parent, and so another ID, and the original stays where it was.$$,
         'https://git-scm.com/docs/git-cherry-pick#_description',
         ARRAY['cherry-pick', 'commits']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same commit, shared by the two branches$$, false),
  (1, $$That commit and all of the commits that came before it$$, false),
  (2, $$The files exactly as they were in that commit$$, false),
  (3, $$A new commit that makes the same change again$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'history-that-suits-bisect', 'medium',
         $$`git bisect` finds the commit that introduced a bug by a binary search through the history. Which kind of history makes its answer most useful?$$,
         $$The search ends at one commit, so the smaller that commit is, the less there is to read. Commits that do not build cannot be tested on the way. Small commits are also easier to review and to revert.$$,
         'https://git-scm.com/docs/git-bisect-lk2009#_following_general_best_practices',
         ARRAY['bisect', 'small-commits']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Small commits that each make one change and still build$$, true),
  (1, $$Large commits that each hold all the work on one feature$$, false),
  (2, $$Very few commits, as each of them has to be tested in turn$$, false),
  (3, $$A commit for each saved edit, whether or not it still builds$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'leaked-key-first-step', 'medium',
         $$An API key was committed and pushed to a public repository. What should you do first?$$,
         $$Anyone may have copied the key already, and a later commit leaves it in the history. Once the key no longer works, the copies do no harm. Rewriting the history cannot take back what others have fetched.$$,
         'https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository#about-removing-sensitive-data-from-a-repository',
         ARRAY['secrets', 'history']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Delete the key in a new commit, so that it is gone$$, false),
  (1, $$Rewrite the history, so that the key is secret again$$, false),
  (2, $$Revoke the key, so that copies of it stop working$$, true),
  (3, $$Ignore the file from now on, so that the key is hidden$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'submodule-pins-a-commit', 'medium',
         $$A project includes a library as a Git submodule, which is another repository inside its own. What decides which version of the library you get when you check out the project?$$,
         $$The library stays at that commit until someone moves it and commits the new ID in the main project. An old version of the project therefore still gets the library version it was built with.$$,
         'https://git-scm.com/docs/gitsubmodules#_description',
         ARRAY['submodules']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The newest commit on the main branch of the library$$, false),
  (1, $$The ID of one library commit, stored in the project$$, true),
  (2, $$The highest version number among the library's tags$$, false),
  (3, $$A full copy of the library, stored in the project$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merge-base-decides', 'hard',
         $$You merge a colleague's branch into yours. One line differs between the two branches, yet Git reports no conflict and takes your colleague's version. How did it decide?$$,
         $$A three-way merge compares both branches with their common ancestor, the merge base. If only one side has changed a line since then, that change is taken. If both had changed it in different ways, there would be a conflict.$$,
         'https://git-scm.com/docs/gitfaq#long-running-squash-merge',
         ARRAY['three-way-merge', 'merge-base']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Your version belongs to a commit that is older$$, false),
  (1, $$The branch that is merged in always takes priority$$, false),
  (2, $$The branch that has more commits always takes priority$$, false),
  (3, $$Your version is the same as in the common ancestor$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merging-again-after-revert', 'hard',
         $$You merged `topic` into `main` and then reverted that merge commit. Later you add fixes to `topic` and merge it again. What does `main` get?$$,
         $$The old commits of `topic` are still part of the history of `main`, so Git treats them as merged already. The revert undid their effect but not that fact. To get everything back, revert the revert first.$$,
         'https://git-scm.com/book/en/v2/Git-Tools-Advanced-Merging#_reverse_commit',
         ARRAY['revert', 'merging']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the fixes, without the earlier work on `topic`$$, true),
  (1, $$All the work on `topic`, both the old and the new$$, false),
  (2, $$Nothing at all, because `topic` was already merged before$$, false),
  (3, $$Only the earlier work on `topic`, without the fixes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'background-fetch-defeats-lease', 'hard',
         $$`git push --force-with-lease` overwrites a remote branch only if it still is where your remote-tracking branch, such as `origin/topic`, says it is. Your editor runs `git fetch` in the background. Why does this weaken the protection?$$,
         $$The check assumes that you have seen everything your remote-tracking branch shows. After a background fetch it matches the server, so the push succeeds and can wipe out a colleague's new commits.$$,
         'https://git-scm.com/docs/git-push#Documentation/git-push.txt---force-with-lease',
         ARRAY['force-with-lease', 'fetch']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It merges the commits of other people into your own branch$$, false),
  (1, $$It locks the branch on the server, so that nothing is checked$$, false),
  (2, $$It moves `origin/topic` to commits you have not looked at$$, true),
  (3, $$It turns each later push into one with a plain `--force`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-reflog-cannot-recover', 'hard',
         $$The reflog is Git's local record of the commits that `HEAD` and your branches have pointed to. After a mistaken `git reset --hard HEAD~1`, which work can it not help you recover?$$,
         $$A commit that no branch points to is still stored for a while, and the reflog tells you its ID. Edits that existed only in your working tree were never stored by Git, so `--hard` overwrites them for good.$$,
         'https://git-scm.com/book/en/v2/Git-Tools-Reset-Demystified#_step_3_updating_the_working_directory_hard',
         ARRAY['reflog', 'recovery', 'reset']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The commit that the branch pointed to before$$, false),
  (1, $$Edits that you had neither staged nor committed$$, true),
  (2, $$Commits that you had made but not pushed to the server$$, false),
  (3, $$Commits that no longer belong to any branch$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rebasing-a-shared-branch', 'hard',
         $$You rebase a branch and force-push it, although a colleague has already based work on the old version. The colleague then does a normal pull with a merge. What does their history contain?$$,
         $$The rebased commits are new commits, and Git merges both lines of history. If the colleague pushes, the old commits come back to the server. So do not rebase commits that others may have built on.$$,
         'https://git-scm.com/book/en/v2/Git-Branching-Rebasing#_rebase_peril',
         ARRAY['rebase', 'shared-history']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the rebased commits, as these replace the old$$, false),
  (1, $$Only the old commits, as pulling skips the copies$$, false),
  (2, $$Neither of them, as the force push emptied the branch$$, false),
  (3, $$Your old commits, and the rebased copies of them too$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clean-merge-can-be-broken', 'hard',
         $$One branch renames a function. Another branch adds a call to it under the old name, in a different file. Git merges the two without a conflict. What does this tell you?$$,
         $$Git merges text and does not understand the program, so here the result has a call to a function that no longer exists. This is called a semantic conflict. Building and testing the merged result is what finds it.$$,
         'https://martinfowler.com/bliki/SemanticConflict.html',
         ARRAY['merging', 'semantic-conflicts']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only that the two changes to the text do not overlap$$, true),
  (1, $$That the merged program builds, but may behave wrongly$$, false),
  (2, $$That Git has changed the new call to use the new name$$, false),
  (3, $$That one of the two changes is missing from the result$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rename-stores-no-copy', 'hard',
         $$A commit renames a large file without changing its contents. How much of the contents does Git store again?$$,
         $$Git stores contents under an ID that is a hash of them, so the same contents have the same ID and are kept once. The name is stored separately, in the tree that lists the files of a folder.$$,
         'https://git-scm.com/docs/gitdatamodel#blob',
         ARRAY['content-addressing', 'objects']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All of it, as each file name needs its own copy$$, false),
  (1, $$All of it, as each commit holds a copy of every file$$, false),
  (2, $$None of it, as contents are stored by their hash$$, true),
  (3, $$Half of it, as only the difference has to be stored$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shallow-clone-lacks-ancestor', 'hard',
         $$To save time, a build job makes a shallow clone that holds only the newest commit of each branch. It then tries to merge two branches that split some time ago. Why does Git refuse?$$,
         $$By default, Git refuses to merge histories that have no common ancestor. The shared older commits were never fetched, so the two branches look unrelated. Fetching more history solves it.$$,
         'https://git-scm.com/docs/git-merge#Documentation/git-merge.txt---allow-unrelated-histories',
         ARRAY['shallow-clones', 'merge-base']
  FROM topics WHERE slug = 'git'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The files of the older commits differ from the newest ones$$, false),
  (1, $$The commit from which both branches grew is not in the clone$$, true),
  (2, $$The clone can be read but does not accept any new commits$$, false),
  (3, $$The clone holds the files, but no commits for the branches$$, false)
) AS v(position, text, is_correct);
