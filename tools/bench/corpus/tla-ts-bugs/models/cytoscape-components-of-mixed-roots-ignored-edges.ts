const output = console;
Object.defineProperty(globalThis, "console", {
  value: { log: output.log, warn: output.warn, error: output.error },
  writable: true,
  configurable: true
});
const cytoscape = (await import("./module.js")).default;
globalThis.console = output;

let tested = false;
let result = "";
let expected = "";

const measure = (selector, filtered) => {
  const cy = cytoscape({ headless: true, elements: [
    { data: { id: "a" } },
    { data: { id: "b" } },
    { data: { id: "c" } },
    { data: { id: "bc", source: "b", target: "c" } }
  ] });
  tested = true;
  const scope = filtered ? cy.$("#b, #bc") : cy.elements();
  const components = scope.componentsOf(cy.$(selector));
  result = Array.isArray(components) ? String(components.length) : "not an array";
  expected = filtered ? "0" : "2";
};

export const selectNodeAndEdge = () => measure("#a, #bc", false);
export const selectTwoNodes = () => measure("#a, #b", false);
export const selectIncompleteEdge = () => measure("#bc", true);

export const returnsExpectedComponents = () => !tested || result === expected;
