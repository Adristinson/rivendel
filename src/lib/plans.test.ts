import { describe, expect, it } from 'vitest';
import type { Plan } from './types';
import { filterPlans, fitsWeather, isWeekend, lastLabel, markDone, sortPlans, suggestPlans, undoDone } from './plans';

const plan = (p: Partial<Plan>): Plan => ({
  id: p.name ?? 'x', household_id: 'h', name: 'x', kind: 'parque', tags: [], place: null, lat: null, lng: null, note: null,
  favorite: false, done_log: [], created_by: null, created_at: '', updated_at: '', ...p,
});

describe('planes', () => {
  const today = '2026-12-05';
  const retiro = plan({ name: 'Retiro', done_log: ['2026-11-01'] });
  const zoo = plan({ name: 'Zoo', favorite: true, done_log: ['2026-11-30'] });
  const plasti = plan({ name: 'Plastilina', kind: 'casa' });
  const museo = plan({ name: 'Museo', kind: 'actividad', tags: ['lluvia'] });

  it('tiempo', () => {
    expect(fitsWeather(plasti, 'lluvia')).toBe(true);
    expect(fitsWeather(museo, 'lluvia')).toBe(true);
    expect(fitsWeather(retiro, 'lluvia')).toBe(false);
    expect(fitsWeather(retiro, 'sol')).toBe(true);
    expect(fitsWeather(museo, 'sol')).toBe(false);
    expect(filterPlans([retiro, plasti, museo], 'lluvia').map((p) => p.name)).toEqual(['Plastilina', 'Museo']);
  });

  it('propone lo que hace más que no hacéis y no repite lo de hace menos de 2 semanas', () => {
    const s = suggestPlans([retiro, zoo, plasti], today);
    expect(s.map((p) => p.name)).toEqual(['Plastilina', 'Retiro']);
    expect(suggestPlans([zoo], today).map((p) => p.name)).toEqual(['Zoo']);
    expect(suggestPlans([retiro, plasti], today, 'lluvia').map((p) => p.name)).toEqual(['Plastilina']);
  });

  it('orden de la lista: favoritos, luego lo más antiguo', () => {
    expect(sortPlans([retiro, plasti, zoo]).map((p) => p.name)).toEqual(['Zoo', 'Plastilina', 'Retiro']);
  });

  it('marcar y desmarcar', () => {
    const d = markDone(retiro, today, 'n');
    expect(d.done_log).toEqual(['2026-11-01', today]);
    expect(lastLabel(d, today)).toBe('Hoy');
    expect(undoDone(d, today, 'n').done_log).toEqual(['2026-11-01']);
    expect(lastLabel(retiro, today)).toBe('Hace 5 semanas');
    expect(lastLabel(plasti, today)).toBe('Aún no habéis ido');
  });

  it('finde', () => {
    expect(isWeekend(new Date(2026, 11, 5, 10))).toBe(true);
    expect(isWeekend(new Date(2026, 11, 4, 18))).toBe(true);
    expect(isWeekend(new Date(2026, 11, 4, 9))).toBe(false);
    expect(isWeekend(new Date(2026, 11, 2, 18))).toBe(false);
  });
});

import { dueToday, effectiveDue, monthlyTotal } from './todos';
import type { Todo } from './types';
const pago = (p: Partial<Todo>): Todo => ({ id: p.text ?? 'p', household_id: 'h', list: 'pagos', text: 'x', note: null, due: null, repeat: 'mensual', tags: [], done: false, done_at: null, done_log: [], amount: null, notify: false, created_by: null, created_at: '', updated_at: '', ...p });

describe('gastos fijos', () => {
  it('los domiciliados avanzan solos y no salen en Hoy', () => {
    const luz = pago({ text: 'Luz', due: '2026-10-15', amount: 60, autopay: true });
    expect(effectiveDue(luz, '2026-12-03')).toBe('2026-12-15');
    expect(effectiveDue(luz, '2026-12-15')).toBe('2026-12-15');
    expect(dueToday([{ ...luz, due: '2026-12-05' }], '2026-12-03')).toEqual([]);
    const ibi = pago({ text: 'IBI', due: '2026-12-05', repeat: 'anual', amount: 600 });
    expect(dueToday([ibi], '2026-12-03').length).toBe(1);
    expect(monthlyTotal([luz, ibi])).toBe(110);
  });
});

