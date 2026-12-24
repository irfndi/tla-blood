import createTree from "./package/rbtree.js";

let tested = false;
let outcome = "";

const describeAt = (tree, index: number) => {
  try {
    return tree.at(index).valid ? "valid" : "invalid";
  } catch {
    return "threw";
  }
};

export const atZeroOnEmptyTree = () => {
  tested = true;
  outcome = describeAt(createTree(), 0);
};

export const atOneOnSingleItemTree = () => {
  tested = true;
  outcome = describeAt(createTree().insert(1, "a"), 1);
};

export const missingIndexIsInvalid = () => !tested || outcome === "invalid";
