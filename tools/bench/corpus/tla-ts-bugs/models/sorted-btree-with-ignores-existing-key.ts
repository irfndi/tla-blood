import btree from "./package/out/b+tree.js";

let tested = false;
let value = "";
let added = "";
let didAddKey = false;

export const withExistingKey = () => {
  tested = true;
  const tree = new btree.default([[1, "old"]]);
  value = tree.with(1, "new").get(1);
};

export const withNewKey = () => {
  didAddKey = true;
  const tree = new btree.default([[1, "old"]]);
  added = tree.with(2, "new").get(2);
};

export const withSetsPair = () => (!tested || value === "new") && (!didAddKey || added === "new");
