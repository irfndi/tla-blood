import { compose, fromDefinition, fromTransformAttribute } from "./module.js";

let tested = false;
let wanted = 0;
let scaleY = 0;

export const parseScaleWithZero = () => {
  tested = true;
  wanted = 0;
  scaleY = compose(fromDefinition(fromTransformAttribute("scale(2,0)"))).d;
};

export const parseScaleWithThree = () => {
  tested = true;
  wanted = 3;
  scaleY = compose(fromDefinition(fromTransformAttribute("scale(2,3)"))).d;
};

export const keepsSecondScale = () => !tested || scaleY === wanted;