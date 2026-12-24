import bytes from "./package/index.js";

let text = "";
let expected = "";

export const format = (size: 1024 | 1034 | 1126) => {
  text = bytes.format(size, { decimalPlaces: 3, fixedDecimals: false });
  expected = size === 1024 ? "1KB" : size === 1034 ? "1.01KB" : "1.1KB";
};

export const trimsZeros = () => text === expected;
