import bin from "./package/src/bin.js";

let tested = false;
let binStart = "";

const findBinStart = (value: number) => {
  const bins = bin().domain([0, 1]).thresholds(10)([value]);
  for (const entry of bins) if (entry.length === 1) return String(entry.x0);
  return "none";
};

export const checkBelowThreshold = () => {
  tested = true;
  binStart = findBinStart(0.3 * 3);
};

export const checkMidBin = () => {
  tested = true;
  binStart = findBinStart(0.85);
};

export const binContainsValue = () => !tested || binStart === "0.8";