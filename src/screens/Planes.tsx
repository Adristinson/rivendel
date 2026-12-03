import { useState, type FormEvent } from 'react';
import type { Store, StoreState } from '../lib/store';
import type { Ctx } from '../lib/logic';
import type { Plan, PlanKind } from '../lib/types';
import { filterPlans, kindOf, lastLabel, lastVisit, mapsUrl, markDone, PLAN_KINDS, PLAN_TAGS, sortPlans, undoDone, type PlanFilter } from '../lib/plans';
import { searchPlaces, type GeoResult } from '../lib/places';
import { fmtDay } from '../lib/todos';
import { isoDate } from '../lib/menu';
import { Plus } from '../icons';
import { Sheet } from './Comida';

const FILTERS: { id: PlanFilter; label: string }[] = [
  { id: 'todos', label: 'Todos' },
  { id: 'favoritos', label: '★ Favoritos' },
  { id: 'sol', label: '☀️ Buen tiempo' },
  { id: 'lluvia', label: '🌧️ Con lluvia' },
  ...PLAN_KINDS.map((k) => ({ id: k.id as PlanFilter, label: `${k.emoji} ${k.label}` })),
];

export function newPlan(ctx: Ctx, name: string, kind: PlanKind = 'parque'): Plan {
  const now = ctx.now();
  return {
    id: ctx.newId(),
    household_id: ctx.householdId,
    name,
    kind,
    tags: [],
    place: null,
    lat: null,
    lng: null,
    note: null,
    favorite: false,
    done_log: [],
    created_by: ctx.by,
    created_at: now,
    updated_at: now,
  };
}

export function Planes({ store, state, ctx, tabs }: { store: Store; state: StoreState; ctx: Ctx; tabs: React.ReactNode }) {
  const today = isoDate(new Date());
  const [filter, setFilter] = useState<PlanFilter>('todos');
  const [text, setText] = useState('');
  const [editing, setEditing] = useState<Plan | null>(null);
  const [toast, setToast] = useState<{ text: string; undo: () => void } | null>(null);
  const all = state.data.plans;
  const list = sortPlans(filterPlans(all, filter));

  const save = (p: Plan) => store.dispatch([{ kind: 'upsertRow', table: 'plans', row: { ...p, updated_at: ctx.now() } }]);

  function add(e: FormEvent) {
    e.preventDefault();
    const name = text.trim();
    if (!name) return;
    const kind = PLAN_KINDS.some((k) => k.id === filter) ? (filter as PlanKind) : 'parque';
    const p = newPlan(ctx, name, kind);
    if (filter === 'favoritos') p.favorite = true;
    if (filter === 'sol' || filter === 'lluvia') p.tags = [filter];
    setText('');
    setEditing(p);
  }

  function went(p: Plan) {
    const before = p;
    save(markDone(p, today, ctx.now()));
    setToast({ text: `${p.name}: apuntado hoy`, undo: () => save(undoDone(before, today, ctx.now())) });
  }

  return (
    <div className="screen">
      <header className="band">
        <div className="band-kicker">Planes con Lorenzo</div>
        <h1 style={{ fontSize: 26 }}>¿Qué hacemos?</h1>
        {tabs}
        <form className="add" onSubmit={add}>
          <input
            aria-label="Nuevo plan"
            placeholder="Nuevo plan: parque, museo, granja…"
            value={text}
            onChange={(e) => setText(e.target.value)}
            enterKeyHint="done"
          />
          <button className="add-btn" aria-label="Añadir" disabled={!text.trim()}>
            <Plus />
          </button>
        </form>
      </header>

      <div className="scroll">
        {all.length > 0 && (
          <div className="chips">
            {FILTERS.map((f) => (
              <button
                key={f.id}
                className="chip"
                aria-pressed={filter === f.id}
                style={
                  filter === f.id
                    ? { background: 'var(--brand)', color: '#fff' }
                    : { background: 'var(--card)', color: 'var(--ink)', border: '1px solid var(--line)' }
                }
                onClick={() => setFilter(filter === f.id ? 'todos' : f.id)}
              >
                {f.label}
              </button>
            ))}
          </div>
        )}
        {all.length === 0 ? (
          <div className="empty">
            <strong>Aún no hay planes</strong>
            Apunta parques, actividades, excursiones y sitios para comer con Lorenzo. Cuando vayáis, tocad «Hoy» y se guarda la fecha. El fin de semana, Hoy os
            propone uno.
          </div>
        ) : list.length === 0 ? (
          <div className="empty">
            <strong>Nada con este filtro</strong>
            Prueba con otro o añade un plan nuevo.
          </div>
        ) : (
          <ul className="card">
            {list.map((p) => {
              const k = kindOf(p.kind);
              const meta = [k.label, p.place, lastLabel(p, today)].filter(Boolean).join(' · ');
              const doneToday = lastVisit(p) === today;
              return (
                <li key={p.id}>
                  <div className="row">
                    <button className="row-main" onClick={() => setEditing(p)} aria-label={`Ver ${p.name}`}>
                      <span className="ledger-icon" aria-hidden>
                        {k.emoji}
                      </span>
                      <span className="row-text">
                        <span className="row-name">
                          {p.favorite && <span style={{ color: 'var(--sun)' }}>★ </span>}
                          {p.name}
                        </span>
                        <span className="row-meta">{meta}</span>
                      </span>
                    </button>
                    {!doneToday && (
                      <button
                        className="secondary"
                        style={{ height: 36, padding: '0 12px', width: 'auto', marginRight: 8 }}
                        onClick={() => went(p)}
                        aria-label={`Hemos ido hoy: ${p.name}`}
                      >
                        Hoy
                      </button>
                    )}
                  </div>
                </li>
              );
            })}
          </ul>
        )}
        {all.length > 0 && <p className="small">Favoritos arriba y, después, lo que hace más tiempo que no hacéis.</p>}
      </div>

      {editing && (
        <PlanSheet
          key={editing.id}
          plan={editing}
          isNew={!all.some((x) => x.id === editing.id)}
          today={today}
          close={() => setEditing(null)}
          save={(p) => {
            save(p);
            setEditing(null);
          }}
          remove={() => {
            const p = editing;
            store.dispatch([{ kind: 'deleteRows', table: 'plans', match: { id: p.id } }]);
            setEditing(null);
            setToast({ text: `${p.name}: borrado`, undo: () => save(p) });
          }}
        />
      )}

      {toast && (
        <div className="toast" role="status">
          {toast.text}
          <button
            onClick={() => {
              toast.undo();
              setToast(null);
            }}
          >
            Deshacer
          </button>
        </div>
      )}
    </div>
  );
}

