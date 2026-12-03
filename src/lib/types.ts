export interface Category {
  id: string;
  household_id: string;
  name: string;
  sort: number;
  color: string;
}

export interface Product {
  id: string;
  household_id: string;
  name: string;
  category_id: string | null;
  is_staple: boolean;
  times_bought: number;
  last_bought_at: string | null;
  created_at?: string;
}

export interface ListItem {
  id: string;
  household_id: string;
  product_id: string;
  qty: number;
  note: string | null;
  bought: boolean;
  bought_at: string | null;
  source: 'manual' | 'menu';
  added_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface Member {
  household_id: string;
  user_id: string;
  display_name: string;
}

export interface Household {
  id: string;
  name: string;
  invite_code: string;
}

export interface Recipe {
  id: string;
  household_id: string;
  name: string;
  url: string | null;
  body: string | null;
  image_path: string | null;
  tags: string[];
  favorite: boolean;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface Ingredient {
  id: string;
  household_id: string;
  recipe_id: string;
  product_id: string | null;
  qty: number | null;
  unit: string | null;
  raw: string;
  sort: number;
}

export interface MenuWeek {
  household_id: string;
  week_start: string; // YYYY-MM-DD, lunes
  status: 'draft' | 'approved';
  approved_at: string | null;
}

export type Meal = 'desayuno' | 'comida' | 'cena';

export interface MenuSlot {
  household_id: string;
  week_start: string;
  day: number; // 0 = lunes
  meal: Meal;
  recipe_id: string | null;
  text: string | null;
  leftover: boolean;
  freezer_id?: string | null; // plato sacado del congelador
  freezer_taken?: boolean; // ya se ha sacado a descongelar
  updated_at: string;
}

export interface LedgerEntry {
  id: string;
  household_id: string;
  kind: 'gasto' | 'pago';
  amount: number;
  concept: string;
  paid_by: string;
  other_user: string;
  payer_share: number; // % del gasto que corresponde a quien paga
  date: string;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export type TodoList = 'casa' | 'comprar' | 'ideas' | 'pagos';
export type Repeat = 'semanal' | 'quincenal' | 'mensual' | 'trimestral' | 'semestral' | 'anual';

export interface Todo {
  id: string;
  household_id: string;
  list: TodoList;
  text: string;
  note: string | null;
  due: string | null; // YYYY-MM-DD
  repeat: Repeat | null;
  tags: string[];
  done: boolean;
  done_at: string | null;
  done_log?: string[]; // fechas (YYYY-MM-DD) en que se hizo, para tareas que se repiten
  amount?: number | null; // gastos anuales (lista 'pagos')
  notify?: boolean; // aviso al móvil el día que toca
  autopay?: boolean; // gasto fijo domiciliado: se cobra solo
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface FreezerItem {
  id: string;
  household_id: string;
  name: string;
  portions: number;
  frozen_on: string; // YYYY-MM-DD
  note: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export type PackWho = 'comun' | 'adri' | 'almu' | 'lorenzo' | 'salida';
export type TripType = 'playa' | 'nieve' | 'ciudad' | 'campo' | 'abuelos' | 'avion';

export interface PackTemplateItem {
  id: string;
  household_id: string;
  name: string;
  who: PackWho;
  types: TripType[]; // vacío = en todos los viajes
  sort: number;
  created_at: string;
}

export interface Trip {
  id: string;
  household_id: string;
  name: string;
  start_date: string | null;
  end_date: string | null;
  types: TripType[];
  note: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface TripItem {
  id: string;
  household_id: string;
  trip_id: string;
  name: string;
  who: PackWho;
  done: boolean;
  sort: number;
  created_at: string;
  updated_at: string;
}

export interface Place {
  id: string;
  household_id: string;
  name: string; // "Cádiz"
  detail: string | null; // "Andalucía, España"
  country: string | null;
  lat: number;
  lng: number;
  visited_on: string | null; // YYYY-MM-01 (mes de la visita)
  note: string | null;
  trip_id: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export type PlanKind = 'parque' | 'actividad' | 'comer' | 'excursion' | 'casa';

export interface Plan {
  id: string;
  household_id: string;
  name: string;
  kind: PlanKind;
  tags: string[]; // 'sol' | 'lluvia'
  place: string | null;
  lat: number | null;
  lng: number | null;
  note: string | null;
  favorite: boolean;
  done_log: string[]; // días en que fuisteis
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface Data {
  categories: Category[];
  products: Product[];
  items: ListItem[];
  recipes: Recipe[];
  ingredients: Ingredient[];
  weeks: MenuWeek[];
  slots: MenuSlot[];
  ledger: LedgerEntry[];
  members: Member[];
  todos: Todo[];
  freezer: FreezerItem[];
  packTemplate: PackTemplateItem[];
  trips: Trip[];
  tripItems: TripItem[];
  places: Place[];
  plans: Plan[];
}

export type Table = 'recipes' | 'recipe_ingredients' | 'menu_weeks' | 'menu_slots' | 'ledger' | 'todos' | 'freezer' | 'pack_template' | 'trips' | 'trip_items' | 'places' | 'plans';
export type Row = Recipe | Ingredient | MenuWeek | MenuSlot | LedgerEntry | Todo | FreezerItem | PackTemplateItem | Trip | TripItem | Place | Plan;

/** Cambios que se aplican al momento en el móvil y se envían a Supabase cuando hay conexión. */
export type Op =
  | { kind: 'upsertProduct'; product: Product }
  | { kind: 'upsertCategory'; category: Category }
  | { kind: 'updateProduct'; id: string; patch: Partial<Product> }
  | { kind: 'deleteProduct'; id: string }
  | { kind: 'upsertItem'; item: ListItem }
  | { kind: 'deleteItems'; ids: string[] }
  | { kind: 'markBought'; productIds: string[] }
  | { kind: 'upsertRow'; table: Table; row: Row }
  | { kind: 'deleteRows'; table: Table; match: Record<string, string | number> };
