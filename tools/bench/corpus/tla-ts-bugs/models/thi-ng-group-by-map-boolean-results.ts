import { groupByMap, some } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const winningGroup = () => {
  tested = true;
  result = String(groupByMap({ key: x => x % 2, group: some(x => x > 4) }, [2, 5, 3]).get(1));
  expected = "true";
};

export const otherGroup = () => {
  tested = true;
  result = String(groupByMap({ key: x => x % 2, group: some(x => x > 4) }, [2, 5, 3]).get(0));
  expected = "false";
};

export const groupHasBoolean = () => !tested || result === expected;
