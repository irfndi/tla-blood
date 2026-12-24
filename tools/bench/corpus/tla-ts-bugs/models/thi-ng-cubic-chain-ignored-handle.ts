import { pathBuilder } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const chained = () => {
  const p = pathBuilder().moveTo([0,0]).cubicTo([1,1],[2,3],[4,3]).cubicChainTo([7,1],[8,0]).current();
  tested = true;
  result = p.segments[2].geo.points[1].join(",");
  expected = "6,3";
};

export const explicit = () => {
  const p = pathBuilder().moveTo([0,0]).cubicTo([1,1],[2,3],[4,3]).cubicTo([6,3],[7,1],[8,0]).current();
  tested = true;
  result = p.segments[2].geo.points[1].join(",");
  expected = "6,3";
};

export const handleMatches = () => !tested || result === expected;
