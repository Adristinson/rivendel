import { useState } from 'react';
import type { Store, StoreState } from '../lib/store';
import type { Meal } from '../lib/types';
import type { Ctx } from '../lib/logic';
import { groupPending } from '../lib/logic';
import { proposeTodayOps, todayMenu } from './Comida';
import { Chevron } from '../icons';
import { balance, fmtEuro, otherMember } from '../lib/accounts';
import { complete, dueLabel, dueToday } from '../lib/todos';
import { isoDate, takeOutOps, thawReminders } from '../lib/menu';
import { soonTrip, tripProgress, tripWhen } from '../lib/trips';
import { Check, Gear } from '../icons';

function saludo() {
  const h = new Date().getHours();
  if (h < 14) return 'Buenos días';
  if (h < 21) return 'Buenas tardes';
  return 'Buenas noches';
}

export function Hoy({
  store,
  state,
  ctx,
  name,
  goCompra,
  goComida,
  goCuentas,
  goAnuales,
  goViajes,
  goPendientes,
  openSettings,
}: {
  store: Store;
  state: StoreState;
  ctx: Ctx;
  name: string;
  goCompra: () => void;
  goComida: () => void;
  goCuentas: () => void;
  goAnuales: () => void;
  goViajes: () => void;
  goPendientes: () => void;
  openSettings: () => void;
}) {
  const today = isoDate(new Date());
  const tasks = dueToday(state.data.todos, today);
  const groups = groupPending(state.data);
  const total = groups.reduce((n, g) => n + g.rows.length, 0);
  const f = new Date().toLocaleDateString('es-ES', { weekday: 'long', day: 'numeric', month: 'long' });
  const fecha = f.charAt(0).toUpperCase() + f.slice(1);
  const menu = todayMenu(state.data);
  const other = otherMember(state.data, ctx.userId ?? '');
  const bal = other ? balance(state.data.ledger, ctx.userId ?? '', other.user_id) : 0;
  const thaw = thawReminders(state.data);
  const trip = soonTrip(state.data, today);
  const tripP = trip ? tripProgress(state.data, trip.id) : null;
  const [rejected, setRejected] = useState<Record<Meal, Set<string>>>({ desayuno: new Set(), comida: new Set(), cena: new Set() });
  const [proposed, setProposed] = useState<Record<Meal, string | null>>({ desayuno: null, comida: null, cena: null });

  function propose(meal: Meal) {
    const current = proposed[meal];
    const rej = new Set(rejected[meal]);
    if (current) rej.add(current);
    const { ops, recipe } = proposeTodayOps(state.data, ctx, meal, rej);
    setRejected({ ...rejected, [meal]: rej });
    setProposed({ ...proposed, [meal]: recipe?.id ?? null });
    store.dispatch(ops);
  }

  return (
    <div className="screen">
      <header className="band">
        <div className="band-top" style={{ alignItems: 'flex-start' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
            <span className="door" aria-hidden />
            <div>
              <div className="band-kicker">{fecha}</div>
              <h1>
                {saludo()}, {name}
              </h1>
            </div>
          </div>
          <button className="icon-btn" aria-label="Ajustes" onClick={openSettings} style={{ marginRight: -10, color: '#fff' }}>
            <Gear />
          </button>
        </div>
      </header>
      <div className="scroll">
        <section className="group">
          <h2 className="group-title" style={{ background: '#FFE2C6', color: '#8A3B00' }}>
            Menú de hoy
          </h2>
          {menu.weekend ? (
            <div className="hint-card">
              Fin de semana: sin menú. Buen momento para preparar el de la semana que viene.
              <button className="link-btn" onClick={goComida}>
                Ir al menú
              </button>
            </div>
          ) : state.data.recipes.length === 0 && !menu.comida && !menu.cena ? (
            <div className="hint-card">
              Guardad algunas recetas y la app os propondrá qué comer.
              <button className="link-btn" onClick={goComida}>
                Ir a Comida
              </button>
            </div>
          ) : (
            <ul className="menu-list">
              {(['desayuno', 'comida', 'cena'] as Meal[]).map((meal) => {
                const dish = menu[meal];
                const label = meal === 'desayuno' ? 'Desayuno' : meal === 'comida' ? 'Comida' : 'Cena';
                return (
                  <li key={meal}>
                    <div className="item">
                      <span style={{ flex: 1, minWidth: 0 }}>
                        <span className="sub">{label}</span>
                        <div style={{ fontWeight: 600 }}>
                          {dish ? (dish.freezer ? '🧊 ' : '') + (dish.recipe?.name ?? dish.text) + (dish.leftover ? ' (sobras)' : '') : 'Sin decidir'}
                        </div>
                      </span>
                      {(!dish || proposed[meal]) && state.data.recipes.length > 0 && (
                        <button className="secondary" style={{ height: 40, padding: '0 14px', width: 'auto' }} onClick={() => propose(meal)}>
                          {proposed[meal] ? 'Otra' : 'Proponer'}
                        </button>
                      )}
                    </div>
                  </li>
                );
              })}
            </ul>
          )}
        </section>

        {thaw.length > 0 && (
          <section className="group">
            <h2 className="group-title" style={{ background: '#E1ECFB', color: '#1D4E8F' }}>
              Sacar del congelador
            </h2>
            <ul className="card">
              {thaw.map(({ slot, item, when }) => (
                <li key={`${slot.week_start}-${slot.day}-${slot.meal}`}>
                  <div className="row">
                    <span className="row-main" style={{ cursor: 'default' }}>
                      <span className="ledger-icon" style={{ background: '#E1ECFB', color: '#1D4E8F' }}>
                        ❄
                      </span>
                      <span className="row-text">
                        <span className="row-name">{item.name}</span>
                        <span className="row-meta">
                          Para {slot.meal} de {when} · {when === 'mañana' ? 'sácalo esta noche' : 'si no lo has sacado ya'}
                        </span>
                      </span>
                    </span>
                    <button
                      className="secondary"
                      style={{ height: 36, padding: '0 12px', width: 'auto', marginRight: 8 }}
                      onClick={() => store.dispatch(takeOutOps(slot, item, ctx.now()))}
                    >
                      Ya está fuera
                    </button>
                  </div>
                </li>
              ))}
            </ul>
          </section>
        )}

        {trip && tripP && (
          <section className="group">
            <h2 className="group-title" style={{ background: '#ECE6FA', color: '#4B2E91' }}>
              Próximo viaje
            </h2>
            <ul className="menu-list">
              <li>
                <button onClick={goViajes}>
                  <span style={{ flex: 1 }}>
                    {trip.name}
                    <div className="sub">
                      {tripWhen(trip, today)} · {tripP.total ? `maleta ${tripP.done}/${tripP.total}` : 'maleta sin preparar'}
                    </div>
                  </span>
                  <Chevron />
                </button>
              </li>
            </ul>
          </section>
        )}

        {tasks.length > 0 && (
          <section className="group">
            <h2 className="group-title" style={{ background: '#FCE4DF', color: '#9A2E1E' }}>
              Pendiente para hoy
            </h2>
            <ul className="card">
              {tasks.map((t) => {
                const d = dueLabel(t.due, today);
                return (
                  <li key={t.id}>
                    <button
                      className="row-main"
                      onClick={() =>
                        t.list === 'pagos' ? goAnuales() : store.dispatch([{ kind: 'upsertRow', table: 'todos', row: complete(t, today, ctx.now()) }])
                      }
                      aria-label={t.list === 'pagos' ? `Ver pago: ${t.text}` : `Marcar como hecho: ${t.text}`}
                    >
                      <span className="ring" style={{ borderColor: 'var(--brand)' }}>
                        {t.done && <Check />}
                      </span>
                      <span className="row-text">
                        <span className="row-name">{t.text}</span>
                        <span className="row-meta">
                          {t.list === 'pagos' ? `Pago${t.amount != null ? ' · ' + fmtEuro(t.amount) : ''}` : t.list === 'comprar' ? 'Comprar' : 'Casa'}
                          {d && (d.tone === 'late' || t.list === 'pagos') ? ` · ${d.text.toLowerCase()}` : ''}
                        </span>
                      </span>
                    </button>
                  </li>
                );
              })}
            </ul>
          </section>
        )}

        <ul className="menu-list">
          <li>
            <button onClick={goCompra}>
              <span style={{ flex: 1 }}>
                Lista de la compra
                <div className="sub">
                  {total === 0 ? 'No falta nada' : `${total} por comprar · ${groups.map((g) => g.name.toLowerCase()).join(', ')}`}
                </div>
              </span>
              <Chevron />
            </button>
          </li>
          {other && state.data.ledger.length > 0 && (
            <li>
              <button onClick={goCuentas}>
                <span style={{ flex: 1 }}>
                    Finanzas
                  <div className="sub">
                    {Math.abs(bal) < 0.005
                      ? 'Estáis en paz'
                      : bal > 0
                        ? `${other.display_name} te debe ${fmtEuro(bal)}`
                        : `Debes ${fmtEuro(-bal)} a ${other.display_name}`}
                  </div>
                </span>
                <Chevron />
              </button>
            </li>
          )}
          <li>
            <button onClick={goPendientes}>
              <span style={{ flex: 1 }}>
                Pendientes
                <div className="sub">
                  {(() => {
                    const p = state.data.todos.filter((t) => !t.done && t.list !== 'ideas' && t.list !== 'pagos').length;
                    const i = state.data.todos.filter((t) => !t.done && t.list === 'ideas').length;
                    return `${p} pendiente${p === 1 ? '' : 's'} · ${i} idea${i === 1 ? '' : 's'} de planes`;
                  })()}
                </div>
              </span>
              <Chevron />
            </button>
          </li>
          <li>
            <button onClick={goComida}>
              <span style={{ flex: 1 }}>
                Menú de la semana
                <div className="sub">Recetas, propuestas y lista de ingredientes</div>
              </span>
              <Chevron />
            </button>
          </li>
        </ul>
      </div>
    </div>
  );
}
