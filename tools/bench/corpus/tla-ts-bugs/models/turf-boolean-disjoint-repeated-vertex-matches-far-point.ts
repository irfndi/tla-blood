import { booleanDisjoint } from "./module.js";

let tested = false;
let wanted = "";
let answer = "";

const track = { type: "LineString", coordinates: [[0, 0], [1, 1], [1, 1], [2, 2]] };

export const pointBesideRepeatedVertex = () => {
  tested = true;
  wanted = "true";
  answer = String(booleanDisjoint({ type: "Point", coordinates: [1, 5] }, track));
};

export const pointOnRepeatedVertex = () => {
  tested = true;
  wanted = "false";
  answer = String(booleanDisjoint({ type: "Point", coordinates: [1, 1] }, track));
};

export const disjointMatchesGeometry = () => !tested || answer === wanted;
