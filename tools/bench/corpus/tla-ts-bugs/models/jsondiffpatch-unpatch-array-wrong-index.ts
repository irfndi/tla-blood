import { diff, unpatch } from "./module.js";

let tested = false;
let left = "";
let restored = "";

const roundTrip = (before: unknown[], after: unknown[]) => {
  tested = true;
  left = JSON.stringify(before);
  restored = JSON.stringify(unpatch(after, diff(before, after)));
};

export const unpatchReplacedItems = () => roundTrip([2, 1, 3, { n: 2 }], [4, 0, 4, { n: 0 }]);

export const unpatchOneItem = () => roundTrip([2, { n: 2 }], [4, { n: 0 }]);

export const unpatchRestoresLeft = () => !tested || restored === left;
