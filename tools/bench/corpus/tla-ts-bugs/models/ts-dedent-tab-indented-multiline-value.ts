import { dedent } from "./module.js";

let tested = false;
let text = "";
let spaced = "";
let didDedentSpaces = false;

export const dedentTabs = () => {
  tested = true;
  const block = "FOO\nBAR";
  text = dedent`
\tIF
\t\t${block}
\tEND;
`;
};

export const dedentSpaces = () => {
  didDedentSpaces = true;
  const block = "FOO\nBAR";
  spaced = dedent`
  IF
    ${block}
  END;
`;
};

export const reindentsTabbedValue = () =>
  (!tested || text === "IF\n\tFOO\n\tBAR\nEND;") &&
  (!didDedentSpaces || spaced === "IF\n  FOO\n  BAR\nEND;");
