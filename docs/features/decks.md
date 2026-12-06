# Decks and flashcards

Routes `/decks` (all decks) and `/decks/:slug` (one deck). Code: `frontend/src/features/decks/`, API `backend/app/api/decks.py`, service `backend/app/services/decks.py`.

## API

| Endpoint | Does |
|---|---|
| `GET /api/decks` | Every deck with total, due and new counts (one grouped query) |
| `POST /api/decks` | Create a deck from a title (the slug is made from it; 409 if taken) |
| `DELETE /api/decks/{slug}` | Delete a deck you made, with its flashcards |
| `GET /api/decks/{slug}/flashcards` | Every flashcard in the deck |
| `POST /api/decks/{slug}/flashcards` | Add a flashcard (`front`, `back`, optional `explanation`, `difficulty`, https `source`) |
| `DELETE /api/flashcards/{id}` | Delete one flashcard you made |

Decks and flashcards that come from a content file are `managed`: the app refuses to delete them (409) because they would come back at the next start. Edit the file instead.

## Flashcards only

A deck holds flashcards, nothing else. Multiple choice questions live in their own tables, grouped by topic, and are asked in [quizzes](quiz.md). The two have different shapes (a flashcard has a back and a schedule; a question has four choices and no schedule), so they are not one table with empty columns.
