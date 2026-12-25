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
    { data: { id: "a", weight: 3 } },
    { data: { id: "b", weight: 1 } },
    { data: { id: "c", weight: 2 } },
  ],
});
let steps = 0;
let lightest = "b";
let firstOnCircle = "b";

const layOut = (heaviest: string) => {
  steps += 1;
  cy.getElementById(heaviest).data("weight", 3 + steps);
  cy.layout({
    name: "circle",
    fit: false,
    boundingBox: { x1: 0, y1: 0, w: 200, h: 200 },
    radius: 100,
    startAngle: 0,
    sort: (first, second) => first.data("weight") - second.data("weight"),
  }).run();
  lightest = cy.nodes().min((node) => node.data("weight")).ele.id();
  firstOnCircle = cy.nodes().max((node) => node.position("x")).ele.id();
};

export const makeAHeaviest = () => {
  if (steps >= 2) return;
  layOut("a");
};

export const makeBHeaviest = () => {
  if (steps >= 2) return;
  layOut("b");
};

export const makeCHeaviest = () => {
  if (steps >= 2) return;
  layOut("c");
};

export const lightestNodeIsFirst = () => firstOnCircle === lightest;
