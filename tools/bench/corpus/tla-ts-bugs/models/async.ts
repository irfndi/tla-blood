import filter from "./module.js";

let selected = "";
let visited = "";

export const select = (asList: boolean, reverse: boolean) => {
  const values = asList ? ["red", "blue"] : { warm: "red", cool: "blue" };
  const colors: string[] = [];
  const checks: ((error: null, keep: boolean) => void)[] = [];
  filter(values, (color, done) => {
    colors.push(color);
    checks.push(done);
  }, (_error, result) => {
    selected = result.join(",");
  });
  visited = colors.join(",");
  checks[reverse ? 1 : 0](null, true);
  checks[reverse ? 0 : 1](null, true);
};

export const keepsOrder = () => selected === visited;