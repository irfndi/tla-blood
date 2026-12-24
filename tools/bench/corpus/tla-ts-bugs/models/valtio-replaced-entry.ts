import { proxy, subscribe } from "./package/src/vanilla.ts";
import { proxyMap } from "./package/src/vanilla/utils/proxyMap.ts";

export const run = (n: number) => {
  const earlier = proxy({ count: 0 });
  const rows = proxyMap([["key", earlier], ["key", { count: 1 }]]);
  let notifications = 0;
  const stop = subscribe(rows, () => { notifications++; }, true);
  for (let i = 0; i < n; i++) earlier.count++;
  stop();
  return notifications;
};