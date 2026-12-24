import { forEach, parse } from "./module.js";

let tested = false;
let rows = 0;

export const checkForEachCalls = () => {
  tested = true;
  let calls = 0;
  forEach("a,b,c\nd,e,f", ",", () => {
    calls += 1;
  });
  rows = calls;
};

export const checkParseRows = () => {
  tested = true;
  rows = parse("a,b,c\nd,e,f", ",").length;
};

export const oneCallPerRow = () => !tested || rows === 2;