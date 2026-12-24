import { Yallist } from "./module.js";

let tested = false;
let deleteCount = 0;
let items = "";

const spliceAtOne = (count: number) => {
  const list = Yallist.create(["a", "b", "c"]);
  list.splice(1, count, "x");
  tested = true;
  deleteCount = count;
  items = list.toArray().join(",");
};

export const check = () => spliceAtOne(1);

export const checkWithoutDelete = () => spliceAtOne(0);

export const holds = () => !tested || items === (deleteCount === 1 ? "a,x,c" : "a,x,b,c");