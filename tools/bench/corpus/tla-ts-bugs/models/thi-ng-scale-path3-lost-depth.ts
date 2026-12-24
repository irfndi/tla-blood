import { scale, path3, Line3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const uniform = () => {
  tested = true;
  result = scale(path3([{type: "m", point: [1,2,3]}, {type: "l", geo: new Line3([[1,2,3],[4,5,6]])}]), 2).segments[0].point.join(",");
  expected = "2,4,6";
};

export const perAxis = () => {
  tested = true;
  result = scale(path3([{type: "m", point: [1,2,3]}, {type: "l", geo: new Line3([[1,2,3],[4,5,6]])}]), [2,2,2]).segments[0].point.join(",");
  expected = "2,4,6";
};

export const movePointDoubled = () => !tested || result === expected;
