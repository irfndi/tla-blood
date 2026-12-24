import { Pitch, NoteEnum } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const downSeven = () => {
  tested = true;
  result = String(Pitch.lineShiftFromNoteEnum(NoteEnum.C, -7)[1]);
  expected = "-1";
};

export const downTwo = () => {
  tested = true;
  result = String(Pitch.lineShiftFromNoteEnum(NoteEnum.D, -2)[1]);
  expected = "-1";
};

export const oneOctaveLower = () => !tested || result === expected;
