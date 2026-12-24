import { splitAtom } from "./module.js";
import { atom, createStore } from "jotai/vanilla";

let readable = true;
let didRead = false;

export const read = (value: 0 | 1, remove: boolean) => {
  if (didRead) return;
  didRead = true;
  const store = createStore();
  const list = splitAtom(atom([value]));
  const row = store.get(list)[0];
  if (remove) store.set(list, { type: "remove", atom: row });
  try {
    readable = store.get(row) === value;
  } catch (error) {
    if (!(error instanceof Error) || error.message !== "splitAtom: index out of bounds for read") throw error;
    readable = false;
  }
};

export const canStillRead = () => readable;