import byteSize from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const afterCustom = () => {
  if (tested) return;
  tested = true;
  byteSize(1500, {
    locale: "en-US",
    units: "metric",
    customUnits: { metric: [{ from: 0, to: 1000000, unit: "B", long: "bytes" }] }
  });
  result = byteSize(1000, { locale: "en-US" }).toString();
  expected = "1 kB";
};

export const defaultOnly = () => {
  if (tested) return;
  tested = true;
  result = byteSize(1000, { locale: "en-US" }).toString();
  expected = "1 kB";
};

export const metricDefault = () => !tested || result === expected;
