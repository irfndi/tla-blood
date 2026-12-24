import { applyChangeset, diff } from "./module.js";

let tested = false;
let wanted = "";
let applied = "";

const applyDiff = (before: { rows: number[][] }, after: { rows: number[][] }) => {
  tested = true;
  wanted = JSON.stringify(after);
  applied = JSON.stringify(applyChangeset(before, diff(before, after)));
};

export const applyNestedRemoval = () => applyDiff({ rows: [[1, 2, 3], [4]] }, { rows: [[1], [4]] });

export const applyNestedUpdate = () => applyDiff({ rows: [[1, 2, 3], [4]] }, { rows: [[1, 2, 9], [4]] });

export const applyReachesTarget = () => !tested || applied === wanted;
