import Bottleneck from "./package/lib/index.js";

Object.defineProperty(globalThis, "clearTimeout", { value: () => {}, configurable: true, writable: true });

let delivered = "";
let submitted = false;

export const submit = (inside: 0 | 1 | 2) => {
  const batcher = new Bottleneck.Batcher({ maxSize: 2 });
  const batches: string[] = [];
  batcher.on("batch", (items: number[]) => {
    batches.push(items.join(","));
    if (batches.length === 1) {
      if (inside > 0) batcher.add(3);
      if (inside > 1) batcher.add(4);
    }
  });
  batcher.add(1);
  batcher.add(2);
  if (inside === 0) batcher.add(3);
  if (inside < 2) batcher.add(4);
  delivered = batches.join(" / ");
  submitted = true;
};

export const sendsBothPairs = () => !submitted || delivered === "1,2 / 3,4";
