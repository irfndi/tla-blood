import { Kernel } from "./package/src/core/math/kernel.js";

let tested = false;
let result = "";
let expected = "";

export const samples25 = () => {
  tested = true;
  result = String(Kernel.concentric(1, 25).length / 2 - 1);
  expected = "25";
};

export const samples24 = () => {
  tested = true;
  result = String(Kernel.concentric(1, 24).length / 2 - 1);
  expected = "24";
};

export const ringHasRequestedCount = () => !tested || result === expected;
