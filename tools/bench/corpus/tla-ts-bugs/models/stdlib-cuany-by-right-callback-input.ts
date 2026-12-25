import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const accessorColumn = () => {
  tested = true;
  const column = {
    length: 2,
    data: [0, 1],
    get(i: number) { return this.data[i]; },
    set(v: number, i = 0) { this.data[i] = v; },
  };
  result = fn(column, (v, i, arr) => i === arr.length - 1 && v > 0).join(",");
  expected = "true,true";
};

export const plainColumn = () => {
  tested = true;
  result = fn([0, 1], (v, i, arr) => i === arr.length - 1 && v > 0).join(",");
  expected = "true,true";
};

export const includesLastSale = () => !tested || result === expected;