function PlanSheet({
  plan,
  isNew,
  today,
  close,
  save,
  remove,
}: {
  plan: Plan;
  isNew: boolean;
  today: string;
  close: () => void;
  save: (p: Plan) => void;
  remove: () => void;
}) {
  const [p, setP] = useState<Plan>(plan);
  const [q, setQ] = useState('');
  const [results, setResults] = useState<GeoResult[] | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [day, setDay] = useState(today);
  const log = [...(p.done_log ?? [])].sort().reverse();
  const url = mapsUrl(p);

  async function search(e?: FormEvent) {
    e?.preventDefault();
    if (!q.trim()) return;
    setBusy(true);
    setError(null);
    try {
      const r = await searchPlaces(q.trim());
      setResults(r);
      if (r.length === 0) setError('No lo encuentro. Prueba con el nombre y la ciudad.');
    } catch {
      setError('No se pudo buscar. ¿Hay conexión?');
    } finally {
      setBusy(false);
    }
  }

  const toggleTag = (t: string) => setP({ ...p, tags: p.tags.includes(t) ? p.tags.filter((x) => x !== t) : [...p.tags, t] });

  return (
    <Sheet title={isNew ? 'Nuevo plan' : p.name || 'Plan'} close={close}>
      <div className="form">
        <label>
          Qué es
          <input value={p.name} placeholder="Parque del Oeste, granja escuela…" onChange={(e) => setP({ ...p, name: e.target.value })} />
        </label>
        <div className="label">Tipo</div>
        <div className="seg" style={{ gridTemplateColumns: 'repeat(3, 1fr)' }}>
          {PLAN_KINDS.map((k) => (
            <button key={k.id} aria-pressed={p.kind === k.id} onClick={() => setP({ ...p, kind: k.id })}>
              {k.emoji} {k.label}
            </button>
          ))}
        </div>
        <div className="label">Cuándo encaja</div>
        <div className="seg" style={{ gridTemplateColumns: 'repeat(2, 1fr)' }}>
          {PLAN_TAGS.map((t) => (
            <button key={t.id} aria-pressed={p.tags.includes(t.id)} onClick={() => toggleTag(t.id)}>
              {t.id === 'sol' ? '☀️' : '🌧️'} {t.label}
            </button>
          ))}
        </div>

        <div className="label">Dónde</div>
        {p.place ? (
          <div className="row" style={{ border: '1px solid var(--line)', borderRadius: 12, background: 'var(--card)' }}>
            <span className="row-text" style={{ padding: '10px 12px', flex: 1 }}>
              <span className="row-name">{p.place}</span>
              {url && (
                <a className="small" href={url} target="_blank" rel="noreferrer">
                  Cómo llegar
                </a>
              )}
            </span>
            <button className="link-btn" style={{ marginRight: 10 }} onClick={() => setP({ ...p, place: null, lat: null, lng: null })}>
              Quitar
            </button>
          </div>
        ) : (
          <>
            <div className="add" style={{ margin: 0 }}>
              <input
                aria-label="Buscar sitio"
                placeholder="Buscar el sitio o escribir la zona…"
                value={q}
                onChange={(e) => setQ(e.target.value)}
                onKeyDown={(e) => e.key === 'Enter' && void search()}
              />
              <button type="button" className="add-btn" disabled={!q.trim() || busy} aria-label="Buscar" onClick={() => void search()}>
                {busy ? '…' : '🔍'}
              </button>
            </div>
            {error && <p className="note">{error}</p>}
            {results && results.length > 0 && (
              <ul className="menu-list">
                {results.map((r, i) => (
                  <li key={i}>
                    <button onClick={() => setP({ ...p, place: [r.name, r.detail?.split(',')[0]].filter(Boolean).join(', '), lat: r.lat, lng: r.lng })}>
                      <span style={{ flex: 1 }}>
                        {r.name}
                        {r.detail && <div className="sub">{r.detail}</div>}
                      </span>
                    </button>
                  </li>
                ))}
              </ul>
            )}
            {q.trim() && (
              <button className="link-btn" style={{ alignSelf: 'flex-start' }} onClick={() => setP({ ...p, place: q.trim(), lat: null, lng: null })}>
                Guardar «{q.trim()}» sin buscar
              </button>
            )}
          </>
        )}

        <label>
          Nota
          <input value={p.note ?? ''} placeholder="Horario, precio, si hay que reservar…" onChange={(e) => setP({ ...p, note: e.target.value || null })} />
        </label>
        <button type="button" className="toggle-row" role="switch" aria-checked={p.favorite} onClick={() => setP({ ...p, favorite: !p.favorite })}>
          <span style={{ flex: 1, textAlign: 'left' }}>★ Le encanta a Lorenzo</span>
          <span className={`switch${p.favorite ? ' on' : ''}`} aria-hidden />
        </button>

        <div className="label">Veces que habéis ido</div>
        <div style={{ display: 'flex', gap: 8 }}>
          <input type="date" aria-label="Día" value={day} max={today} onChange={(e) => setDay(e.target.value || today)} style={{ flex: 1 }} />
          <button className="secondary" style={{ width: 'auto', padding: '0 14px' }} onClick={() => setP(markDone(p, day, new Date().toISOString()))}>
            Apuntar
          </button>
        </div>
        {log.length > 0 ? (
          <p className="small">
            {log.map((d, i) => (
              <span key={d}>
                {i > 0 && ' · '}
                {fmtDay(d, d.slice(0, 4) !== today.slice(0, 4))}{' '}
                <button
                  className="link-btn"
                  style={{ padding: 0, height: 'auto', fontSize: 'inherit' }}
                  aria-label={`Quitar ${d}`}
                  onClick={() => setP(undoDone(p, d, new Date().toISOString()))}
                >
                  ✕
                </button>
              </span>
            ))}
          </p>
        ) : (
          <p className="small">Todavía ninguna.</p>
        )}

        <button className="primary" disabled={!p.name.trim()} onClick={() => save({ ...p, name: p.name.trim() })}>
          Guardar
        </button>
        {!isNew && (
          <button className="link-btn" style={{ color: '#B3261E' }} onClick={remove}>
            Borrar este plan
          </button>
        )}
      </div>
    </Sheet>
  );
}
