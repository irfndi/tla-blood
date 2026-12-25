import justification from "./module.js";

let tested = false;
let result = "";
let expected = "";

const advance = (width) => {
  const string = "buy now";
  const line = {
    string,
    box: { x: 0, y: 0, width, height: 12 },
    runs: [{
      start: 0, end: 7, attributes: { align: "justify" },
      glyphs: Array.from(string, ch => ({ codePoints: [ch.codePointAt(0)], isMark: false })),
      positions: Array.from(string, () => ({ xAdvance: 6, yAdvance: 0, xOffset: 0, yOffset: 0 }))
    }]
  };
  const justify = justification({
    expandWhitespaceFactor: { before: 0.5, after: 0.5, unconstrained: true }
  });
  return String(justify(line).runs[0].positions.reduce((sum, p) => sum + p.xAdvance, 0));
};

export const extraSpace = () => {
  tested = true;
  result = advance(45);
  expected = "45";
};

export const normalSpace = () => {
  tested = true;
  result = advance(43);
  expected = "43";
};

export const fillsBox = () => !tested || result === expected;
