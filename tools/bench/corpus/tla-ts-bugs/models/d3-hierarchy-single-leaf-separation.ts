import { cluster, hierarchy } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const selfDistance = () => {
  tested = true;
  const layout = cluster().size([240, 80]).separation((a, b) => a === b ? 0 : 1);
  result = String(layout(hierarchy({children: [{}]})).x);
  expected = "120";
};

export const defaultSpacing = () => {
  tested = true;
  const layout = cluster().size([240, 80]);
  result = String(layout(hierarchy({children: [{}]})).x);
  expected = "120";
};

export const managerStaysCentered = () => !tested || result === expected;
