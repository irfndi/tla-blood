import { bpatchFromQuad } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rightCorner = () => {
  const p = bpatchFromQuad([[0,0],[12,0],[12,6],[0,6]]);
  tested = true;
  result = p.unmapPoint([1,0]).join(",");
  expected = "12,0";
};

export const origin = () => {
  const p = bpatchFromQuad([[0,0],[12,0],[12,6],[0,6]]);
  tested = true;
  result = p.unmapPoint([0,0]).join(",");
  expected = "0,0";
};

export const pointMatches = () => !tested || result === expected;
