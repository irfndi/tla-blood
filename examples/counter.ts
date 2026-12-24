let count: number = 0;

export function increment(): void {
  if (count >= 2) return;
  count += 1;
}

export function small(): boolean {
  return count < 3;
}
