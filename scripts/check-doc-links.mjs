// Confere os links relativos dos arquivos Markdown do repositório (DEV-067). Executado por scripts/check-doc-links.sh
// na imagem Node fixada, sem rede. Recusa destino inexistente, âncora sem título correspondente e link que sai do
// repositório (outros repositórios não existem num clone isolado nem no GitHub). Links http(s) e mailto não são seguidos.
// Uso: node check-doc-links.mjs RAIZ
import { existsSync, readdirSync, readFileSync, statSync } from 'node:fs';
import { dirname, join, relative, resolve, sep } from 'node:path';

const root = resolve(process.argv[2] ?? '.');

function markdownFiles(dir) {
  return readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    if (entry.name === '.git' || entry.name === 'node_modules') return [];
    const path = join(dir, entry.name);
    if (entry.isDirectory()) return markdownFiles(path);
    return entry.name.endsWith('.md') ? [path] : [];
  });
}

/** Texto fora de blocos e trechos de código, com o número da linha original. */
function proseLines(text) {
  let fenced = false;
  return text.split('\n').flatMap((line, index) => {
    if (/^\s*(```|~~~)/.test(line)) {
      fenced = !fenced;
      return [];
    }
    return fenced ? [] : [{ number: index + 1, text: line.replace(/`[^`]*`/g, '') }];
  });
}

/** Âncoras no formato do GitHub: minúsculas, sem pontuação, espaços viram hífens e repetições ganham sufixo. */
function anchors(file) {
  const seen = new Map();
  const result = new Set();
  let fenced = false;
  for (const line of readFileSync(file, 'utf8').split('\n')) {
    if (/^\s*(```|~~~)/.test(line)) fenced = !fenced;
    const heading = fenced ? null : /^#{1,6}\s+(.+?)\s*#*\s*$/.exec(line);
    if (heading === null) continue;
    const base = heading[1]
      .replace(/`/g, '')
      .toLowerCase()
      .replace(/[^\p{L}\p{M}\p{N}\s_-]/gu, '')
      .replace(/\s/g, '-');
    const count = seen.get(base) ?? 0;
    seen.set(base, count + 1);
    result.add(count === 0 ? base : `${base}-${count}`);
  }
  return result;
}

const problems = [];
let checked = 0;
for (const file of markdownFiles(root)) {
  const shown = relative(root, file);
  for (const { number, text } of proseLines(readFileSync(file, 'utf8'))) {
    for (const match of text.matchAll(/\]\(([^)\s]+)(?:\s+"[^"]*")?\)/g)) {
      const target = match[1];
      if (/^(https?:|mailto:)/i.test(target)) continue;
      checked += 1;
      const [pathPart, anchor] = target.split('#', 2);
      const destination = pathPart === '' ? file : resolve(dirname(file), decodeURI(pathPart));
      const where = `${shown}:${number}: ${target}`;
      if (/^[a-z][a-z0-9+.-]*:/i.test(target)) {
        problems.push(`${where}: esquema não permitido`);
      } else if (destination !== root && !destination.startsWith(root + sep)) {
        problems.push(`${where}: sai do repositório (cite outro repositório em texto, sem link)`);
      } else if (!existsSync(destination)) {
        problems.push(`${where}: destino inexistente`);
      } else if (anchor !== undefined && anchor !== '') {
        if (statSync(destination).isDirectory() || !destination.endsWith('.md')) {
          problems.push(`${where}: âncora só é conferida em arquivo Markdown`);
        } else if (!anchors(destination).has(decodeURIComponent(anchor))) {
          problems.push(`${where}: âncora sem título correspondente`);
        }
      }
    }
  }
}

if (problems.length > 0) {
  for (const problem of problems) console.error(`erro: ${problem}`);
  process.exit(1);
}
console.log(`${checked} link(s) relativo(s) conferido(s)`);
