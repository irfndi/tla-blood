import array2iterator from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const appendAfterEnd = () => {
  const values = [1];
  const it = array2iterator(values, x => x * 10);
  const first = it.next();
  const last = it.next();
  values.push(2, 3);
  const retry = it.next();
  tested = true;
  result = String(first.value) + "," + String(last.done) + "," + (retry.done ? "done" : String(retry.value));
  expected = "10,true,done";
};

export const appendAfterClose = () => {
  const values = [1];
  const it = array2iterator(values, x => x * 10);
  const first = it.next();
  const last = it.return();
  values.push(2, 3);
  const retry = it.next();
  tested = true;
  result = String(first.value) + "," + String(last.done) + "," + (retry.done ? "done" : String(retry.value));
  expected = "10,true,done";
};

export const staysFinished = () => !tested || result === expected;
