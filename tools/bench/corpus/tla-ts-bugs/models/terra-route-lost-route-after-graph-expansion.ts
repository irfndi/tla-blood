import { TerraRoute } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function point(x: number) {
  return { type: "Feature", properties: {}, geometry: { type: "Point", coordinates: [x, 0] } };
}

function line(xs: number[]) {
  const geometry = { type: "LineString", coordinates: xs.map(x => [x, 0]) };
  return { type: "FeatureCollection", features: [{ type: "Feature", properties: {}, geometry }] };
}

function route(count: number) {
  const router = new TerraRoute();
  router.buildRouteGraph(line([0, 1, 2]));
  router.getRoute(point(2), point(0));
  router.buildRouteGraph(line([0, 1]));
  for (let i = 0; i < count; i++) router.getRoute(point(1), point(0));
  router.expandRouteGraph(line([1, 2]));
  const path = router.getRoute(point(2), point(0));
  return path === null ? "null" : JSON.stringify(path.geometry.coordinates);
}

export const afterWrap = () => {
  tested = true;
  result = route(254);
  expected = "[[2,0],[1,0],[0,0]]";
};

export const beforeWrap = () => {
  tested = true;
  result = route(1);
  expected = "[[2,0],[1,0],[0,0]]";
};

export const routeMatchesLine = () => !tested || result === expected;
