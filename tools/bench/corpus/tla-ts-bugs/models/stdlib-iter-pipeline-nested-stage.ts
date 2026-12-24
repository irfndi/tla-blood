import iterPipeline from "./module.js";

let tested = false;
let result = "";
let expected = "";

function cost(items) {
  function subtotal(it) {
    let amount = 0;
    for (const item of it) {
      amount += Array.isArray(item) ? total(item.values()) : item;
    }
    return [amount].values();
  }
  const handling = it => [it.next().value + 1].values();
  const read = it => it.next().value;
  const total = iterPipeline(subtotal, handling, read);
  return total(items.values());
}

export const nestedBoxes = () => {
  tested = true;
  result = String(cost([1, [2, 3]]));
  expected = "8";
};

export const singleBox = () => {
  tested = true;
  result = String(cost([1, 2, 3]));
  expected = "7";
};

export const chargesEveryBox = () => !tested || result === expected;
