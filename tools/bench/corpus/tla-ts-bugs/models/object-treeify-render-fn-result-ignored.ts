import treeify from "./package/src/index.js";

let tested = false;
let text = "";

export const checkRenderFn = () => {
  tested = true;
  text = treeify(
    { a: 1 },
    {
      keyNoNeighbour: "- ",
      renderFn: (node) => (typeof node === "number" ? "<" + node + ">" : undefined),
    },
  );
};

export const checkDefaultRender = () => {
  tested = true;
  text = treeify({ a: "<1>" }, { keyNoNeighbour: "- " });
};

export const renderFnResultIsPrinted = () => !tested || text === "- a: <1>";