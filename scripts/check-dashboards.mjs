// Verificação estática dos dashboards versionados (DEV-064), executada por scripts/check-dashboards.sh na imagem Node
// fixada (o host não precisa de Node). Confere cada arquivo de um diretório:
// - JSON válido, uid conhecido, `editable: false`, só a variável `ambiente`, links só para o Explore sem parâmetros;
// - todo painel e toda consulta usam o datasource provisionado `finbank-prometheus`;
// - consultas só citam métricas da lista fechada e só labels da lista (nunca turma, cliente, pagamento, trace ou chave);
// - nenhum limiar além do neutro (sem metas) e nenhuma regra de alerta.
// Uso: node check-dashboards.mjs DIRETÓRIO [--rules | --queries]
//   --rules    imprime as consultas como arquivo de regras (JSON, aceito pelo promtool) para conferir a sintaxe PromQL;
//   --queries  imprime "uid<TAB>título<TAB>consulta codificada para URL" para execução no Prometheus.
import { readdirSync, readFileSync } from 'node:fs';
import { join } from 'node:path';

const UIDS = new Set(['finbank-tecnico', 'finbank-dominio']);
const DATASOURCE = 'finbank-prometheus';
const VARIABLES = new Set(['ambiente']);

/** Métricas que um painel pode consultar: as da aplicação (DEV-063 e DEV-064) e as internas da stack. */
const METRICS = new Set([
  'finbank_http_server_request_duration_seconds_bucket', 'finbank_http_server_request_duration_seconds_count',
  'finbank_http_server_request_duration_seconds_sum', 'finbank_persistence_failures_total', 'finbank_pix_payments_total',
  'finbank_educational_credits_total', 'finbank_integrity_refusals_total', 'finbank_workspace_preparations_total',
  'finbank_pix_automatic_executions_total', 'finbank_outbox_deliveries_total', 'finbank_retries_total', 'finbank_worker_cycles_total',
  'finbank_worker_last_cycle_age_seconds', 'finbank_backlog', 'finbank_process_memory_bytes', 'finbank_process_cpu_time_seconds_total',
  'process_resident_memory_bytes', 'process_cpu_seconds_total', 'otelcol_process_memory_rss', 'otelcol_process_cpu_seconds', 'up',
]);

/** Labels aceitos em seletores, agrupamentos e legendas. */
const LABELS = new Set([
  'job', 'instance', 'le', 'deployment_environment_name', 'http_request_method', 'http_route', 'http_response_status_class',
  'finbank_failure_class', 'finbank_result', 'finbank_reason', 'finbank_modality', 'finbank_operation_type', 'finbank_kind', 'finbank_queue',
]);

const KEYWORDS = new Set(['by', 'without', 'on', 'ignoring', 'group_left', 'group_right', 'and', 'or', 'unless', 'bool', 'offset', 'atan2', 'inf', 'nan']);

/** Variáveis do Grafana trocadas por valores concretos antes de conferir ou executar. */
export function concrete(expr) {
  return expr.replaceAll('$__rate_interval', '2m').replaceAll('$__range', '1h').replaceAll('$__interval', '1m').replaceAll('$ambiente', '.*');
}

/** Labels e métricas citados numa consulta PromQL (sem avaliar). */
export function references(expr) {
  const labels = new Set();
  const metrics = new Set();
  const text = concrete(expr);
  // Seletores {nome op "valor", ...}: o nome à esquerda de cada operador é um label.
  for (const selector of text.matchAll(/\{([^}]*)\}/g)) {
    for (const matcher of selector[1].matchAll(/([A-Za-z_][A-Za-z0-9_]*)\s*(=~|!~|!=|=)\s*"(?:[^"\\]|\\.)*"/g)) {
      labels.add(matcher[1]);
    }
  }
  // Listas de agrupamento e de junção: by (...), without (...), on (...), ignoring (...), group_left (...).
  for (const list of text.matchAll(/\b(by|without|on|ignoring|group_left|group_right)\s*\(([^)]*)\)/g)) {
    for (const name of list[2].split(',').map((n) => n.trim()).filter((n) => n !== '')) {
      labels.add(name);
    }
  }
  // O que sobra fora de strings, seletores, intervalos e listas: métricas, funções (seguidas de parêntese) e palavras-chave.
  const rest = text
    .replace(/"(?:[^"\\]|\\.)*"/g, ' ')
    .replace(/\{[^}]*\}/g, ' ')
    .replace(/\[[^\]]*\]/g, ' ')
    .replace(/\b(by|without|on|ignoring|group_left|group_right)\s*\([^)]*\)/g, ' ');
  for (const token of rest.matchAll(/([A-Za-z_:][A-Za-z0-9_:]*)(\s*\()?/g)) {
    if (token[2] === undefined && !KEYWORDS.has(token[1]) && !/^\d/.test(token[1])) {
      metrics.add(token[1]);
    }
  }
  return { labels, metrics };
}

