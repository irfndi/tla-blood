import LineElement from "./module.js";

let tested = false;
let result = "";
let expected = "";

function crossing(stepped: boolean | string) {
  const line = new LineElement({
    points: [{x: 0, y: 0}, {x: 100, y: 100}],
    options: {stepped}
  });
  tested = true;
  result = String(line.interpolate({x: 0, y: 25}, "y").x);
  expected = stepped ? "50" : "25";
}

export const middleStep = () => { crossing("middle"); };
export const straightLine = () => { crossing(false); };
export const crossingIsOnPath = () => !tested || result === expected;
