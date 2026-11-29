-- Rivendel · desayunos en el menú
alter table menu_slots drop constraint if exists menu_slots_meal_check;
alter table menu_slots add constraint menu_slots_meal_check check (meal in ('desayuno', 'comida', 'cena'));

-- Lo que estaba como "desayuno o extra" y no es desayuno pasa a "acompañamiento o extra"
update recipes set tags = array_replace(tags, 'desayuno', 'extra')
where 'desayuno' = any(tags) and name in (
  'Arroz basmati especiado', 'Ensalada verde', 'Fiambre de pavo casero',
  'Patatas cocidas al microondas', 'Pico de gallo', 'Salsa boloñesa de pavo express'
);

-- Tostadas: valen para desayuno y para cena
update recipes set tags = array_append(tags, 'desayuno')
where not ('desayuno' = any(tags)) and name in (
  'Tostada de aguacate, bonito y tomates cherry', 'Tostada de jamón y huevos revueltos',
  'Tostada de pimientos asados, queso y bonito', 'Huevos revueltos con taquitos de jamón ibérico'
);

select name, tags from recipes where 'desayuno' = any(tags) or 'extra' = any(tags) order by 2, 1;
