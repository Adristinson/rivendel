import { useState, type FormEvent, type ReactNode } from 'react';
import type { Store, StoreState } from '../lib/store';
import type { Ctx } from '../lib/logic';
import type { Todo } from '../lib/types';
import {
  FOR_WHO,
  forWho,
  isOcio,
  kindOf,
  OCIO_TAG,
  PLATFORMS,
  platformOf,
  ratingOf,
  sortOcio,
  stateOf,
  withFor,
  withKind,
  withPlatform,
  withRating,
  withState,
  type OcioKind,
  type OcioState,
} from '../lib/ocio';
import { fmtDay } from '../lib/todos';
import { Plus } from '../icons';
import { Sheet } from './Comida';

type View = 'pendientes' | 'vistas';
type KindFilter = 'todo' | OcioKind;

const chipStyle = (on: boolean) =>
  on ? { background: 'var(--brand)', color: '#fff' } : { background: 'var(--card)', color: 'var(--ink)', border: '1px solid var(--line)' };

export function Ocio({ store, state, ctx, header }: { store: Store; state: StoreState; ctx: Ctx; header: ReactNode }) {
  const [view, setView] = useState<View>('pendientes');
  const [kind, setKind] = useState<KindFilter>('todo');
  const [text, setText] = useState('');
  const [editing, setEditing] = useState<Todo | null>(null);
  const [toast, setToast] = useState<{ text: string; undo: () => void } | null>(null);

  const all = state.data.todos.filter(isOcio);
  const byKind = all.filter((t) => kind === 'todo' || kindOf(t) === kind);
  const pending = sortOcio(byKind.filter((t) => stateOf(t) !== 'vista'));
  const seen = sortOcio(byKind.filter((t) => stateOf(t) === 'vista'));
  const list = view === 'pendientes' ? pending : seen;

  const save = (t: Todo) => store.dispatch([{ kind: 'upsertRow', table: 'todos', row: { ...t, updated_at: ctx.now() } }]);

  function newItem(title: string): Todo {
    const now = ctx.now();
    return {
      id: ctx.newId(),
      household_id: ctx.householdId,
      list: 'ideas',
      text: title.charAt(0).toUpperCase() + title.slice(1),
      note: null,
      due: null,
      repeat: null,
      tags: [OCIO_TAG, kind === 'serie' ? 'serie' : 'peli'],
      done: view === 'vistas',
      done_at: view === 'vistas' ? now : null,
      done_log: [],
      created_by: ctx.by,
      created_at: now,
      updated_at: now,
    };
  }

  function add(e: FormEvent) {
    e.preventDefault();
    const t = text.trim();
    if (!t) return;
    setText('');
    setEditing(newItem(t));
  }

  function markSeen(t: Todo) {
    save(withState(t, 'vista', ctx.now()));
    setToast({ text: `${t.text}: vista`, undo: () => save(t) });
  }

  const row = (t: Todo) => {
    const k = kindOf(t);
    const s = stateOf(t);
    const r = ratingOf(t);
    const who = forWho(t);
    const meta = [
      k === 'serie' ? 'Serie' : 'Peli',
      s === 'viendo' ? 'viendo' : null,
      platformOf(t),
      who !== 'Todos' ? `para ${who}` : null,
      s === 'vista' && t.done_at ? `vista ${fmtDay(t.done_at.slice(0, 10))}` : t.created_by ? `la apuntó ${t.created_by}` : null,
      t.note,
    ].filter(Boolean);
    return (
      <li key={t.id}>
        <div className="row">
          <button className="row-main" onClick={() => setEditing(t)} aria-label={`Ver ${t.text}`}>
            <span className="ledger-icon" aria-hidden>
              {k === 'serie' ? '📺' : '🎬'}
            </span>
            <span className="row-text">
              <span className="row-name">{t.text}</span>
              <span className="row-meta">{meta.join(' · ')}</span>
            </span>
          </button>
          {s === 'vista' ? (
            r && (
              <span style={{ color: 'var(--sun)', marginRight: 12, whiteSpace: 'nowrap' }} aria-label={`${r} de 5`}>
                {'★'.repeat(r)}
              </span>
            )
          ) : (
            <button className="secondary" style={{ height: 36, padding: '0 12px', width: 'auto', marginRight: 8 }} onClick={() => markSeen(t)}>
              {k === 'serie' ? 'Terminada' : 'Vista'}
            </button>
          )}
        </div>
      </li>
    );
  };

  return (
    <div className="screen">
      <header className="band">
        {header}
        <form className="add" onSubmit={add}>
          <input aria-label="Añadir peli o serie" placeholder="Peli o serie…" value={text} onChange={(e) => setText(e.target.value)} enterKeyHint="done" />
          <button className="add-btn" aria-label="Añadir" disabled={!text.trim()}>
            <Plus />
          </button>
        </form>
      </header>

      <div className="scroll">
        <div className="chips">
          <button className="chip" aria-pressed={view === 'pendientes'} style={chipStyle(view === 'pendientes')} onClick={() => setView('pendientes')}>
            Por ver{pending.length ? ` · ${pending.length}` : ''}
          </button>
          <button className="chip" aria-pressed={view === 'vistas'} style={chipStyle(view === 'vistas')} onClick={() => setView('vistas')}>
            Vistas{seen.length ? ` · ${seen.length}` : ''}
          </button>
          <span style={{ width: 8 }} />
          {(
            [
              ['todo', 'Todo'],
              ['peli', 'Pelis'],
              ['serie', 'Series'],
            ] as const
          ).map(([id, label]) => (
            <button key={id} className="chip" aria-pressed={kind === id} style={chipStyle(kind === id)} onClick={() => setKind(id)}>
              {label}
            </button>
          ))}
        </div>

        {all.length === 0 ? (
          <div className="empty">
            <strong>Sin pelis ni series</strong>
            Apuntad lo que queréis ver y lo que ya habéis visto, con la plataforma y una nota. Las series que estáis siguiendo salen arriba.
          </div>
        ) : list.length === 0 ? (
          <div className="empty">
            <strong>{view === 'pendientes' ? 'Nada por ver' : 'Nada visto todavía'}</strong>
            {view === 'pendientes' ? 'Apunta la próxima arriba.' : 'Al marcar algo como visto aparece aquí, con la fecha.'}
          </div>
        ) : (
          <ul className="card">{list.map(row)}</ul>
        )}
        <p className="small">Esto se guarda, no cuenta como pendiente.</p>
      </div>

      {editing && (
        <OcioSheet
          key={editing.id}
          item={editing}
          isNew={!all.some((x) => x.id === editing.id)}
          close={() => setEditing(null)}
          save={(t) => {
            save(t);
            setEditing(null);
          }}
          remove={() => {
            const t = editing;
            store.dispatch([{ kind: 'deleteRows', table: 'todos', match: { id: t.id } }]);
            setEditing(null);
            setToast({ text: `${t.text}: borrada`, undo: () => save(t) });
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

function OcioSheet({ item, isNew, close, save, remove }: { item: Todo; isNew: boolean; close: () => void; save: (t: Todo) => void; remove: () => void }) {
  const [t, setT] = useState<Todo>(item);
  const k = kindOf(t);
  const s = stateOf(t);
  const r = ratingOf(t);
  const plat = platformOf(t);
  const now = () => new Date().toISOString();
  const states: { id: OcioState; label: string }[] = [
    { id: 'pendiente', label: 'Por ver' },
    ...(k === 'serie' ? [{ id: 'viendo' as const, label: 'Viendo' }] : []),
    { id: 'vista', label: k === 'serie' ? 'Terminada' : 'Vista' },
  ];

  return (
    <Sheet title={isNew ? 'Nueva peli o serie' : t.text || 'Peli o serie'} close={close}>
      <div className="form">
        <label>
          Título
          <input value={t.text} onChange={(e) => setT({ ...t, text: e.target.value })} />
        </label>
        <div className="seg" style={{ gridTemplateColumns: 'repeat(2, 1fr)' }}>
          {(['peli', 'serie'] as const).map((x) => (
            <button key={x} aria-pressed={k === x} onClick={() => setT(withKind(t, x))}>
              {x === 'peli' ? '🎬 Peli' : '📺 Serie'}
            </button>
          ))}
        </div>

        <div className="label">Estado</div>
        <div className="seg" style={{ gridTemplateColumns: `repeat(${states.length}, 1fr)` }}>
          {states.map((x) => (
            <button key={x.id} aria-pressed={s === x.id} onClick={() => setT(withState(t, x.id, now()))}>
              {x.label}
            </button>
          ))}
        </div>

        {s === 'vista' && (
          <>
            <div className="label">Nota</div>
            <div style={{ display: 'flex', gap: 6 }}>
              {[1, 2, 3, 4, 5].map((n) => (
                <button
                  key={n}
                  aria-label={`${n} de 5`}
                  aria-pressed={r != null && n <= r}
                  onClick={() => setT(withRating(t, r === n ? null : n))}
                  style={{ fontSize: 30, background: 'none', border: 0, padding: '0 2px', color: r != null && n <= r ? 'var(--sun)' : 'var(--line)' }}
                >
                  ★
                </button>
              ))}
            </div>
          </>
        )}

        <div className="label">Dónde</div>
        <div className="chips" style={{ margin: 0, flexWrap: 'wrap' }}>
          {PLATFORMS.map((p) => (
            <button
              key={p}
              className="chip"
              aria-pressed={plat === p}
              style={chipStyle(plat === p)}
              onClick={() => setT(withPlatform(t, plat === p ? null : p))}
            >
              {p}
            </button>
          ))}
        </div>

        <div className="label">Para</div>
        <div className="seg" style={{ gridTemplateColumns: `repeat(${FOR_WHO.length}, 1fr)` }}>
          {FOR_WHO.map((w) => (
            <button key={w} aria-pressed={forWho(t) === w} onClick={() => setT(withFor(t, w))}>
              {w}
            </button>
          ))}
        </div>

        <label>
          Nota
          <input
            value={t.note ?? ''}
            placeholder={k === 'serie' ? 'Por qué temporada vais, quién la recomendó…' : 'Quién la recomendó, de qué va…'}
            onChange={(e) => setT({ ...t, note: e.target.value || null })}
          />
        </label>

        <button className="primary" disabled={!t.text.trim()} onClick={() => save({ ...t, text: t.text.trim() })}>
          Guardar
        </button>
        {!isNew && (
          <button className="link-btn" style={{ color: '#B3261E' }} onClick={remove}>
            Borrar
          </button>
        )}
      </div>
    </Sheet>
  );
}
