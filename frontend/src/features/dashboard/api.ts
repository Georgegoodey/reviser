import { request } from "@/lib";
import type { Stats } from "@/lib";

export const statsApi = { get: () => request<Stats>("/api/stats") };
