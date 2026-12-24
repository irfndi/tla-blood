import { Point } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const check = (angle: number) => {
  const point = new Point(5, 1).rotate(angle);
  tested = true;
  result = String(point.eq(new Point(-5, -1)));
  expected = "true";
};

export const negativeTurn = () => check(-Math.PI);
export const positiveTurn = () => check(Math.PI);
export const matchesSnapPoint = () => !tested || result === expected;
