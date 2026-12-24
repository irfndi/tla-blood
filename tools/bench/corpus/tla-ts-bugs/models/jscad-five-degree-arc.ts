import arc from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveDegrees = () => {
  tested = true;
  const path = arc({ endAngle: Math.PI / 36 });
  result = String(path.points[0][0]) + "," + String(path.points[0][1]);
  expected = "1,0";
};

export const fineSteps = () => {
  tested = true;
  const path = arc({ endAngle: Math.PI / 36, segments: 72 });
  result = String(path.points[0][0]) + "," + String(path.points[0][1]);
  expected = "1,0";
};

export const startsOnCircle = () => !tested || result === expected;
