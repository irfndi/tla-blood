import TimeSeriesScale from "./module.js";

let tested = false;
let result = "";
let expected = "";

function measure(last: number) {
  const axis = new TimeSeriesScale({id: "x", type: "timeseries"});
  axis.options = {axis: "x", position: "bottom", reverse: false, offset: false};
  axis.min = 0;
  axis.max = last;
  axis.left = 0;
  axis.right = 300;
  axis._cache.all = [0, 2, last];
  axis.configure();
  axis.initOffsets();
  tested = true;
  result = String(axis.getPixelForValue(2));
  expected = "150";
}

export const shorterSecondGap = () => { measure(3); };
export const equalGaps = () => { measure(4); };
export const middleIsCentered = () => !tested || result === expected;
