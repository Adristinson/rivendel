import type { Todo } from './types';

/**
 * Pelis y series. Se guardan en la lista "ideas" de pendientes (ya no se usa para otra cosa)
 * con la etiqueta "ocio"; el resto de datos van en etiquetas:
 * "peli" | "serie", "viendo", "en:<plataforma>", "para:<quién>", "nota:<1-5>".
 */
export const OCIO_TAG = 'ocio';
export type OcioKind = 'peli' | 'serie';
export type OcioState = 'pendiente' | 'viendo' | 'vista';

export const PLATFORMS = ['Netflix', 'Prime Video', 'Disney+', 'HBO Max', 'Movistar Plus+', 'Filmin', 'Apple TV+', 'SkyShowtime', 'Cine'];
export const FOR_WHO = ['Todos', 'Adri', 'Almu', 'Lorenzo'];

export const isOcio = (t: Todo) => t.list === 'ideas' && (t.tags ?? []).includes(OCIO_TAG);
export const kindOf = (t: Todo): OcioKind => ((t.tags ?? []).includes('serie') ? 'serie' : 'peli');
export const stateOf = (t: Todo): OcioState => (t.done ? 'vista' : (t.tags ?? []).includes('viendo') ? 'viendo' : 'pendiente');

const tagValue = (t: Todo, key: string) => (t.tags ?? []).find((x) => x.startsWith(key + ':'))?.slice(key.length + 1) ?? null;
export const platformOf = (t: Todo) => tagValue(t, 'en');
export const forWho = (t: Todo) => tagValue(t, 'para') ?? 'Todos';
export const ratingOf = (t: Todo) => {
  const v = Number(tagValue(t, 'nota'));
  return v >= 1 && v <= 5 ? v : null;
};

function setTag(t: Todo, key: string, value: string | null): Todo {
  const tags = (t.tags ?? []).filter((x) => !x.startsWith(key + ':'));
  return { ...t, tags: value ? [...tags, `${key}:${value}`] : tags };
}

export const withPlatform = (t: Todo, p: string | null) => setTag(t, 'en', p);
export const withFor = (t: Todo, who: string) => setTag(t, 'para', who === 'Todos' ? null : who);
export const withRating = (t: Todo, n: number | null) => setTag(t, 'nota', n ? String(n) : null);

export function withKind(t: Todo, k: OcioKind): Todo {
  const tags = (t.tags ?? []).filter((x) => x !== 'peli' && x !== 'serie' && (k === 'serie' || x !== 'viendo'));
  return { ...t, tags: [...tags, k] };
}

export function withState(t: Todo, s: OcioState, now: string): Todo {
  const tags = (t.tags ?? []).filter((x) => x !== 'viendo');
  if (s === 'vista') return { ...t, tags, done: true, done_at: t.done_at ?? now, updated_at: now };
  return { ...t, tags: s === 'viendo' ? [...tags, 'viendo'] : tags, done: false, done_at: null, updated_at: now };
}

/** Viendo primero, luego pendientes (lo último apuntado arriba); las vistas, por fecha en que se vieron. */
export function sortOcio(list: Todo[]): Todo[] {
  const rank = (t: Todo) => ({ viendo: 0, pendiente: 1, vista: 2 })[stateOf(t)];
  return [...list].sort(
    (a, b) =>
      rank(a) - rank(b) ||
      (rank(a) === 2 ? (b.done_at ?? '').localeCompare(a.done_at ?? '') : (b.created_at ?? '').localeCompare(a.created_at ?? '')) ||
      a.text.localeCompare(b.text, 'es'),
  );
}
