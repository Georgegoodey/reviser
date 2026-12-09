import { lazy, Suspense } from "react";
import { Link, Route, Routes } from "react-router-dom";
import { Empty, Page, Spinner } from "@/components";
import { DashboardPage } from "@/features/dashboard";
import { DeckPage, DecksPage } from "@/features/decks";
import { QuizPage, QuizRunPage } from "@/features/quiz";
import { StudyPage } from "@/features/study";
import { Header } from "./Header";
import "./app.css";

// The charts library is large, so it is only fetched when the Insights page is opened.
const InsightsPage = lazy(() => import("@/features/insights").then((m) => ({ default: m.InsightsPage })));

export default function App() {
  return (
    <div className="app">
      <Header />
      <main className="app-main">
        <Routes>
          <Route path="/" element={<DashboardPage />} />
          <Route path="/decks" element={<DecksPage />} />
          <Route path="/decks/:slug" element={<DeckPage />} />
          <Route path="/study" element={<StudyPage />} />
          <Route path="/study/:slug" element={<StudyPage />} />
          <Route path="/quiz" element={<QuizPage />} />
          <Route path="/quiz/:id" element={<QuizRunPage />} />
          <Route path="/insights" element={<Suspense fallback={<Spinner />}><InsightsPage /></Suspense>} />
          <Route path="*" element={<Page title="Not found"><Empty title="That page does not exist" action={<Link to="/">Go to Today</Link>} /></Page>} />
        </Routes>
      </main>
    </div>
  );
}
