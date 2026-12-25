import getopts from "./package/index.js";

let tested = false;
let separator = "";
let indent = "";
let mixedValues = false;

export const checkSeparator = () => {
  tested = true;
  mixedValues = false;
  const options = getopts(["--separator", " ", "--indent=\t"]);
  separator = typeof options.separator + ":" + options.separator;
  indent = typeof options.indent + ":" + options.indent;
};

export const checkMixedValues = () => {
  tested = true;
  mixedValues = true;
  const options = getopts(["--separator", "a b", "--indent=2"]);
  separator = typeof options.separator + ":" + options.separator;
  indent = typeof options.indent + ":" + options.indent;
};

export const valueKeepsSpace = () => !tested || (mixedValues
  ? separator === "string:a b" && indent === "number:2"
  : separator === "string: " && indent === "string:\t");
