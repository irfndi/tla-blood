import { tableCanvas } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const longHeading = () => {
  tested = true;
  result = String.fromCharCode(...tableCanvas({ cols: [{ width: 3 }], padding: [1, 0] }, [["Sales"]]).data.slice(7, 14));
  expected = "| Sal |";
};

export const shortHeading = () => {
  tested = true;
  result = String.fromCharCode(...tableCanvas({ cols: [{ width: 3 }], padding: [1, 0] }, [["SKU"]]).data.slice(7, 14));
  expected = "| SKU |";
};

export const paddingPreserved = () => !tested || result === expected;
