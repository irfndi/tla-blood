import { parseJSON } from "./module.js";

let year = 0;
let expected = 0;

export const restore = (modern: boolean, later: boolean) => {
  const text = modern ? (later ? "+010000" : "2001") : (later ? "0099" : "0001");
  year = parseJSON(text + "-01-01T00:00:00.000Z").getUTCFullYear();
  expected = Number(text);
};

export const keepsYear = () => year === expected;