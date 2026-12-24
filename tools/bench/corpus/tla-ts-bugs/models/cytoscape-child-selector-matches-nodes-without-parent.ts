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
    { data: { id: "g" } },
    { data: { id: "a" } },
    { data: { id: "b" } },
    { data: { id: "ab", source: "a", target: "b" } },
  ],
});
let steps = 0;
let childrenInGroup = 0;
let childrenListed = 0;

const list = (selector: string) => {
  steps += 1;
  childrenInGroup = cy.getElementById("g").children().length;
  childrenListed = cy.$(selector).length;
};

export const putAInGroup = () => {
  if (steps >= 2) return;
  cy.getElementById("a").move({ parent: "g" });
  list("[^collapsed] > node");
};

export const putBInGroup = () => {
  if (steps >= 2) return;
  cy.getElementById("b").move({ parent: "g" });
  list("[^collapsed] > node");
};

export const takeAOut = () => {
  if (steps >= 2) return;
  cy.getElementById("a").move({ parent: null });
  list("[^collapsed] > node");
};

export const takeBOut = () => {
  if (steps >= 2) return;
  cy.getElementById("b").move({ parent: null });
  list("[^collapsed] > node");
};

export const putAInGroupByNode = () => {
  if (steps >= 2) return;
  cy.getElementById("a").move({ parent: "g" });
  list("node > node");
};

export const childSelectorListsChildren = () => childrenListed === childrenInGroup;
