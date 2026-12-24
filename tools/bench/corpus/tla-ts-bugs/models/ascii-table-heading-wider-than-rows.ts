import AsciiTable from "./package/ascii-table.js";

let tested = false;
let heading = "";

export const checkShortRow = () => {
  tested = true;
  heading = new AsciiTable().setHeading("a", "b").addRow(1).toString().split("\n")[1];
};

export const checkFullRow = () => {
  tested = true;
  heading = new AsciiTable().setHeading("a", "b").addRow(1, 2).toString().split("\n")[1];
};

export const everyHeadingIsPrinted = () => !tested || heading === "| a | b |";