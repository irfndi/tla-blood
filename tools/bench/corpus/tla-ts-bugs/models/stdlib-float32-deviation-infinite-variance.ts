import sstdevpn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const highCount = () => {
  tested = true;
  result = String(sstdevpn(2, 0, new Float32Array([0, 2 ** 65]), 1));
  expected = "18446744073709552000";
};

export const lowerCount = () => {
  tested = true;
  result = String(sstdevpn(2, 0, new Float32Array([0, 2 ** 63]), 1));
  expected = "4611686018427388000";
};

export const deviationIsHalfCount = () => !tested || result === expected;
