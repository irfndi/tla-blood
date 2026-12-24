import { parseIsoDate } from "./module.js";

let millis = 100;

export const parse = (fraction: "1" | "10" | "100" | "1000") => {
  millis = parseIsoDate("1970-01-01T00:00:00." + fraction + "Z");
};

export const sameInstant = () => millis === 100;