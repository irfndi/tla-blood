import { scaleQuantize } from "./module.js";

let color = "";
let expected = "";

export const read = (copy: boolean, dark: boolean) => {
  const scale = scaleQuantize().unknown(dark ? "black" : "gray");
  const legend = copy ? scale.copy() : scale;
  const value = legend.unknown();
  color = typeof value === "string" ? value : typeof value;
  expected = scale(null);
};

export const mapMissingOnCopy = () => {
  const scale = scaleQuantize().unknown("gray");
  const legend = scale.copy();
  scale.unknown("black");
  color = legend(null);
  expected = "gray";
};

export const matchesMap = () => color === expected;
