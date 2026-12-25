import compare from "./package/functions/compare.js";

let order = -1;

export const compareNext = (prefix: "1" | "900719925474099") => {
  order = compare("1.0.0-" + prefix + "2", "1.0.0-" + prefix + "3");
};

export const ordersNumbers = () => order < 0;