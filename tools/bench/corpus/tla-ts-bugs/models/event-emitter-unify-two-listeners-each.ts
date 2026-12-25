import ee from "./package/index.js";
import unify from "./package/unify.js";

let expected = "";
let fromFirst = "";
let fromSecond = "";

const emitFromBoth = (multiple: boolean) => {
  const first = ee();
  const second = ee();
  let calls: string[] = [];
  first.on("test", () => calls.push("a"));
  if (multiple) first.on("test", () => calls.push("b"));
  second.on("test", () => calls.push("c"));
  if (multiple) second.on("test", () => calls.push("d"));
  fromSecond = "";
  try {
    unify(first, second);
    first.emit("test");
    fromFirst = calls.join(",");
    calls = [];
    second.emit("test");
    fromSecond = calls.join(",");
  } catch (error) {
    fromFirst = "threw " + error.name;
  }
};

export const check = () => {
  expected = "a,b,c,d";
  emitFromBoth(true);
};

export const checkOneEach = () => {
  expected = "a,c";
  emitFromBoth(false);
};

export const holds = () => fromFirst === expected && fromSecond === expected;
