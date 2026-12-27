import type { FreezerItem, Repeat, Todo, TodoList } from './types';
import { isoDate, parseDate } from './menu';

export const LISTS: { id: TodoList; label: string; hint: string }[] = [
  { id: 'casa', label: 'Casa', hint: 'Cosas por hacer: llamar al fontanero, cambiar sábanas…' },
  { id: 'comprar', label: 'Comprar', hint: 'Lo que no es del súper: pilas, zapatos de Lorenzo…' },
];

export const IDEA_TAGS = [
  { id: 'casa', label: 'En casa' },
  { id: 'fuera', label: 'Fuera' },
  { id: 'sol', label: 'Buen tiempo' },
  { id: 'lluvia', label: 'Con lluvia' },
];

export const REPEATS: { id: Repeat; label: string }[] = [
  { id: 'semanal', label: 'Cada semana' },
  { id: 'quincenal', label: 'Cada 2 semanas' },
  { id: 'mensual', label: 'Cada mes' },
  { id: 'trimestral', label: 'Cada 3 meses' },
  { id: 'semestral', label: 'Cada 6 meses' },
  { id: 'anual', label: 'Cada año' },
];

const MONTHS: Partial<Record<Repeat, number>> = { mensual: 1, trimestral: 3, semestral: 6, anual: 12 };

/** Suma meses sin saltar de mes (31 ene + 1 mes = 28/29 feb). */
export function addMonths(from: string, n: number): string {
  const d = parseDate(from);
  const day = d.getDate();
  d.setDate(1);
  d.setMonth(d.getMonth() + n);
  const last = new Date(d.getFullYear(), d.getMonth() + 1, 0).getDate();
  d.setDate(Math.min(day, last));
  return isoDate(d);
}

export function nextDue(from: string, repeat: Repeat): string {
  const d = parseDate(from);
  if (repeat === 'semanal') d.setDate(d.getDate() + 7);
  else if (repeat === 'quincenal') d.setDate(d.getDate() + 14);
  else return addMonths(from, MONTHS[repeat] ?? 1);
  return isoDate(d);
}

/** Repeticiones largas (filtro del agua, revisiones…): la próxima fecha cuenta desde el día en que se hizo. */
export function isLongRepeat(r: Repeat | null): boolean {
  return r === 'trimestral' || r === 'semestral' || r === 'anual';
}

/**
 * Marcar como hecho. Si se repite, no se cierra: pasa a la próxima fecha y se apunta el día
 * en el historial. Las semanales/mensuales mantienen su calendario (contando desde hoy si estaba
 * atrasada, para no acumular); las largas cuentan siempre desde el día en que se hizo.
 */
export function complete(t: Todo, today: string, now: string): Todo {
  if (t.repeat && !t.done) {
    // Los pagos tienen fecha fija (el IBI vence cada año el mismo día), aunque se paguen antes o después.
    const base = t.list === 'pagos' && t.due ? t.due : isLongRepeat(t.repeat) ? today : t.due && t.due > today ? t.due : today;
    const log = [...(t.done_log ?? []).filter((d) => d !== today), today].sort();
    return { ...t, due: nextDue(base, t.repeat), done_at: now, done_log: log, updated_at: now };
  }
  return { ...t, done: !t.done, done_at: t.done ? null : now, updated_at: now };
}

export function dueLabel(due: string | null, today: string): { text: string; tone: 'late' | 'today' | 'soon' | 'later' } | null {
  if (!due) return null;
  const days = Math.round((parseDate(due).getTime() - parseDate(today).getTime()) / 864e5);
  if (days < 0) return { text: days === -1 ? 'Ayer' : `Hace ${-days} días`, tone: 'late' };
  if (days === 0) return { text: 'Hoy', tone: 'today' };
  if (days === 1) return { text: 'Mañana', tone: 'soon' };
  if (days < 7) {
    const w = parseDate(due).toLocaleDateString('es-ES', { weekday: 'long' });
    return { text: w.charAt(0).toUpperCase() + w.slice(1), tone: 'soon' };
  }
  return { text: parseDate(due).toLocaleDateString('es-ES', { day: 'numeric', month: 'short' }), tone: 'later' };
}

/** Pendientes primero por fecha (sin fecha al final, los más nuevos arriba). */
export function sortOpen(list: Todo[]): Todo[] {
  return [...list].sort((a, b) => {
    if (a.due && b.due) return a.due.localeCompare(b.due);
    if (a.due) return -1;
    if (b.due) return 1;
    return b.created_at.localeCompare(a.created_at);
  });
}

export function openOf(todos: Todo[], list: TodoList): Todo[] {
  return sortOpen(todos.filter((t) => t.list === list && !t.done));
}

/** Lo recurrente con fecha futura (p. ej. el filtro del agua recién cambiado) queda en espera: no cuenta como pendiente hasta su día. */
export function isWaiting(t: Todo, today = isoDate(new Date())): boolean {
  return !t.done && !!t.repeat && !!t.due && t.due > today && t.list !== 'pagos';
}

