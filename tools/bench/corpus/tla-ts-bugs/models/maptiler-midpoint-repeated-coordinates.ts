import { math } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const stopped = () => {
  tested = true;
  result = math.haversineIntermediateWgs84([0, 45], [0, 45], 0.5).join(",");
  expected = "0,45";
};

export const moving = () => {
  tested = true;
  result = math.haversineIntermediateWgs84([-45, 0], [45, 0], 0.5).join(",");
  expected = "0,0";
};

export const midpointMatchesRoute = () => !tested || result === expected;
