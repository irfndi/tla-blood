import { floydWarshall, defAdjList } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const returnTrip = () => {
  tested = true;
  const routes = floydWarshall(defAdjList([[0, 1], [1, 2]]));
  result = String(routes.distance(2, 0));
  expected = "undefined";
};

export const outboundTrip = () => {
  tested = true;
  const routes = floydWarshall(defAdjList([[0, 1], [1, 2]]));
  result = String(routes.distance(0, 2));
  expected = "2";
};

export const distanceMatchesRoute = () => !tested || result === expected;