export function activeOf(todos: Todo[], list: TodoList, today = isoDate(new Date())): Todo[] {
  return openOf(todos, list).filter((t) => !isWaiting(t, today));
}

export function waitingOf(todos: Todo[], list: TodoList, today = isoDate(new Date())): Todo[] {
  return openOf(todos, list)
    .filter((t) => isWaiting(t, today))
    .sort((a, b) => (a.due ?? '').localeCompare(b.due ?? ''));
}

export function doneOf(todos: Todo[], list: TodoList): Todo[] {
  return todos.filter((t) => t.list === list && t.done).sort((a, b) => (b.done_at ?? '').localeCompare(a.done_at ?? ''));
}

/** Para Hoy: lo de Casa y Comprar que vence hoy o está atrasado. */
/** Lo que sale en Hoy: lo que toca hoy o está atrasado, y se queda ahí hasta marcarlo como hecho. */
export function dueToday(todos: Todo[], today = isoDate(new Date())): Todo[] {
  const soon = isoDate(new Date(parseDate(today).getTime() + PAY_NOTICE_DAYS * 864e5));
  return sortOpen(
    todos.filter(
      (t) =>
        !t.done &&
        t.list !== 'ideas' &&
        !(t.list === 'pagos' && t.autopay) &&
        ((t.due && t.due <= (t.list === 'pagos' ? soon : today)) || (t.repeat && !t.due)),
    ),
  );
}

export function lastDone(t: Todo): string | null {
  const log = t.done_log ?? [];
  return log.length ? log[log.length - 1] : null;
}

/** Corregir "la última vez que se hizo": recalcula la próxima fecha a partir de ese día. */
export function setLastDone(t: Todo, date: string, now: string): Todo {
  const log = [...(t.done_log ?? [])];
  if (log.length) log[log.length - 1] = date;
  else log.push(date);
  const sorted = [...new Set(log)].sort();
  return { ...t, done_log: sorted, due: t.repeat ? nextDue(date, t.repeat) : t.due, updated_at: now };
}

export function fmtDay(iso: string, withYear = false): string {
  return parseDate(iso).toLocaleDateString('es-ES', { day: 'numeric', month: 'short', ...(withYear ? { year: 'numeric' } : {}) });
}

// Congelador ------------------------------------------------------------------

/** Días que lleva congelado. */
export function frozenDays(it: FreezerItem, today: string): number {
  return Math.max(0, Math.round((parseDate(today).getTime() - parseDate(it.frozen_on).getTime()) / 864e5));
}

/** Aviso orientativo: a partir de 3 meses conviene gastarlo. */
export const FREEZER_WARN_DAYS = 90;

export function frozenLabel(it: FreezerItem, today: string): { text: string; old: boolean } {
  const d = frozenDays(it, today);
  const text =
    d === 0
      ? 'Congelado hoy'
      : d === 1
        ? 'Desde ayer'
        : d < 14
          ? `Hace ${d} días`
          : d < 60
            ? `Hace ${Math.round(d / 7)} semanas`
            : `Hace ${Math.round(d / 30)} meses`;
  return { text, old: d >= FREEZER_WARN_DAYS };
}

/** Lo más antiguo primero: es lo que hay que gastar antes. */
export function sortFreezer(items: FreezerItem[]): FreezerItem[] {
  return [...items].filter((i) => i.portions > 0).sort((a, b) => a.frozen_on.localeCompare(b.frozen_on) || a.name.localeCompare(b.name));
}

// Gastos anuales ------------------------------------------------------------------

/** Los pagos salen en Hoy desde una semana antes. */
export const PAY_NOTICE_DAYS = 7;

const PER_YEAR: Record<Repeat, number> = { semanal: 52, quincenal: 26, mensual: 12, trimestral: 4, semestral: 2, anual: 1 };

export function perYear(t: Todo): number {
  return (t.amount ?? 0) * (t.repeat ? PER_YEAR[t.repeat] : 1);
}

/** Fecha del cargo número n contando desde la primera. Parte siempre del día original: el 31 vuelve al 31 después de febrero. */
function chargeDate(from: string, repeat: Repeat, n: number): string {
  if (repeat === 'semanal' || repeat === 'quincenal') {
    const d = parseDate(from);
    d.setDate(d.getDate() + n * (repeat === 'semanal' ? 7 : 14));
    return isoDate(d);
  }
  return addMonths(from, n * (MONTHS[repeat] ?? 1));
}

/** Los domiciliados se cobran solos: su próxima fecha avanza sola cuando pasa. */
export function effectiveDue(t: Todo, today: string): string | null {
  if (!t.due || !t.autopay || !t.repeat) return t.due;
  let d = t.due;
  for (let i = 1; d < today && i < 600; i++) d = chargeDate(t.due, t.repeat, i);
  return d;
}

