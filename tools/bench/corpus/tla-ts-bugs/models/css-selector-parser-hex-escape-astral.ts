import { createParser, render } from "./module.js";

let tested = false;
let codePoint = "";

const readClassCodePoint = (selector: string) => {
  const item = createParser()(selector).rules[0].items[0];
  return item.type === "ClassName" ? (item.name.codePointAt(0) ?? 0).toString(16) : item.type;
};

export const checkAstralEscape = () => {
  tested = true;
  codePoint = readClassCodePoint(".\\1F600 ");
};

export const checkAstralLiteral = () => {
  tested = true;
  codePoint = readClassCodePoint("." + String.fromCodePoint(0x1f600));
};

export const checkEscapedAncestor = () => {
  tested = true;
  const parse = createParser();
  const css = render(parse(".\\1F600  .x"));
  const rules = parse(css).rules;
  const parent = rules[0];
  const child = parent?.nestedRule;
  const first = parent?.items[0];
  const last = child?.items[0];
  const matches =
    rules.length === 1 &&
    !parent.combinator &&
    parent.items.length === 1 &&
    first?.type === "ClassName" &&
    first.name === String.fromCodePoint(0x1f600) &&
    child !== undefined &&
    !child.combinator &&
    !child.nestedRule &&
    child.items.length === 1 &&
    last?.type === "ClassName" &&
    last.name === "x";
  codePoint = matches ? readClassCodePoint(css) : "wrong selector";
};

export const escapesDecodeToTheirCodePoint = () => !tested || codePoint === "1f600";
