import { analyze } from "./package/src/index.js";

const identifier = (name: string) => ({ type: "Identifier", name });

const literal = (value: string | number) => ({ type: "Literal", value, raw: JSON.stringify(value) });

const program = (body: object[]) => ({ type: "Program", sourceType: "module", body });

const describe = (ast: object) => {
  const result = analyze(ast);
  const globals = [...result.globals.keys()].sort().join(",");
  const declared = [...result.scope.declarations.keys()].sort().join(",");
  return "globals: " + globals + "; declared: " + declared;
};

const makeCall = (argument: object) =>
  program([
    {
      type: "ExpressionStatement",
      expression: {
        type: "CallExpression",
        callee: identifier("use"),
        arguments: [argument],
        optional: false,
      },
    },
  ]);

let tested = false;
let classExpression = "";
let functionExpression = "";
let didCheckFunctionExpression = false;

export const checkClassExpression = () => {
  tested = true;
  classExpression = describe(
    makeCall({
      type: "ClassExpression",
      id: identifier("Widget"),
      superClass: null,
      body: { type: "ClassBody", body: [] },
    }),
  );
};

export const checkFunctionExpression = () => {
  didCheckFunctionExpression = true;
  functionExpression = describe(
    makeCall({
      type: "FunctionExpression",
      id: identifier("Widget"),
      expression: false,
      generator: false,
      async: false,
      params: [],
      body: { type: "BlockStatement", body: [] },
    }),
  );
};

export const expressionNamesAreLocal = () =>
  (!tested || classExpression === "globals: use; declared: ") &&
  (!didCheckFunctionExpression || functionExpression === "globals: use; declared: ");