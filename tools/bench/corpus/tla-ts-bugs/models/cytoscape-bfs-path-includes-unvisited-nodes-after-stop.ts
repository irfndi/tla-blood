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
    { data: { id: "a" } },
    { data: { id: "b" } },
    { data: { id: "c" } },
    { data: { id: "ab", source: "a", target: "b" } },
    { data: { id: "ac", source: "a", target: "c" } },
  ],
});
let wanted = "a";
let pathEnd = "a";

const search = (id: string) => {
  wanted = id;
  const result = cy.elements().bfs({ roots: "#a", visit: (node) => (node.id() === id ? true : undefined) });
  pathEnd = result.path.last().id();
};

export const searchForB = () => {
  search("b");
};

export const searchForA = () => {
  search("a");
};

export const searchForC = () => {
  search("c");
};

export const pathEndsAtFoundNode = () => pathEnd === wanted;
