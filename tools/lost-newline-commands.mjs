#!/usr/bin/env node
// Finds LaTeX files whose \n was turned into a line break, so \newpage reads "ewpage" on a line of its own.
import { existsSync, readFileSync, readdirSync, statSync } from "node:fs";
import { dirname, join, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "..");
const LATEX_FILE = /\.(tex|ltx|sty|cls|clo|def|cfg)$/i;

// Commands that start with \n, without those two characters.
const CUT_COMMANDS = [
  "abla", "ameref", "aturalnumbers", "colsep", "earrow", "eg", "eq", "ewacronym", "ewblock", "ewbool", "ewbox",
  "ewcolumntype", "ewcommand", "ewcount", "ewcounter", "ewdateformat", "ewdimen", "ewenvironment", "ewfloat",
  "ewfontfamily", "ewgeometry", "ewglossaryentry", "ewif", "ewlength", "ewline", "ewlist", "ewmdenv", "ewpage",
  "ewpagestyle", "ewsavebox", "ewskip", "ewtcbox", "ewtcolorbox", "ewtheorem", "ewtheoremstyle", "ewtoggle",
  "ewtoks", "exists", "geq", "leftarrow", "leq", "mid", "oalign", "oanswer", "obibliography", "obreak",
  "obreakdash", "obreakspace", "ocite", "ode", "oexpand", "ofiles", "ohyphens", "oindent", "olimits",
  "olinebreak", "olinkurl", "omenclature", "onscript", "onstopmode", "onumber", "opagebreak", "ormalbaselineskip",
  "ormalcolor", "ormalem", "ormalfont", "ormalmarginpar", "ormalsize", "ot", "otag", "otin", "ouppercase",
  "parallel", "prec", "rightarrow", "subseteq", "succ", "supseteq", "ull", "umberline", "umberwithin",
  "umexpr", "umpages", "umprint", "warrow",
];
const CUT_LINE = new RegExp(`^(${CUT_COMMANDS.join("|")})(?![A-Za-z])`);
// \nl and \nu leave one letter, which is also a word or a variable, so LaTeX has to follow it.
const CUT_LETTER = /^([lu])(?=\s*(?:[\\${}^_&,]|$))/;

export function lostNewlineCommands(source) {
  // The damage takes every \n in a file, so a file that still has one is whole.
  if (/\\n[A-Za-z]/.test(source)) return [];
  return source.split(/\r\n|\n|\r/).flatMap((text, index) => {
    const match = index > 0 && (text.match(CUT_LINE) ?? text.match(CUT_LETTER));
    return match ? [{ line: index + 1, command: `\\n${match[1]}` }] : [];
  });
}

export function damagedLatexFiles(dir, base = dir) {
  return readdirSync(dir).sort().flatMap((name) => {
    const path = join(dir, name);
    if (statSync(path).isDirectory()) return damagedLatexFiles(path, base);
    if (!LATEX_FILE.test(name)) return [];
    const found = lostNewlineCommands(readFileSync(path, "utf8"));
    return found.length ? [{ file: relative(base, path).split("\\").join("/"), found }] : [];
  });
}

function main() {
  const packs = join(ROOT, "packs");
  const damaged = existsSync(packs) ? damagedLatexFiles(packs) : [];
  for (const { file, found } of damaged) {
    console.log(`${file}: ${found.map(({ line, command }) => `${command} (line ${line})`).join(", ")}`);
  }
  console.log(damaged.length ? `${damaged.length} damaged files` : "No damaged files");
  if (damaged.length) process.exitCode = 1;
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
