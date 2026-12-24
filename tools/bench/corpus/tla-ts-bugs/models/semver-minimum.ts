import minVersion from "./package/ranges/min-version.js";

let minimum = "";
let expected = "";

export const choose = (reverse: boolean, newer: boolean) => {
  expected = newer ? "3.0.0" : "2.0.0";
  const empty = ">1.0.0 <1.0.1";
  const range = reverse ? expected + " || " + empty : empty + " || " + expected;
  minimum = minVersion(range)?.version ?? "none";
};

export const includeEndpoint = () => {
  expected = "1.0.1";
  minimum = minVersion("2.0.0 || >1.0.0 <=1.0.1")?.version ?? "none";
};

export const findsRelease = () => minimum === expected;
