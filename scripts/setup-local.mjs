#!/usr/bin/env node
/**
 * One-time local setup: creates .env.local from .env.example with freshly generated secrets.
 * Safe to re-run: it never overwrites an existing .env.local. It prints no secrets.
 *
 *   npm install
 *   npm run setup:local
 */
import { copyFileSync, existsSync, readFileSync, writeFileSync } from "node:fs";
import { randomBytes } from "node:crypto";

const major = Number(process.versions.node.split(".")[0]);
if (major < 20) {
  console.error(`Node 20.9 or newer is required (this is ${process.versions.node}). Install the current LTS from nodejs.org.`);
  process.exit(1);
}

if (existsSync(".env.local")) {
  console.log(".env.local already exists, leaving it untouched.");
} else {
  copyFileSync(".env.example", ".env.local");
  let text = readFileSync(".env.local", "utf8");
  text = text.replace(/^SESSION_SECRET=.*$/m, `SESSION_SECRET=${randomBytes(32).toString("hex")}`);
  text = text.replace(/^ADMIN_PASSWORD=.*$/m, `ADMIN_PASSWORD=${randomBytes(18).toString("base64url")}`);
  writeFileSync(".env.local", text);
  console.log("Created .env.local with new random secrets (not shown). It is ignored by git: never commit it.");
}

console.log(`
Next steps
  1. Have a PostgreSQL database with PostGIS (see docs/LOCAL_SETUP.md, section 2).
  2. Check DATABASE_URL in .env.local matches it (the default is postgresql://neip:neip@localhost:5432/neip).
  3. npm run db:setup     creates the tables and loads the synthetic demo data
  4. npm run dev          then open http://localhost:3000
  5. Open /admin once and create your own admin account. The setup password is ADMIN_PASSWORD in .env.local.
`);
