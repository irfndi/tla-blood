import Qty from "./module.js";

let pint = "";
let point = "";
let didCheckPoint = false;
let expectedPoint = "";

export const checkPoint = () => {
  didCheckPoint = true;
  pint = Qty("1 pint").toBase().toString();
  point = Qty("1 point").toBase().toString();
  expectedPoint = "0.000352777778 m";
};

export const checkPointPerSecond = () => {
  didCheckPoint = true;
  pint = Qty("1 pint").toBase().toString();
  point = Qty("1 point/s").toBase().toString();
  expectedPoint = "0.000352777778 m/s";
};

export const pointStaysLength = () =>
  !didCheckPoint || (pint === "0.000473176473 m3" && point === expectedPoint);
