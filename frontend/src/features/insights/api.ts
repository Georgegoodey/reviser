import { request } from "@/lib";
import type { Failures } from "@/lib";

export const insightsApi = { failures: () => request<Failures>("/api/stats/failures") };