export function payments(todos: Todo[], today = isoDate(new Date())): Todo[] {
  return todos
    .filter((t) => t.list === 'pagos' && !t.done)
    .sort((a, b) => (effectiveDue(a, today) ?? '9999').localeCompare(effectiveDue(b, today) ?? '9999') || a.text.localeCompare(b.text, 'es'));
}

export function monthlyTotal(todos: Todo[]): number {
  return Math.round((annualTotal(todos) / 12) * 100) / 100;
}

export function annualTotal(todos: Todo[]): number {
  return (
    Math.round(
      payments(todos)
        .filter((t) => t.repeat && !(t.tags ?? []).includes('prueba'))
        .reduce((s, t) => s + perYear(t), 0) * 100,
    ) / 100
  );
}

/** Suscripciones: gastos fijos con la etiqueta "suscripcion". "prueba" = la fecha es el fin de la prueba gratis. */
export const SUB_TAG = 'suscripcion';
export const TRIAL_TAG = 'prueba';
export const SUB_PRESETS = [
  'Netflix',
  'Spotify',
  'Disney+',
  'HBO Max',
  'Prime Video',
  'YouTube Premium',
  'Apple TV+',
  'iCloud',
  'Google One',
  'DAZN',
  'Movistar Plus+',
  'Filmin',
];
export const SUB_USERS = ['Todos', 'Adri', 'Almu', 'Lorenzo'];

export const isSub = (t: Todo) => (t.tags ?? []).includes(SUB_TAG);
export const isTrial = (t: Todo) => (t.tags ?? []).includes(TRIAL_TAG);
export const SUB_PAYERS = ['Adri', 'Almu'];
export const subPayer = (t: Todo) => (t.tags ?? []).find((x) => x.startsWith('paga:'))?.slice(5) ?? null;

export function withSubPayer(t: Todo, who: string | null): Todo {
  const tags = (t.tags ?? []).filter((x) => !x.startsWith('paga:'));
  return { ...t, tags: who ? [...tags, 'paga:' + who] : tags };
}

export const subUser = (t: Todo) => (t.tags ?? []).find((x) => x.startsWith('uso:'))?.slice(4) ?? 'Todos';

export function withSubUser(t: Todo, who: string): Todo {
  const tags = (t.tags ?? []).filter((x) => !x.startsWith('uso:'));
  return { ...t, tags: who === 'Todos' ? tags : [...tags, 'uso:' + who] };
}

export function setTrial(t: Todo, on: boolean): Todo {
  const tags = (t.tags ?? []).filter((x) => x !== TRIAL_TAG);
  return on ? { ...t, tags: [...tags, TRIAL_TAG], autopay: false, notify: true } : { ...t, tags, autopay: true, notify: false };
}

/** Coste al mes de las suscripciones que ya se cobran (las que están en prueba no cuentan). */
export function subsMonthly(todos: Todo[]): number {
  return monthlyTotal(todos.filter((t) => isSub(t) && !isTrial(t)));
}

// Calendario de suscripciones ------------------------------------------------------

export interface Charge {
  todo: Todo;
  date: string;
  /** Ya cobrado: domiciliado con fecha pasada. */
  past: boolean;
  /** Fin de una prueba gratis: se enseña, pero no suma. */
  trial: boolean;
}

export function shiftMonth(month: string, n: number): string {
  return addMonths(`${month}-01`, n).slice(0, 7);
}

/** Cargos de suscripciones en un mes ("2026-12"). Solo desde la fecha apuntada: lo anterior no lo sabemos. */
export function chargesInMonth(todos: Todo[], month: string, today: string): Charge[] {
  const out: Charge[] = [];
  for (const t of todos) {
    if (t.list !== 'pagos' || t.done || !t.due || !isSub(t)) continue;
    const trial = isTrial(t);
    let d = t.due;
    for (let i = 1; d.slice(0, 7) <= month && i < 3000; i++) {
      if (d.slice(0, 7) === month) out.push({ todo: t, date: d, past: !!t.autopay && d < today, trial });
      if (!t.repeat || trial) break;
      d = chargeDate(t.due, t.repeat, i);
    }
  }
  return out.sort((a, b) => a.date.localeCompare(b.date) || a.todo.text.localeCompare(b.todo.text, 'es'));
}

/** Lo que falta por cobrarse de una lista de cargos. */
export function remaining(charges: Charge[]): number {
  return Math.round(charges.filter((c) => !c.past && !c.trial).reduce((s, c) => s + (c.todo.amount ?? 0), 0) * 100) / 100;
}

/** Semanas de un mes, de lunes a domingo; null = hueco de otro mes. */
export function monthGrid(month: string): (string | null)[] {
  const first = parseDate(`${month}-01`);
  const days = new Date(first.getFullYear(), first.getMonth() + 1, 0).getDate();
  const cells: (string | null)[] = Array.from({ length: (first.getDay() + 6) % 7 }, () => null);
  for (let i = 1; i <= days; i++) cells.push(`${month}-${String(i).padStart(2, '0')}`);
  while (cells.length % 7) cells.push(null);
  return cells;
}
