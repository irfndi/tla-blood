let shared: number = 0;
let r1: number = 0;
let r2: number = 0;
let p1: number = 0;
let p2: number = 0;

export function read1(): void {
  if (p1 !== 0) return;
  r1 = shared;
  p1 = 1;
}

export function write1(): void {
  if (p1 !== 1) return;
  shared = r1 + 1;
  p1 = 2;
}

export function read2(): void {
  if (p2 !== 0) return;
  r2 = shared;
  p2 = 1;
}

export function write2(): void {
  if (p2 !== 1) return;
  shared = r2 + 1;
  p2 = 2;
}

export function noLostUpdate(): boolean {
  return p1 !== 2 || p2 !== 2 || shared === 2;
}
