import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const dir: string = dirname(fileURLToPath(import.meta.url));
const line: string = readFileSync(join(dir, "line.txt"), "utf8");

// Fail-fast guard: the entry must be non-empty, exactly one line, at most
// 120 characters (the competition gate), ASCII only, with no trailing
// newline — validated before anything is written.
if (line.length === 0) {
  throw new Error("line.txt is empty");
}
if (/[\r\n]/.test(line)) {
  throw new Error("line.txt must be exactly one line with no newline");
}
if (line.length > 120) {
  throw new Error(`line.txt is ${line.length} characters, over the 120-character limit`);
}
if (/[^\x00-\x7F]/.test(line)) {
  throw new Error("line.txt must be ASCII only");
}

const outDir: string = process.env.MAKEFUN_OUTPUT_DIR || "/output";

mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), line, "utf8");
