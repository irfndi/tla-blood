import { generate } from "./package/src/astring.js";

const property = (name: string, value: object) => ({
  type: "Property",
  method: false,
  shorthand: false,
  computed: false,
  key: { type: "Identifier", name },
  value,
  kind: "init",
});

const makeImport = (options: object | null) => ({
  type: "Program",
  sourceType: "module",
  body: [
    {
      type: "ExpressionStatement",
      expression: {
        type: "ImportExpression",
        source: { type: "Literal", value: "./data.json", raw: '"./data.json"' },
        options,
      },
    },
  ],
});

let tested = false;
let code = "";
let plainCode = "";
let didCheckPlainImport = false;

export const checkImportOptions = () => {
  tested = true;
  code = generate(
    makeImport({
      type: "ObjectExpression",
      properties: [
        property("with", {
          type: "ObjectExpression",
          properties: [property("type", { type: "Literal", value: "json", raw: '"json"' })],
        }),
      ],
    }),
  ).trim();
};

export const checkPlainImport = () => {
  didCheckPlainImport = true;
  plainCode = generate(makeImport(null)).trim();
};

export const keepsImportOptions = () =>
  (!tested || code === 'import("./data.json", {\n  with: {\n    type: "json"\n  }\n});') &&
  (!didCheckPlainImport || plainCode === 'import("./data.json");');