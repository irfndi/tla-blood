import { Bounds, OBBBounds, obbSeparation, type IOBBBounds } from "./module.js";

class LabelBounds extends Bounds implements IOBBBounds {
  angle = 0;
  getRotatedCorners = OBBBounds.prototype.getRotatedCorners;
}

let tested = false;
let result = "";
let expected = "";

export const turnSquare = () => {
  tested = true;
  const a = new LabelBounds();
  a.setValue(-1, -1, 1, 1);
  const b = new LabelBounds();
  b.setValue(4, -6, 6, -4);
  b.angle = Math.PI / 2;
  result = String(obbSeparation(a, b));
  expected = "3";
};

export const keepSquare = () => {
  tested = true;
  const a = new LabelBounds();
  a.setValue(-1, -1, 1, 1);
  const b = new LabelBounds();
  b.setValue(4, -6, 6, -4);
  b.angle = 0;
  result = String(obbSeparation(a, b));
  expected = "3";
};

export const sameGap = () => !tested || result === expected;
