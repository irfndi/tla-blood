import circarray2iterator from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortenList = () => {
  const values = [1, 2, 3];
  const it = circarray2iterator(values, { dir: -1 }, x => x * 10);
  const first = it.next();
  values.length = 1;
  const second = it.next();
  tested = true;
  result = String(first.value) + "," + String(second.value);
  expected = "30,10";
};

export const keepList = () => {
  const values = [1, 2, 3];
  const it = circarray2iterator(values, { dir: -1 }, x => x * 10);
  const first = it.next();
  const second = it.next();
  tested = true;
  result = String(first.value) + "," + String(second.value);
  expected = "30,20";
};

export const mapsExistingValues = () => !tested || result === expected;
