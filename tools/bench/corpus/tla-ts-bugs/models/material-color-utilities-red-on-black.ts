import { ViewingConditions, Hct } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blackCanvas = () => {
  tested = true;
  result = String(Hct.fromInt(0xffff0000).inViewingConditions(ViewingConditions.make(undefined, undefined, 0)).toInt());
  expected = "4288633937";
};

export const whiteCanvas = () => {
  tested = true;
  result = String(Hct.fromInt(0xffff0000).inViewingConditions(ViewingConditions.make(undefined, undefined, 100)).toInt());
  expected = "4294925640";
};

export const redMatchesReference = () => !tested || result === expected;
