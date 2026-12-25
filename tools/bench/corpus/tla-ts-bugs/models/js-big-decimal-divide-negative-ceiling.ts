import bigDecimal from "./module.js";

let tested = false;
let ceiling = "";
let floor = "";
let didCheckNegativeFloor = false;
let expectedCeiling = "";
let didCheckPositiveFloor = false;

export const checkNegativeCeiling = () => {
  tested = true;
  expectedCeiling = "-3";
  ceiling = bigDecimal.divide("-7", "2", 0, bigDecimal.RoundingModes.CEILING);
};

export const checkNegativeFloor = () => {
  didCheckNegativeFloor = true;
  didCheckPositiveFloor = false;
  floor = bigDecimal.divide("-7", "2", 0, bigDecimal.RoundingModes.FLOOR);
};

export const checkPositiveRounding = () => {
  tested = true;
  expectedCeiling = "4";
  didCheckNegativeFloor = false;
  didCheckPositiveFloor = true;
  ceiling = bigDecimal.divide("7", "2", 0, bigDecimal.RoundingModes.CEILING);
  floor = bigDecimal.divide("7", "2", 0, bigDecimal.RoundingModes.FLOOR);
};

export const directedModesRespectSign = () =>
  (!tested || ceiling === expectedCeiling) &&
  (!didCheckNegativeFloor || floor === "-4") &&
  (!didCheckPositiveFloor || floor === "3");
