import type { Plan, PlanKind } from './types';
import { parseDate } from './menu';

export const PLAN_KINDS: { id: PlanKind; label: string; emoji: string }[] = [
  { id: 'parque', label: 'Parque', emoji: '🌳' },
  { id: 'actividad', label: 'Actividad', emoji: '🎨' },
  { id: 'excursion', label: 'Excursión', emoji: '🥾' },
  { id: 'comer', label: 'Comer fuera', emoji: '🍽️' },
  { id: 'casa', label: 'En casa', emoji: '🏠' },
];

export const PLAN_TAGS = [
  { id: 'sol', label: 'Buen tiempo' },
  { id: 'lluvia', label: 'Con lluvia' },
];

export type PlanFilter = 'todos' | 'favoritos' | 'sol' | 'lluvia' | PlanKind;

export function kindOf(k: PlanKind) {
  return PLAN_KINDS.find((x) => x.id === k) ?? PLAN_KINDS[1];
}

export function lastVisit(p: Plan): string | null {
  const log = p.done_log ?? [];
  return log.length ? [...log].sort()[log.length - 1] : null;
}

export function daysSince(date: string | null, today: string): number | null {
  if (!date) return null;
  return Math.round((parseDate(today).getTime() - parseDate(date).getTime()) / 864e5);
}

export function lastLabel(p: Plan, today: string): string {
  const n = daysSince(lastVisit(p), today);
  if (n == null) return 'Aún no habéis ido';
  if (n <= 0) return 'Hoy';
  if (n === 1) return 'Ayer';
  if (n < 14) return `Hace ${n} días`;
  if (n < 60) return `Hace ${Math.round(n / 7)} semanas`;
  if (n < 365) return `Hace ${Math.round(n / 30)} meses`;
  return 'Hace más de un año';
}

/** Con lluvia: lo de casa y lo marcado "con lluvia". Con buen tiempo: lo de fuera y lo marcado "buen tiempo". */
export function fitsWeather(p: Plan, w: 'sol' | 'lluvia'): boolean {
  if (p.tags.includes(w)) return true;
  return w === 'lluvia' ? p.kind === 'casa' : p.kind !== 'casa' && !p.tags.includes('lluvia');
}

export function filterPlans(plans: Plan[], f: PlanFilter): Plan[] {
  if (f === 'todos') return plans;
  if (f === 'favoritos') return plans.filter((p) => p.favorite);
  if (f === 'sol' || f === 'lluvia') return plans.filter((p) => fitsWeather(p, f));
  return plans.filter((p) => p.kind === f);
}

/** Favoritos primero, y dentro de cada grupo lo que hace más tiempo que no hacéis. */
export function sortPlans(plans: Plan[]): Plan[] {
  return [...plans].sort(
    (a, b) => Number(b.favorite) - Number(a.favorite) || (lastVisit(a) ?? '').localeCompare(lastVisit(b) ?? '') || a.name.localeCompare(b.name, 'es'),
  );
}

/**
 * Propuestas para el finde: lo que no habéis hecho en las últimas 2 semanas, puntuando
 * favoritos y lo que hace más tiempo que no hacéis. Siempre en el mismo orden, para que
 * "Otro" vaya pasando por la lista.
 */
export function suggestPlans(plans: Plan[], today: string, weather?: 'sol' | 'lluvia'): Plan[] {
  const pool = weather ? plans.filter((p) => fitsWeather(p, weather)) : plans;
  const score = (p: Plan) => {
    const d = daysSince(lastVisit(p), today);
    const age = d == null ? 120 : Math.min(d, 120);
    return age + (p.favorite ? 60 : 0);
  };
  const fresh = pool.filter((p) => (daysSince(lastVisit(p), today) ?? 99) >= 14);
  const list = fresh.length ? fresh : pool;
  return [...list].sort((a, b) => score(b) - score(a) || a.name.localeCompare(b.name, 'es'));
}

/** Viernes por la tarde, sábado y domingo. */
export function isWeekend(d = new Date()): boolean {
  const day = d.getDay();
  return day === 6 || day === 0 || (day === 5 && d.getHours() >= 14);
}

export function markDone(p: Plan, today: string, now: string): Plan {
  const log = [...new Set([...(p.done_log ?? []), today])].sort();
  return { ...p, done_log: log, updated_at: now };
}

export function undoDone(p: Plan, day: string, now: string): Plan {
  return { ...p, done_log: (p.done_log ?? []).filter((d) => d !== day), updated_at: now };
}

export function mapsUrl(p: Plan): string | null {
  if (p.lat != null && p.lng != null) return `https://www.google.com/maps/search/?api=1&query=${p.lat},${p.lng}`;
  if (p.place) return `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(p.place)}`;
  return null;
}
