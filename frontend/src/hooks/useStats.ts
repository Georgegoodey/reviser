import { useQuery } from "@tanstack/react-query";
import { keys, request, type Failures, type Stats } from "@/lib";

/** Headline numbers for tests and flashcards. */
export const useStats = () => useQuery({ queryKey: keys.stats, queryFn: () => request<Stats>("/api/stats") });

/** Which topics and questions are answered wrongly. */
export const useFailures = () => useQuery({ queryKey: keys.failures, queryFn: () => request<Failures>("/api/stats/failures") });
