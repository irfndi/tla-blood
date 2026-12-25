import gn from "./package/ui/lang/gn.js";

function codes(label: string) {
  return label.split("").map(c => c.charCodeAt(0)).join(" ");
}

let tested = false;
let result = "";
let expected = "";

export const advanceMonth = () => {
  tested = true;
  result = codes(gn.date.nextMonth);
  expected = codes("Jasy oúva");
};

export const advancePage = () => {
  tested = true;
  result = codes(gn.pagination.next);
  expected = codes("Kuatia oúva");
};

export const labelMatchesStep = () => !tested || result === expected;
