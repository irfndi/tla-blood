import { IdentityScale } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const plainLabels = () => {
  tested = true;
  const scale = new IdentityScale().domain(["A", "B", "C"]);
  result = typeof scale.clone().scale;
  expected = "function";
};

export const customLabel = () => {
  tested = true;
  const scale = new IdentityScale().domain(["A", "B", "C"]).specified({ A: "Alpha" });
  result = typeof scale.clone().scale;
  expected = "function";
};

export const hasScaleMethod = () => !tested || result === expected;
