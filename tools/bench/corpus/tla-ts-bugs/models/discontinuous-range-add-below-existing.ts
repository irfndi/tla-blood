import DiscontinuousRange from "./package/index.js";

let tested = false;
let text = "";
let bridgedLength = -1;
let didCheckBridgingAdd = false;

export const checkAddOrder = () => {
  tested = true;
  text = DiscontinuousRange(13).add(8).add(60, 80).toString();
};

export const checkBridgingAdd = () => {
  didCheckBridgingAdd = true;
  bridgedLength = DiscontinuousRange(10, 20).add(1, 5).add(30, 40).add(18, 32).length;
};

export const checkOrderedAdds = () => {
  tested = true;
  text = DiscontinuousRange(8).add(13).add(60, 80).toString();
  didCheckBridgingAdd = true;
  bridgedLength = DiscontinuousRange(1, 5).add(10, 20).add(30, 40).add(18, 32).length;
};

export const addKeepsRangesSorted = () =>
  (!tested || text === "[ 8, 13, 60-80 ]") &&
  (!didCheckBridgingAdd || bridgedLength === 36);
