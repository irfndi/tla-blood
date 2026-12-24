import { diff } from "./package/packages/collection-diff/index.mjs";

let tested = false;
let secondTime = 0;
let operations = 0;

const countReplaces = (time: number) => {
  tested = true;
  secondTime = time;
  const changes = diff({ at: new Date(1) }, { at: new Date(time) });
  operations = changes.filter((change: { op: string }) => change.op === "replace").length;
};

export const check = () => countReplaces(2);

export const checkSameTime = () => countReplaces(1);

export const holds = () => !tested || operations === (secondTime === 1 ? 0 : 1);