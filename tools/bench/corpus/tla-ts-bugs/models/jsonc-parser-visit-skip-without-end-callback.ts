import { visit } from "./module.js";

let tested = false;
let values = "";

const collectLiterals = (withEndCallback: boolean) => {
  const seen: string[] = [];
  visit('[1,{"skip":2},3]', {
    onObjectBegin: () => false,
    onObjectEnd: withEndCallback ? () => {} : undefined,
    onLiteralValue: (value) => {
      seen.push(String(value));
    },
  });
  return seen.join(",");
};

export const checkSkipWithoutEndCallback = () => {
  tested = true;
  values = collectLiterals(false);
};

export const checkSkipWithEndCallback = () => {
  tested = true;
  values = collectLiterals(true);
};

export const skippedObjectKeepsSiblings = () => !tested || values === "1,3";