import { annualTotal, isTrial, setTrial, subsMonthly, subUser, withSubUser } from './todos';
describe('suscripciones', () => {
  it('prueba gratis, quién la usa y totales', () => {
    const nf = pago({ text: 'Netflix', due: '2026-12-20', amount: 13.99, autopay: true, tags: ['suscripcion'] });
    const sp = setTrial(pago({ text: 'Spotify', due: '2026-12-18', amount: 10.99, tags: ['suscripcion'] }), true);
    expect(isTrial(sp)).toBe(true);
    expect(sp.autopay).toBe(false);
    expect(sp.notify).toBe(true);
    expect(dueToday([sp], '2026-12-14').length).toBe(1);
    expect(subsMonthly([nf, sp])).toBe(13.99);
    expect(annualTotal([nf, sp])).toBe(167.88);
    const kept = setTrial(sp, false);
    expect(kept.autopay).toBe(true);
    expect(subsMonthly([nf, kept])).toBe(24.98);
    const a = withSubUser(nf, 'Almu');
    expect(subUser(a)).toBe('Almu');
    expect(subUser(withSubUser(a, 'Todos'))).toBe('Todos');
    expect(a.tags).toContain('suscripcion');
  });
});

import { activeOf, isWaiting, subPayer, waitingOf, withSubPayer } from './todos';
describe('en espera y quién paga', () => {
  it('lo recurrente con fecha futura no cuenta como pendiente', () => {
    const filtro = pago({ list: 'casa', text: 'Filtro', repeat: 'trimestral', due: '2027-03-14' });
    const suelta = pago({ list: 'casa', text: 'Bombilla', repeat: null, due: '2027-01-10' });
    expect(isWaiting(filtro, '2026-12-14')).toBe(true);
    expect(activeOf([filtro, suelta], 'casa', '2026-12-14').map((t) => t.text)).toEqual(['Bombilla']);
    expect(waitingOf([filtro, suelta], 'casa', '2026-12-14').map((t) => t.text)).toEqual(['Filtro']);
    expect(isWaiting(filtro, '2027-03-14')).toBe(false);
  });
  it('quién paga', () => {
    const nf = withSubPayer(pago({ tags: ['suscripcion'] }), 'Almu');
    expect(subPayer(nf)).toBe('Almu');
    expect(subPayer(withSubPayer(nf, null))).toBe(null);
  });
});

import { forWho, isOcio, kindOf, platformOf, ratingOf, sortOcio, stateOf, withFor, withKind, withPlatform, withRating, withState } from './ocio';
describe('ocio', () => {
  it('estados, etiquetas y orden', () => {
    const base = pago({ list: 'ideas', text: 'Dune', tags: ['ocio', 'peli'], repeat: null, created_at: '2026-12-01' });
    expect(isOcio(base)).toBe(true);
    expect(isOcio(pago({ list: 'ideas', tags: ['casa'] }))).toBe(false);
    let s = withKind(base, 'serie');
    expect(kindOf(s)).toBe('serie');
    s = withState(s, 'viendo', 'n');
    expect(stateOf(s)).toBe('viendo');
    expect(stateOf(withKind(s, 'peli'))).toBe('pendiente');
    const v = withRating(withState(base, 'vista', '2026-12-10T20:00:00Z'), 4);
    expect(stateOf(v)).toBe('vista');
    expect(ratingOf(v)).toBe(4);
    expect(ratingOf(withRating(v, null))).toBe(null);
    expect(platformOf(withPlatform(base, 'Netflix'))).toBe('Netflix');
    expect(forWho(withFor(base, 'Lorenzo'))).toBe('Lorenzo');
    expect(forWho(withFor(withFor(base, 'Lorenzo'), 'Todos'))).toBe('Todos');
    const other = pago({ list: 'ideas', text: 'Bluey', tags: ['ocio', 'serie'], repeat: null, created_at: '2026-12-05' });
    expect(sortOcio([v, base, s, other]).map((t) => t.text + stateOf(t))).toEqual(['Duneviendo', 'Blueypendiente', 'Dunependiente', 'Dunevista']);
  });
});
