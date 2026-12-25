import arc from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const negativeRadius = () => {
  tested = true;
  result = String(arc()({innerRadius: -10, outerRadius: 20, startAngle: 0, endAngle: Math.PI / 2}));
  expected = "M0,-20A20,20,0,0,1,20,0L0,0Z";
};

export const zeroRadius = () => {
  tested = true;
  result = String(arc()({innerRadius: 0, outerRadius: 20, startAngle: 0, endAngle: Math.PI / 2}));
  expected = "M0,-20A20,20,0,0,1,20,0L0,0Z";
};

export const sectorClosesAtCenter = () => !tested || result === expected;
