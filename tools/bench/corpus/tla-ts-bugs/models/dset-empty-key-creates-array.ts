import { dset } from "./package/src/index.js";

let result = "";
let expected = "";

export const check = () => {
  const target = {};
  dset(target, ["a", ""], 1);
  result = JSON.stringify(target);
  expected = '{"a":{"":1}}';
};

export const checkNamedKey = () => {
  const target = {};
  dset(target, ["a", "b"], 1);
  result = JSON.stringify(target);
  expected = '{"a":{"b":1}}';
};

export const holds = () => result === expected;
