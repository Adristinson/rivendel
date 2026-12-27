import { useRef, useState } from 'react';
import type { Todo } from '../lib/types';
import { fmtEuro } from '../lib/accounts';
import { parseDate } from '../lib/menu';
import { chargesInMonth, type Charge, fmtDay, isSub, monthGrid, remaining, shiftMonth, subPayer, subsMonthly } from '../lib/todos';
import { TONES } from '../lib/palette';
import { Back, Chevron } from '../icons';

const WEEKDAYS = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
const COLORS = [TONES.red, TONES.green, TONES.blue, TONES.purple, TONES.amber, TONES.teal, TONES.pink, TONES.sea];
const monthName = (month: string) => parseDate(`${month}-01`).toLocaleDateString('es-ES', { month: 'long' });
const longDay = (iso: string) => parseDate(iso).toLocaleDateString('es-ES', { day: 'numeric', month: 'long' });

function Badge({ todo, color, small }: { todo: Todo; color: string; small?: boolean }) {
  return (
    <span className={`sub-badge${small ? ' small-badge' : ''}`} style={{ background: color }} aria-hidden>
      {todo.text.trim().charAt(0).toUpperCase() || '·'}
    </span>
  );
}

export function SubsCalendar({
  todos,
  today,
  tabs,
  edit,
  add,
}: {
  todos: Todo[];
  today: string;
  tabs: React.ReactNode;
  edit: (t: Todo) => void;
  add: (due: string | null) => void;
}) {
  const thisMonth = today.slice(0, 7);
  const [month, setMonth] = useState(thisMonth);
  const [flip, setFlip] = useState<{ from: string; dir: 1 | -1 } | null>(null);
  const [day, setDay] = useState<string | null>(null);
  const touch = useRef<{ x: number; y: number } | null>(null);

  const subs = todos.filter((t) => t.list === 'pagos' && !t.done && isSub(t));
  const order = [...subs].sort((a, b) => a.created_at.localeCompare(b.created_at) || a.id.localeCompare(b.id));
  const colorOf = (t: Todo) => COLORS[Math.max(0, order.findIndex((x) => x.id === t.id)) % COLORS.length].fg;
  const charges = chargesInMonth(todos, month, today);
  const left = remaining(charges);
  const undated = subs.filter((t) => !t.due);
  const perMonth = subsMonthly(todos);
  const shown = day ? charges.filter((c) => c.date === day) : charges;

  function go(dir: 1 | -1) {
    if (dir === -1 && month <= thisMonth) return;
    setFlip({ from: month, dir });
    setMonth(shiftMonth(month, dir));
    setDay(null);
  }

  const page = (m: string, live: boolean) => {
    const list = m === month ? charges : chargesInMonth(todos, m, today);
    return (
      <>
        <div className="cal-head">
          <h2>
            {monthName(m)} <span>{m.slice(0, 4)}</span>
          </h2>
          <button className="cal-nav" onClick={() => go(-1)} disabled={m <= thisMonth} aria-label="Mes anterior" tabIndex={live ? 0 : -1}>
            <Back size={18} />
          </button>
          <button className="cal-nav" onClick={() => go(1)} aria-label="Mes siguiente" tabIndex={live ? 0 : -1}>
            <Chevron size={18} />
          </button>
        </div>
        <div className="cal-grid">
          {WEEKDAYS.map((w) => (
            <span key={w} className="cal-wd">
              {w}
            </span>
          ))}
          {monthGrid(m).map((d, i) => {
            if (!d) return <span key={i} />;
            const cs = list.filter((c) => c.date === d);
            const names = cs.map((c) => c.todo.text).join(', ');
            return (
              <button
                key={i}
                className={`cal-day${d < today ? ' past' : ''}${d === today ? ' is-today' : ''}`}
                aria-pressed={live && day === d}
                aria-current={d === today ? 'date' : undefined}
                aria-label={`${longDay(d)}${names ? `: ${names}` : ''}`}
                tabIndex={live ? 0 : -1}
                onClick={() => setDay(day === d ? null : d)}
              >
                <span className="cal-num">{Number(d.slice(8))}</span>
                <span className="cal-marks">
                  {cs.slice(0, cs.length > 2 ? 1 : 2).map((c) => (
                    <Badge key={c.todo.id} todo={c.todo} color={colorOf(c.todo)} small />
                  ))}
                  {cs.length > 2 && <span className="cal-more">+{cs.length - 1}</span>}
                </span>
              </button>
            );
          })}
        </div>
      </>
    );
  };

  const row = (t: Todo, c: Charge | null) => {
    const payer = subPayer(t);
    const meta = [
      c ? (c.trial ? `Fin de la prueba gratis · ${fmtDay(c.date)}` : fmtDay(c.date)) : 'Toca para poner la fecha',
      c?.past ? 'cobrado' : c && !c.trial && c.date < today ? 'sin pagar' : null,
      payer ? `paga ${payer}` : null,
    ].filter(Boolean);
    return (
      <li key={t.id + (c?.date ?? '')} className={c?.past ? 'charge-past' : undefined}>
        <button className="row-main" onClick={() => edit(t)} aria-label={`Editar ${t.text}`}>
          <Badge todo={t} color={colorOf(t)} />
          <span className="row-text">
            <span className="row-name">{t.text}</span>
            <span className="row-meta">{meta.join(' · ')}</span>
          </span>
          <span style={{ fontWeight: 700, paddingRight: 8 }}>{t.amount != null ? fmtEuro(t.amount) : '—'}</span>
        </button>
      </li>
    );
  };

  return (
    <>
      <header className="band">
        <div>
          <div className="band-kicker">{month === thisMonth ? `Queda por cobrar en ${monthName(month)}` : `Se cobrará en ${monthName(month)}`}</div>
          <h1 aria-live="polite">{fmtEuro(left)}</h1>
          {perMonth > 0 && <div className="subs-average">Media: {fmtEuro(perMonth)} al mes</div>}
        </div>
        {tabs}
        <button className="add-big" onClick={() => add(day && day >= today ? day : null)}>
          + Suscripción{day && day >= today ? ` el ${fmtDay(day)}` : ''}
        </button>
      </header>
      <div className="scroll">
        <div
          className="cal"
          onTouchStart={(e) => {
            touch.current = { x: e.touches[0].clientX, y: e.touches[0].clientY };
          }}
          onTouchEnd={(e) => {
            if (!touch.current) return;
            const dx = e.changedTouches[0].clientX - touch.current.x;
            const dy = e.changedTouches[0].clientY - touch.current.y;
            touch.current = null;
            if (Math.abs(dx) > 50 && Math.abs(dx) > Math.abs(dy) * 1.5) go(dx < 0 ? 1 : -1);
          }}
        >
          <div className="cal-rings" aria-hidden>
            {WEEKDAYS.map((w) => (
              <i key={w} />
            ))}
          </div>
          {/* Al avanzar se levanta la hoja vieja; al volver cae encima la nueva. */}
          {flip?.dir === 1 && (
            <div key={`out-${flip.from}`} className="cal-page cal-over cal-up" aria-hidden onAnimationEnd={() => setFlip(null)}>
              {page(flip.from, false)}
            </div>
          )}
          {flip?.dir === -1 && (
            <div className="cal-page cal-over cal-under" aria-hidden>
              {page(flip.from, false)}
            </div>
          )}
          <div
            key={month}
            className={`cal-page${flip?.dir === -1 ? ' cal-down' : ''}`}
            onAnimationEnd={() => {
              if (flip?.dir === -1) setFlip(null);
            }}
          >
            {page(month, true)}
          </div>
        </div>

        {subs.length === 0 ? (
          <div className="empty">
            <strong>Sin suscripciones todavía</strong>
            Añade la primera con su importe y la fecha del próximo cargo, y aparecerá en el calendario.
          </div>
        ) : (
          <section className="group">
            <div className="section-head">
              <span className="small" style={{ fontWeight: 700 }}>
                {day ? longDay(day) : `Cargos de ${monthName(month)}`}
              </span>
              {day && (
                <button className="link-btn" onClick={() => setDay(null)}>
                  Ver todo el mes
                </button>
              )}
            </div>
            {shown.length > 0 ? (
              <ul className="card">{shown.map((c) => row(c.todo, c))}</ul>
            ) : (
              <p className="note">{day ? 'Ningún cargo este día.' : 'Ningún cargo este mes.'}</p>
            )}
          </section>
        )}

        {undated.length > 0 && (
          <section className="group">
            <span className="small" style={{ fontWeight: 700 }}>
              Sin fecha: no salen en el calendario
            </span>
            <ul className="card">{undated.map((t) => row(t, null))}</ul>
          </section>
        )}
      </div>
    </>
  );
}
