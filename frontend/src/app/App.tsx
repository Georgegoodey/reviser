import { lazy, Suspense } from "react";
import { Link, Navigate, Route, Routes, useParams } from "react-router-dom";
import { Empty, Page, Spinner } from "@/components";
import { HistoryPage, QuizRunPage, TestPage } from "@/features/quiz";
import { DeckPage, SessionPage, StudyPage } from "@/features/study";
import { Header } from "./Header";
import "./app.css";

// The charts and the formulas need large libraries, so Insights and Learn are only fetched when they are opened.
const InsightsPage = lazy(() => import("@/features/insights").then((m) => ({ default: m.InsightsPage })));
const LearnPage = lazy(() => import("@/features/learn").then((m) => ({ default: m.LearnPage })));
const LearnTestPage = lazy(() => import("@/features/learn").then((m) => ({ default: m.LearnTestPage })));
const NotesPage = lazy(() => import("@/features/learn/NotesPage").then((m) => ({ default: m.NotesPage })));

/** Sends an old address to its new one, keeping the last part (`/quiz/5` to `/test/5`). */
function Moved({ to }: { to: string }) {
  const { rest = "" } = useParams();
  return <Navigate to={`${to}/${encodeURIComponent(rest)}`} replace />;
}

export default function App() {
  return (
    <div className="app">
      <Header />
      <main className="app-main">
        <Suspense fallback={<Spinner />}><Routes>
          <Route path="/" element={<TestPage />} />
          <Route path="/test/history" element={<HistoryPage />} />
          <Route path="/test/:id" element={<QuizRunPage />} />
          <Route path="/learn" element={<LearnPage />} />
          <Route path="/learn/:slug" element={<NotesPage />} />
          <Route path="/learn/:slug/test/:id" element={<LearnTestPage />} />
          <Route path="/study" element={<StudyPage />} />
          <Route path="/study/decks/:slug" element={<DeckPage />} />
          <Route path="/study/session/:slug?" element={<SessionPage />} />
          <Route path="/insights" element={<InsightsPage />} />

          {/* addresses from before Quiz became Test and Decks joined Study */}
          <Route path="/test" element={<Navigate to="/" replace />} />
          <Route path="/quiz" element={<Navigate to="/" replace />} />
          <Route path="/quiz/:rest" element={<Moved to="/test" />} />
          <Route path="/decks" element={<Navigate to="/study" replace />} />
          <Route path="/decks/:rest" element={<Moved to="/study/decks" />} />
          <Route path="/study/:rest" element={<Moved to="/study/session" />} />

          <Route path="*" element={<Page title="Not found"><Empty title="That page does not exist" action={<Link to="/">Go to Test</Link>} /></Page>} />
        </Routes></Suspense>
      </main>
    </div>
  );
}
