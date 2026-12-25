import { limitShift, detectOverflow } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function place(byWidth: boolean, atTop = false, scrolled = false) {
  const reference = { x: 100, y: scrolled ? -10 : atTop ? 0 : 100, width: 120, height: atTop ? 60 : 32 };
  const floating = { x: 0, y: 0, width: 60, height: atTop ? 100 : 40 };
  const rects = { reference, floating };
  const platform = {
    getElementRects: ({ reference, floating }) => ({ reference, floating }),
    getClippingRect: () => ({ x: 0, y: 0, width: 640, height: 480 }),
    getDimensions: ({ width, height }) => ({ width, height }),
    detectOverflow
  };
  const x = reference.x + reference.width;
  const y = atTop ? 0 : reference.y + (reference.height - floating.height) / 2;
  const limiter = limitShift({
    offset: byWidth ? ({ rects }) => rects.reference.width : 5
  });
  const box = limiter.fn({
    x, y, rects, elements: rects, platform, middlewareData: {},
    initialPlacement: "right", placement: "right", strategy: "absolute"
  });
  tested = true;
  result = String(Math.max(0, box.y - reference.y - reference.height,
    reference.y - box.y - floating.height, -box.y, box.y + floating.height - 480));
  expected = "0";
}

export const byReferenceWidth = () => place(true);
export const fivePixels = () => place(false);
export const topEdge = () => place(true, true);
export const scrolledButton = () => place(true, true, true);
export const visibleAndAttached = () => !tested || result === expected;
