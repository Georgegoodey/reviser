import { Async, Page } from "@/components";
import { useQuizHistory } from "./hooks";
import { TestTable } from "./TestTable";

export function HistoryPage() {
  const history = useQuizHistory();
  return (
    <Page title="Past tests" crumbs={[{ label: "Test", to: "/" }]}>
      <Async loading={history.isLoading} error={history.error}>
        <TestTable tests={history.data ?? []} />
      </Async>
    </Page>
  );
}
