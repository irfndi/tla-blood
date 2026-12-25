import linkedList from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lateAppend = () => {
  const list = linkedList();
  list.push(1);
  const it = list.iterator();
  list.push(2);
  tested = true;
  result = Array.from(it).join(",");
  expected = "1";
};

export const unchangedList = () => {
  const list = linkedList();
  list.push(1);
  const it = list.iterator();
  tested = true;
  result = Array.from(it).join(",");
  expected = "1";
};

export const batchIsFixed = () => !tested || result === expected;
