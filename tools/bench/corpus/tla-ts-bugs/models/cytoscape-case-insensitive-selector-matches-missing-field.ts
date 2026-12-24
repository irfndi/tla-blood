import "node:path";

const hostConsole = console;
Object.defineProperty(globalThis, "console", {
  value: { warn: () => {}, error: () => {}, trace: () => {}, log: (text: string) => hostConsole.log(text) },
  configurable: true,
  writable: true,
});
const cytoscape = (await import("./module.js")).default;

const cy = cytoscape({
  headless: true,
  elements: [
    { data: { id: "a", name: "alice" } },
    { data: { id: "b", name: "Bob" } },
    { data: { id: "c", name: "carol" } },
  ],
});
let steps = 0;
let named = 3;
let matched = 3;

const count = () => {
  steps += 1;
  named = cy.nodes().filter((node) => {
    const name = node.data("name");
    return typeof name === "string" && name.toLowerCase() < "m";
  }).length;
  matched = cy.$('[name @< "m"]').length;
};

export const removeNameOfB = () => {
  if (steps >= 2) return;
  cy.getElementById("b").removeData("name");
  count();
};

export const removeNameOfC = () => {
  if (steps >= 2) return;
  cy.getElementById("c").removeData("name");
  count();
};

export const restoreNames = () => {
  if (steps >= 2) return;
  cy.getElementById("b").data("name", "Bob");
  cy.getElementById("c").data("name", "carol");
  count();
};

export const selectorMatchesOnlyNamedNodes = () => matched === named;
