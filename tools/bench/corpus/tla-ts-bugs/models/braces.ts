import braces from "./module.js";

let matches = false;
let included = false;

export const compare = (position: 0 | 1 | 2 | 3) => {
  const choices = ["1,2", ",1,2", "1,,2", "1,2,"];
  const pattern = "photo{" + choices[position] + "}";
  included = braces.expand(pattern).includes("photo");
  matches = new RegExp("^" + braces.compile(pattern) + "$").test("photo");
};

export const keepsOriginal = () => matches === included;