import take from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortTeamFirst = () => {
  tested = true;
  const firstTwo = take(2);
  Array.from(firstTwo(["Jan"]));
  result = Array.from(firstTwo(["Ada", "Bo", "Cy"])).join(",");
  expected = "Ada,Bo";
};

export const firstTeamOnly = () => {
  tested = true;
  result = Array.from(take(2)(["Ada", "Bo", "Cy"])).join(",");
  expected = "Ada,Bo";
};

export const teamPreview = () => !tested || result === expected;
