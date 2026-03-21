// This script compiles Typst files to PDF using the Typst compiler
// Prerequisites:
// 1. Install Typst: winget install Typst.Typst
// 2. Run: node convert.js

const { execSync } = require("child_process");
const path = require("path");
const fs = require("fs");
const os = require("os");

const inPath = path.join(__dirname, "main.typ");
const outPath = path.join(__dirname, "main.pdf");

if (!fs.existsSync(inPath)) {
  console.error("ERROR: main.typ not found");
  process.exit(1);
}

// Find typst executable
let typstExe = "typst";
const userProfile = process.env.USERPROFILE || process.env.HOME;
const wingetTypstPath = path.join(
  process.env.LOCALAPPDATA,
  "Microsoft",
  "WinGet",
  "Packages",
  "Typst.Typst_Microsoft.Winget.Source_8wekyb3d8bbwe",
  "typst-x86_64-pc-windows-msvc",
  "typst.exe"
);

if (fs.existsSync(wingetTypstPath)) {
  typstExe = `"${wingetTypstPath}"`;
}

try {
  console.log("Compiling Typst to PDF...");
  execSync(`${typstExe} compile "${inPath}" "${outPath}"`, {
    stdio: "inherit",
    cwd: __dirname
  });
  console.log(`SUCCESS: PDF generated at ${outPath}`);
} catch (error) {
  console.error("ERROR: Typst compilation failed");
  console.error("Make sure Typst is installed: winget install Typst.Typst");
  process.exit(1);
}
