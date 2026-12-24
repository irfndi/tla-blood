import { hierarchy, pack } from "./package/src/index.js";

let tested = false;
let positive = false;
let rootX = "";
let rootY = "";
let rootRadius = "";
let leafX = "";
let leafY = "";
let leafRadius = "";
let secondX = "";
let secondY = "";
let secondRadius = "";

const measure = (value: unknown) => typeof value === "number" ? String(value) : "";

export const packLeaves = (hasValues: boolean) => {
  const count = hasValues ? 4 : 0;
  const root = hierarchy({ children: [{ value: count }, { value: count }] }).sum((d) => d.value || 0);
  pack().size([200, 100])(root);
  tested = true;
  positive = hasValues;
  rootX = measure(root.x);
  rootY = measure(root.y);
  rootRadius = measure(root.r);
  leafX = measure(root.children[0].x);
  leafY = measure(root.children[0].y);
  leafRadius = measure(root.children[0].r);
  secondX = measure(root.children[1].x);
  secondY = measure(root.children[1].y);
  secondRadius = measure(root.children[1].r);
};

export const leafHasPosition = () =>
  !tested ||
  (rootX === "100" && rootY === "50" && leafY === "50" && secondY === "50" &&
    (positive
      ? rootRadius === "50" && leafX === "75" && secondX === "125" &&
        leafRadius === "25" && secondRadius === "25"
      : rootRadius === "0" && leafX === "100" && secondX === "100" &&
        leafRadius === "0" && secondRadius === "0"));