function check(file, dashboard) {
  const errors = [];
  const fail = (message) => errors.push(`${file}: ${message}`);
  if (!UIDS.has(dashboard.uid)) fail(`uid desconhecido: ${String(dashboard.uid)}`);
  if (dashboard.editable !== false) fail('editable deve ser false');
  if (JSON.stringify(dashboard).includes('"alert"')) fail('regras de alerta não são permitidas');
  const variables = dashboard.templating?.list ?? [];
  for (const variable of variables) {
    if (!VARIABLES.has(variable.name)) fail(`variável não permitida: ${String(variable.name)}`);
    if (variable.datasource?.uid !== DATASOURCE) fail(`variável ${String(variable.name)} fora do datasource ${DATASOURCE}`);
    const query = typeof variable.query === 'string' ? variable.query : variable.query?.query ?? '';
    for (const label of references(query.replace(/^label_values\((.*),\s*([A-Za-z_][A-Za-z0-9_]*)\)$/, '$1{$2="x"}')).labels) {
      if (!LABELS.has(label)) fail(`variável ${String(variable.name)} usa label não permitido: ${label}`);
    }
  }
  for (const link of dashboard.links ?? []) {
    if (link.url !== '/explore' || link.includeVars !== false) fail(`link não permitido: ${String(link.url)}`);
  }
  const queries = [];
  const panels = (dashboard.panels ?? []).flatMap((p) => [p, ...(p.panels ?? [])]);
  for (const panel of panels) {
    const title = panel.title || `painel ${String(panel.id)}`;
    if (panel.type === 'row' || panel.type === 'text') {
      if (panel.targets?.length) fail(`${title}: painel de ${panel.type} não consulta dados`);
      continue;
    }
    if (panel.datasource?.uid !== DATASOURCE) fail(`${title}: datasource deve ser ${DATASOURCE}`);
    if (panel.links?.length) fail(`${title}: links em painel não são permitidos`);
    const steps = panel.fieldConfig?.defaults?.thresholds?.steps ?? [];
    if (steps.length > 1) fail(`${title}: limiares coloridos não são permitidos (sem metas)`);
    for (const override of panel.fieldConfig?.overrides ?? []) {
      if (JSON.stringify(override).includes('thresholds')) fail(`${title}: limiares em override não são permitidos`);
    }
    if (!panel.targets?.length) fail(`${title}: painel sem consulta`);
    for (const target of panel.targets ?? []) {
      if (target.datasource?.uid !== DATASOURCE) fail(`${title}: consulta ${String(target.refId)} fora do datasource ${DATASOURCE}`);
      const expr = String(target.expr ?? '');
      if (expr.trim() === '') fail(`${title}: consulta ${String(target.refId)} vazia`);
      const used = references(expr);
      for (const metric of used.metrics) if (!METRICS.has(metric)) fail(`${title}: métrica não permitida: ${metric}`);
      for (const label of used.labels) if (!LABELS.has(label)) fail(`${title}: label não permitido: ${label}`);
      for (const legend of String(target.legendFormat ?? '').matchAll(/\{\{\s*([A-Za-z_][A-Za-z0-9_]*)\s*\}\}/g)) {
        if (!LABELS.has(legend[1])) fail(`${title}: legenda com label não permitido: ${legend[1]}`);
      }
      queries.push({ uid: dashboard.uid, title, expr });
    }
  }
  return { errors, queries };
}

const [dir, mode] = process.argv.slice(2);
if (dir === undefined) {
  console.error('uso: node check-dashboards.mjs DIRETÓRIO [--rules | --queries]');
  process.exit(2);
}
const files = readdirSync(dir).filter((f) => f.endsWith('.json')).sort();
const errors = [];
const queries = [];
const seen = new Set();
if (files.length === 0) errors.push(`${dir}: nenhum dashboard`);
for (const file of files) {
  let dashboard;
  try {
    dashboard = JSON.parse(readFileSync(join(dir, file), 'utf8'));
  } catch {
    errors.push(`${file}: JSON inválido`);
    continue;
  }
  if (seen.has(dashboard.uid)) errors.push(`${file}: uid repetido`);
  seen.add(dashboard.uid);
  const result = check(file, dashboard);
  errors.push(...result.errors);
  queries.push(...result.queries);
}
if (errors.length > 0) {
  for (const error of errors) console.error(`erro: ${error}`);
  process.exit(1);
}
if (mode === '--rules') {
  const rules = queries.map((q, i) => ({ record: `dashboard:consulta_${String(i)}`, expr: concrete(q.expr) }));
  console.log(JSON.stringify({ groups: [{ name: 'dashboards', rules }] }));
} else if (mode === '--queries') {
  for (const q of queries) console.log(`${q.uid}\t${q.title}\t${encodeURIComponent(concrete(q.expr))}`);
} else {
  console.log(`${String(files.length)} dashboards, ${String(queries.length)} consultas conferidas`);
}
