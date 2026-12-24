import { ast, render } from "./module.js";

let expected = "";
let text = "";

const renderClass = (name: string) => {
  try {
    return render(ast.selector({ rules: [ast.rule({ items: [ast.className({ name })] })] }));
  } catch (error) {
    return String(error);
  }
};

export const checkAstralClass = () => {
  expected = ".\\1f600";
  text = renderClass(String.fromCodePoint(0x1f600));
};

export const checkLatinClass = () => {
  expected = ".\\e9";
  text = renderClass(String.fromCodePoint(0xe9));
};

export const checkAstralAncestor = () => {
  expected = ".\\1f600  .x";
  const name = String.fromCodePoint(0x1f600);
  try {
    text = render(ast.selector({
      rules: [ast.rule({
        items: [ast.className({ name })],
        nestedRule: ast.rule({ items: [ast.className({ name: "x" })] })
      })]
    }));
  } catch (error) {
    text = String(error);
  }
};

export const classNamesRender = () => text === expected;
