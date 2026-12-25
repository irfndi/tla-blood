import { VirtualTimeScheduler } from "./package/src/index.ts";

export const run = (n: number) => {
  const scheduler = new VirtualTimeScheduler();
  const seen: number[] = [];
  for (let frame = 1; frame <= n; frame++) {
    scheduler.schedule(() => seen.push(frame), frame);
  }
  scheduler.flush();
  return seen;
};