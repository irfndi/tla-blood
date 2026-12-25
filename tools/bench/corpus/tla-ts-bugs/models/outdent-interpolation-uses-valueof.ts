import outdent from "./module.js";

let tested = false;
let text = "";

const price = { valueOf: () => 1250, toString: () => "$12.50" };

export const checkObjectWithValueOf = () => {
  tested = true;
  text = outdent`
    Total: ${price}
  `;
};

export const checkString = () => {
  tested = true;
  text = outdent`
    Total: ${"$12.50"}
  `;
};

export const interpolatesLikeTemplateLiteral = () => !tested || text === "Total: $12.50";
