let x: number = 0;
let y: number = 0;
function bump(): void { y = y + 1; }
export function step(): void { if (x >= 2) return; bump(); x = x + 1; }
export function small(): boolean { return x < 3; }
