// Run these commands in PowerShell in the project directory:
// npm init -y
// npm install pdfkit --no-audit --silent
// node convert.js

const fs = require("fs");
const PDFDocument = require("pdfkit");
const path = require("path");

const inPath = path.join(__dirname, "main.typ");
const outPath = path.join(__dirname, "main.pdf");

const text = fs.existsSync(inPath)
  ? fs.readFileSync(inPath, "utf8")
  : "(file not found: main.typ)";
const doc = new PDFDocument();
doc.pipe(fs.createWriteStream(outPath));
doc.font("Helvetica");
const lines = text.split(/\r?\n/);
lines.forEach((line) => doc.text(line));
doc.end();
console.log("WROTE " + outPath);
