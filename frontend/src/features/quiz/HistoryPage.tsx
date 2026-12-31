import { Link } from "react-router-dom";
import { Async, Page } from "@/components";
import { useQuizHistory } from "./hooks";
import { TestTable } from "./TestTable";

export function HistoryPage() {
  const history = useQuizHistory();
  return (
    <Page title="Past tests">
      <Async loading={history.isLoading} error={history.error}>
        <TestTable tests={history.data ?? []} />
      </Async>
      <Link to="/">Back to Test</Link>
    </Page>
  );
}
