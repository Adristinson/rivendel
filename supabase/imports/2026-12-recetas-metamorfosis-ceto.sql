-- Rivendel · recetas del Plan Metamorfosis y De Cero a Ceto (47 recetas)
-- Se puede ejecutar más de una vez: no duplica recetas ni productos.
do $$
declare h uuid;
begin
  select id into h from households order by created_at limit 1;
  if h is null then raise exception 'No hay hogar'; end if;

  insert into products(household_id, name, category_id, is_staple)
  select h, v.name, (select id from categories c where c.household_id = h and c.name = v.cat), v.staple
  from (values
    ('Huevos', 'Lácteos', false),
    ('Tomate', 'Fruta y verdura', false),
    ('Cebolla', 'Fruta y verdura', false),
    ('Pimiento verde', 'Fruta y verdura', false),
    ('Aceite', 'Despensa', true),
    ('Cilantro', 'Fruta y verdura', false),
    ('Sal', 'Despensa', true),
    ('Salmón', 'Pescado', false),
    ('Judías verdes', 'Fruta y verdura', false),
    ('Cebolla morada', 'Fruta y verdura', false),
    ('Limón', 'Fruta y verdura', false),
    ('Salsa de soja', 'Despensa', false),
    ('Miel', 'Despensa', false),
    ('Ajo', 'Fruta y verdura', false),
    ('Semillas de sésamo', 'Despensa', false),
    ('Espinacas', 'Fruta y verdura', false),
    ('Queso feta', 'Lácteos', false),
    ('Mantequilla', 'Lácteos', false),
    ('Nueces', 'Despensa', false),
    ('Fideos de arroz', 'Despensa', false),
    ('Gambas', 'Pescado', false),
    ('Zanahoria', 'Fruta y verdura', false),
    ('Pimiento rojo', 'Fruta y verdura', false),
    ('Ensaladas', 'Fruta y verdura', false),
    ('Hierbabuena', 'Fruta y verdura', false),
    ('Cebolleta', 'Fruta y verdura', false),
    ('Aguacate', 'Fruta y verdura', false),
    ('Papel de arroz', 'Despensa', false),
    ('Crema de cacahuete', 'Despensa', false),
    ('Edulcorante', 'Despensa', true),
    ('Vinagre', 'Despensa', true),
    ('Aceite de sésamo', 'Despensa', false),
    ('Guindilla', 'Despensa', false),
    ('Pimienta', 'Despensa', true),
    ('Cacahuetes', 'Despensa', false),
    ('Garbanzos cocidos', 'Despensa', false),
    ('Salmón ahumado', 'Pescado', false),
    ('Manzana', 'Fruta y verdura', false),
    ('Yogur', 'Lácteos', false),
    ('Bacalao', 'Pescado', false),
    ('Patata', 'Fruta y verdura', false),
    ('Leche', 'Lácteos', false),
    ('Laurel', 'Despensa', true),
    ('Tomillo', 'Despensa', true),
    ('Nuez moscada', 'Despensa', true),
    ('Queso batido 0%', 'Lácteos', false),
    ('Parmesano', 'Lácteos', false),
    ('Pollo', 'Carne', false),
    ('Romero', 'Despensa', true),
    ('Orégano', 'Despensa', true),
    ('Mostaza Dijon', 'Despensa', false),
    ('Jamón serrano', 'Carne', false),
    ('Caldo de pollo', 'Despensa', false),
    ('Judías blancas cocidas', 'Despensa', false),
    ('Col rizada', 'Fruta y verdura', false),
    ('Gelatina neutra', 'Despensa', false),
    ('Bebida de almendras', 'Lácteos', false),
    ('Cacao puro', 'Despensa', false),
    ('Chocolate negro', 'Despensa', false),
    ('Harina de maíz precocida', 'Despensa', false),
    ('Guisantes', 'Fruta y verdura', false),
    ('Plátano macho', 'Fruta y verdura', false),
    ('Repollo', 'Fruta y verdura', false),
    ('Apio', 'Fruta y verdura', false),
    ('Brotes de soja', 'Fruta y verdura', false),
    ('Maicena', 'Despensa', false),
    ('Jengibre', 'Fruta y verdura', false),
    ('Brócoli', 'Fruta y verdura', false),
    ('Solomillo de ternera', 'Carne', false),
    ('Comino', 'Despensa', true),
    ('Queso', 'Lácteos', false),
    ('Champiñones', 'Fruta y verdura', false),
    ('Frutos rojos', 'Fruta y verdura', false),
    ('Semillas de chía', 'Despensa', false),
    ('Canela', 'Despensa', true),
    ('Boniato', 'Fruta y verdura', false),
    ('Coliflor', 'Fruta y verdura', false),
    ('Nata para cocinar', 'Lácteos', false),
    ('Calabacín', 'Fruta y verdura', false),
    ('Berenjena', 'Fruta y verdura', false),
    ('Tomates cherry', 'Fruta y verdura', false),
    ('Perejil', 'Fruta y verdura', false),
    ('Filetes de lomo de cerdo', 'Carne', false),
    ('Pechuga de pavo', 'Carne', false),
    ('Tomate triturado', 'Despensa', false),
    ('Pimentón', 'Despensa', true),
    ('Carne picada de ternera', 'Carne', false),
    ('Chorizo', 'Carne', false),
    ('Beicon', 'Carne', false),
    ('Queso cheddar', 'Lácteos', false),
    ('Mayonesa', 'Despensa', false),
    ('Kétchup', 'Despensa', false),
    ('Merluza', 'Pescado', false),
    ('Almendras', 'Despensa', false),
    ('Ajo en polvo', 'Despensa', true),
    ('Pepino', 'Fruta y verdura', false),
    ('Eneldo', 'Despensa', true),
    ('Copos de avena', 'Despensa', false),
    ('Aceitunas', 'Despensa', false),
    ('Carne picada de cerdo', 'Carne', false),
    ('Concentrado de tomate', 'Despensa', false),
    ('Sirope de dátil', 'Despensa', false),
    ('Masa filo', 'Panadería', false),
    ('Berberechos', 'Pescado', false),
    ('Solomillo de cerdo', 'Carne', false),
    ('Acelgas', 'Fruta y verdura', false),
    ('Sardinas en lata', 'Pescado', false),
    ('Pan', 'Panadería', false),
    ('Queso cottage', 'Lácteos', false),
    ('Curry en polvo', 'Despensa', true),
    ('Arroz basmati', 'Despensa', false),
    ('Naranjas', 'Fruta y verdura', false),
    ('Esencia de vainilla', 'Despensa', true),
    ('Almendra molida', 'Despensa', false),
    ('Levadura química', 'Despensa', true),
    ('Aceite de coco', 'Despensa', false),
    ('Tofu', 'Despensa', false),
    ('Lubina', 'Pescado', false),
    ('Pasta de lentejas', 'Despensa', false),
    ('Coco rallado', 'Despensa', false),
    ('Café', 'Despensa', false),
    ('Proteína en polvo', 'Despensa', false),
    ('Cúrcuma', 'Despensa', true),
    ('Orejones', 'Despensa', false),
    ('Chuletas de cerdo', 'Carne', false)
  ) as v(name, cat, staple)
  where not exists (select 1 from products p where p.household_id = h and lower(p.name) = lower(v.name));

  create temp table _imp(id uuid, name text, body text, tags text[]) on commit drop;
  insert into _imp values
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5', 'Huevos perico', '⏱ 15 min · Plan Metamorfosis.

1. Corta los vegetales en brunoise (dados pequeños) y finamente el cilantro, deja algunas hojitas para decorar.
2. Precalienta la sartén por 3 minutos a fuego medio bajo. Coloca el aceite, distribúyelo y espera que caliente un poco.
3. Sofríe la cebolla y el pimiento hasta que la cebolla esté translúcida. Luego agrega el tomate y baja el fuego. Puedes tapar por 1 minuto hasta que el tomate suelte algo de jugo.
4. Parte los huevos en un bol y añade la sal. Bátelos con un tenedor hasta mezclar.
5. Añádelos al sofrito de vegetales e integra todos los ingredientes. Cocina removiendo constantemente hasta que logres la consistencia o grado de cocción que te guste.
6. Agrega por encima las hojitas de cilantro y la pimienta. Remueve nuevamente, sirve y decora con las hojitas restantes.

Variantes: Puedes utilizar cualquier otro vegetal al sofrito, por ejemplo, ajo, cebolleta, champiñones, etc...', array['desayuno','rapida']::text[]),
    ('39367d51-b7e8-5d52-b891-ddb016712185', 'Salmón teriyaki con judías verdes', '⏱ 15 min · Plan Metamorfosis.

1. Corta finamente el ajo y la cebolla. Corta las puntas de las judías y luego trocéalas.
2. Coloca una olla con agua y sal, llévala a hervor, agrega las judías y cocina de 2 a 3 minutos. Pasa las judías a un bol con agua fría o a un colador y colócalas bajo agua fría corriente. Escurre bien y reserva.
3. Mezcla en un bol o recipiente el zumo y la piel rallada del limón, la soja, la miel y el diente de ajo.
4. Precalienta el horno a 180°C y prepara una bandeja de horno, colocando papel para hornear en el fondo si no es antiadherente.
5. Seca el salmón con toallas de papel absorbente hasta que no salga más humedad y frótalo con sal y pimienta al gusto.
6. Coloca el salmón en la bandeja de horno con la piel hacia abajo y rodéalo con las judías verdes. Baña el salmón con la marinada de soja y esparce el resto por encima de las judías removiendo un poco para que se distribuya.
7. Hornea de 10 a 12 minutos aproximadamente. El tiempo dependerá del grosor del lomo del salmón.
8. Sirve y esparce las semillas de sésamo por encima. Nota: Si quieres minimizar la nata blanca que le sale al salmón al cocinarlo, primero sumérgelo en agua con sal por 10 minutos y sigue con el paso 5.
9. Versión exprés: Salpimienta el salmón y cocínalo a la plancha dorando cada marinada por encima. Añade la semillas al momento de serv

Variantes: Se puede cambiar el salmón por otro pescado de lomo grueso.', array['comida','cena']::text[]),
    ('f3607089-875d-513a-a409-4fc542b7cfa0', 'Tortilla turca', '⏱ 15 min · Plan Metamorfosis.

1. Corta la espinaca en chifonada (tiras) si viene en hojas grandes y la cebolla en brunoise. También corta la mantequilla en cubos pequeños y las nueces en trozos.
2. Parte los huevos en un bol, añade la mantequilla y la sal. Bátelos con un tenedor hasta mezclar.
3. Precalienta la sartén por 3 minutos a fuego medio bajo. Coloca el aceite, distribúyelo y espera que caliente un poco. Agrega la cebolla y póchala hasta que transparente. Añade la espinaca y cocina removiendo hasta que ablande. Pasa los vegetales a un plato aparte sin apagar el fuego.
4. En la misma sartén agrega los huevos y distribúyelos por toda la superficie (como una crepe). No los remuevas, cuando estén algo cocidos por debajo pero aún crudos por encima, coloca la espinaca salteada en el centro y añade por encima el queso.
5. Con una espátula despega por un lado la tortilla y dóblala por la mitad (no debería partirse si todavía está algo cruda) para dejar el relleno dentro. Pega los bordes para que no derrame.
6. Tapa y cocina por unos minutos más (el tiempo dependerá de cuan crudo te guste el interior del huevo). Con una espátula pasa la tortilla a un plato y sirve con las nueces.

Variantes: Puedes sustituir las nueces por aceitunas cortadas. Para un toque gourmet añade tomates deshidratados, albahaca u orégano fresco.', array['desayuno','cena','rapida']::text[]),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6', 'Rollos vietnamitas de gambas', '⏱ 45 min · Plan Metamorfosis.

1. Rehidrata la pasta de arroz: Remoja los fideos en agua hirviendo por 3 o 4 minutos, luego pásalos a un colador y enfríalos un poco con agua corriente. Deja escurriendo hasta que vayas a armar los rollos.
2. Seca las gambas con toallas de papel absorbente y córtalas por la mitad larga (lomo).
3. Corta las zanahorias y el pimiento rojo en tiras o bastones muy finos.
4. Lava las hojas de lechuga, córtalas por la mitad larga y quítale las partes duras del tallo. Corta el cebollino en dos y separa las hojitas de hierbabuena y de cilantro del tallo.
5. Acomoda todos estos ingredientes en una bandeja para facilitar el armado de los rollitos. Usa entre 1/6 y 1/8 de cada ingrediente para armar cada rollito.
6. Coloca de 1 a 2 cm de agua tibia en un plato hondo o recipiente donde entre cómodamente el papel de arroz. Sumerge el papel y espera que comience a ablandar. Sácalo del agua con cuidado, deja que escurra un poco y pásalo rápidamente a una superficie lisa y seca (como una tabla de cortar).
7. Coloca en el centro del papel de arroz un trozo de lechuga y pon encima una porción de la pasta de arroz. Luego coloca algunos bastones de zanahoria y de pimiento, y un trozo de aguacate. Finalmente agrega las hojas de cebollino, de cilantro y de hierbabuena.
8. Dobla la parte inferior del papel de arroz sobre el relleno y luego dobla los lados izquierdo y derecho, asegurando que el relleno quede envuelto.
9. En la parte superior que falta por doblar coloca las 4 mitades de gambas horizontalmente con el lado naranja hacia abajo. Coge el rollo por el relleno y continúa enrollándolo sobre las gambas hasta cerrarlo. Repite este procedimiento hasta acabar con el relleno (de 6 a 8 rollos). Pasa los rollos a una bandeja.
10. Prepara la salsa Hoisin. Corta finamente la guindilla y los cacahuetes tostados. Combina todos los ingredientes en un bote de cristal, tapa y bate vigorosamente hasta emulsionar.
11. Sirve los rollos cortados diagonalmente en mitades junto con la salsa.

Variantes: Puedes cambiar las gambas por salmón ahumado o tiritas de pechuga de pollo cocida. Añade o quita verduras en función de las que más te gusten. Puedes cambiar el aderezo por una salsa de soja, miel, zumo de naranja natural y aceite de sésamo. VARIANTE VEGANA Sustituye las gambas por bastones de tofu a la plancha, marinados con un poco de salsa de soja, jengibre y pimentón ahumado.', array['cena']::text[]),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff', 'Ensalada de garbanzos, salmón, espinacas, manzana y nueces', '⏱ 10 min · Plan Metamorfosis.

1. Enjuaga y escurre los garbanzos si son de bote. Corta la manzana en trozos o cubos pequeños. Corta la cebolla en juliana.
2. Mezcla en un pequeño bol el zumo de medio limón, el yogur, el AOVE y la sal.
3. Coloca las hojas de espinacas baby en un bol grande junto con las cebollas y añade la mitad del aderezo. Remueve bien hasta impregnar las hojas.
4. Agrega los garbanzos, la manzana, el aderezo restante y remueve.
5. Coloca encima el salmón y esparce el combinado de frutos secos (o de nueces troceadas y pasas). Añade sal al gusto al momento de servir.

Variantes: Puedes cambiar las espinacas por kale o endivias, los garbanzos por alubias blancas cocidas o lentejas y la manzana por medio aguacate troceado.', array['comida','cena','rapida']::text[]),
    ('bc68b978-adda-58f2-98e2-f5a05244051b', 'Gratén de bacalao', '⏱ 30 min · Plan Metamorfosis.

1. Pela y corta las patatas en trozos pequeños. Corta finamente la cebolla.
2. Precalienta el horno a 200°C y prepara una fuente de borde alto de horno pequeña con papel para hornear si no es antiadherente.
3. Coloca una olla mediana a fuego medio-alto con la leche, el caldo, las patatas, la hoja de laurel y la sal. Lleva todo a hervor y baja el fuego hasta que burbujee levemente. Tapa y deja que se cocine hasta que las patatas estén muy blandas y parte del líquido se haya evaporado. Retira del fuego y desecha la hoja de laurel.
4. Mientras se cocinan las patatas, seca bien el bacalao con toallas de papel absorbente y aderézalo con sal y pimienta al gusto.
5. Coloca una sartén a fuego medio. Derrite la mantequilla y pocha la cebolla con el tomillo hasta que esté blanda y traslucida (3 minutos). Cocina el bacalao a fuego bajo sobre la mantequilla hasta que el pescado comience a deshacerse o este cocido. Desmenuza el pescado en la sartén (quítale la piel si la tiene).
6. Saca las patatas de la leche y pásalas a un bol. Luego pasa el pescado desmenuzado a la olla y cocina junto con la leche hasta que espese o se haya evaporado gran parte del líquido. Retira del fuego y añade el queso batido, la nuez moscada, la pimienta y ajusta la sal.
7. Mientras tanto machaca las patatas en el bol hasta hacerlas puré. Reserva.
8. Arma el gratén en la fuente. Colocar una capa con 2/3 de las patatas en el fondo, luego añade y distribuye el pescado por encima, y cubre nuevamente con el tercio restante de patatas. Esparce el queso rallado por toda la superficie del gratén y hornear por 5-10 min (mejor en función gratinar) o hasta que dore el queso. Servir la mitad.

Variantes: Se puede utilizar cualquier pescado blanco, como rape o corvina, o incluso camarones. Cambia las patatas por coliflor.', array['comida','cena']::text[]),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb', 'Pollo horneado a las finas hierbas con patatas', '⏱ 30 min · Plan Metamorfosis.

1. Corta finamente el ajo y ralla la piel del limón.
2. Pela y corta en trozos medianos (en cuartos) la patata.
3. Precalienta el horno a 190°C y prepara una fuente de horno de borde alto con papel para hornear si no es antiadherente.
4. Mezcla en un bol pequeño el ajo, el romero, el orégano, la mostaza, la piel de limón, el AOVE, la sal y la pimienta. Machaca el ajo y mezcla todo hasta que comience a desprender aroma.
5. Seca bien el pollo con toallas de papel absorbente. Restriega la mitad del limón por toda la piel. Desecha el medio limón.
6. Unta con la mezcla de finas hierbas la pierna de pollo, incluyendo por dentro y por fuera de la piel (levántala con los dedos). Añade suficiente sal sobre la piel.
7. Coloca el pollo en la bandeja, coloca las patatas cortadas alrededor 30ml de agua o caldo de pollo. Tapa con papel aluminio sellando los bordes de la bandeja para que no se escape el vapor (intenta que no toque la piel del pollo, si la toca engrasa un poco el papel de aluminio por la parte que hace contacto).
8. Hornea tapado por 20 minutos. Después quita el papel de aluminio y hornea por 10 minutos más o hasta que la piel del pollo comience a dorar (puedes usar la función de gratinado del horno). Servir junto con las patatas y un poco de sal. Consume todo el pollo quitándole la piel.
9. Versión exprés: Compra un pollo asado preparado y consume 200g sin piel, n patatas cocidas.

Variantes: Puedes intercambiar el pollo por pavo.', array['comida']::text[]),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef', 'Sopa fácil de pollo con judías blancas', '⏱ 15 min · Plan Metamorfosis.

1. Corta la cebolla finamente y machaca el ajo. Corta el kale o la col en trozos o julianas.
2. Coloca una olla mediana a fuego medio. Cuando esté caliente añade el AOVE y los taquitos de jamón y cocina removiendo ocasionalmente hasta que los taquito comiencen a dorar.
3. Añade la cebolla y saltéala entre 2 y 3 minutos. Luego agrega el ajo y cocina si dejar de remover 1 minuto más.
4. Con cuidado añade el caldo, el agua y el pollo. Lleva todo a un ligero hervor y deja que se cocine por 5 minutos hasta que la pechuga esté cocida. Pasa la pechuga a un plato y deja enfriar un poco.
5. Añade las judías blancas ligeramente escurridas al caldo, baja el fuego y cocina todo a fuego lento.
6. Mientras tanto desmenuza la pechuga con la ayuda de dos tenedores y añádela al caldo, junto con una pizca de sal y pimienta. Cocina todo por 5 minutos más para integrar los sabores. En los últimos minutos de cocción, agrega el kale o la col rizada, tapa la olla y deja que se ablande. Apaga el fuego y deja reposar unos minutos.
7. Si te gusta el caldo más espeso puedes machacar algunas judías dentro de la olla.
8. Sirve caliente y esparce queso parmesano antes de servir.

Variantes: Se puede utilizar garbanzos por las judías o tofu en vez de pollo. Añade las verduras que quieras.', array['comida','cena','batch']::text[]),
    ('9e360469-3ca1-5be0-a7d2-14d1df918f3d', 'Gelatina de chocolate', '⏱ 10 min · Plan Metamorfosis.

1. Coloca la gelatina en un vaso y cúbrela con 100ml de bebida de almendras. Remueve y deja que repose.
2. Coloca el chocolate partido en trozos en un bol apto para microondas. Mételo al microondas por 30 segundos, sácalo, remuévelo y vuelve a meter 30 segundos más hasta que el chocolate esté completamente derretido. Reserva.
3. Coloca una olla pequeña a fuego medio con el resto de la bebida de almendras, el edulcorante y el cacao en polvo. Remueve bien con un batidor de varillas (tipo globo) mientras se calienta hasta integrar el cacao y disolver el edulcorante, pero sin que llegue a hervir.
4. Añade ¾ del chocolate derretido a la olla y continúa removiendo hasta integrarlo. Guarda el resto para servir la gelatina.
5. Apaga el fuego y finalmente agrega la gelatina hidratada a la olla. Continúa removiendo con el batidor hasta que esté completamente disuelta.
6. Prepara 4 moldes pequeños para gelatina o moldes aptos para cambios de temperatura. Rellénalos con la mezcla de gelatina de chocolate. Déjalos reposar hasta que alcancen temperatura ambiente y luego mételos en la nevera por 3-6 horas.
7. Si quieres desmoldar la gelatina mete el molde de gelatina dentro de uno más grande con agua caliente hasta que se desprenda. Luego voltéala sobre un plato. Puedes ayudarte con un cuchillo.
8. Derrite el chocolate que sobró y baña cada gelatina por encima. Para más calorías puedes usar nueces cortadas.

Variantes: Puedes usar bebida proteica de chocolate o proteína de suero de chocolate en vez de cacao y el edulcorante.', array['extra']::text[]),
    ('5f074b78-5626-51cb-b188-1d115a3513ec', 'Arepas de espinacas', '⏱ 35 min · Plan Metamorfosis.

1. Coloca en el vaso de un batidor de mano (o batidora americana pequeña) las hojas de espinacas previamente cortadas, el AOVE, 15ml de agua tibia y la sal. Bate a alta velocidad hasta que las espinacas estén completamente licuadas y tengas un líquido verde concentrado. Añade el resto del agua (130ml), mezcla y reserva.
2. Coloca en un bol la harina y ve añadiendo las espinacas líquidas poco a poco integrando a la harina con una cuchara o espátula. Cuando ya te cueste remover, comienza a amasar con las manos por al menos dos minutos y ve deshaciendo los grumos de harina que pudieron quedar. La masa debe quedar suave y maleable que no quede pegada a tus manos.
3. Tapa el bol con un paño húmedo y deja reposar la masa entre 5 y 10 minutos. Si después de este tiempo ves que la masa queda un poco seca añádele un poco de agua o algo más de harina en el caso de que esté muy líquida.
4. Precalienta una sartén o plancha antiadherente por 2 minutos a fuego medio. Engrasa ligeramente toda la superficie con una espátula o servilleta.
5. Humedece ligeramente tus manos para que la masa no se te pegue y divídela en 4 porciones. Coloca una porción entre las palmas de tus manos y haz una bolita, luego aplástala entre las palmas (1cm de grosor) dándole forma de arepa. Haz lo mismo con el resto de la masa.
6. Coloca cada arepa en la sartén y deja que se cocinen durante unos 5 a 7 minutos luego voltéalas y cocina otros 5-7 minutos.

Variantes: Cambia las espinacas por pimientos asados o zanahorias para arepitas rosadas o naranjas, también puedes añadir curry a la masa.', array['cena']::text[]),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744', 'Ensalada de reina pepiada', '⏱ 15 min · Plan Metamorfosis.

1. Coloca agua a hervir con un poco de sal y la mitad de la cebolla. Cocina la pechuga por 7 minutos o hasta que esté blanda. Sácala y déjala enfriar a temperatura ambiente.
2. Corta el resto de la cebolla y el pimiento finamente.
3. Con un tenedor desmenuza la pechuga de pollo.
4. Pela y corta el aguacate en trozos, colócalo en un bol y machácalo bien.
5. Agrega la cebolla y la mezcla de yogur griego (o la mayonesa), sal y pimienta. Mezcla todo muy bien hasta tener una especie de pasta.
6. Añade el pollo deshebrado, el pimiento, los guisantes y el cilantro y mezcla bien hasta integrarlo con la pasta de aguacate. Refrigera si te gusta fría.
7. Puedes comerla sola, con una tostada o rellena una arepa de espinacas (ver receta)

Variantes: Puedes cambiar el pollo por garbanzos para una versión vegetariana.', array['comida','cena']::text[]),
    ('01a5e65d-41c3-5f1d-b044-66c257c21ed3', 'Plátano macho al horno con queso', '⏱ 30 min · Plan Metamorfosis.

1. Espera que el plátano macho esté bien maduro porque si no la receta no funciona. Esto significa que la piel del plátano tenga un color amarillo intenso con manchas negras (no te preocupes por las manchas, no está malo, es normal).
2. Precalienta el horno a 180ºC y prepara una bandeja con papel de horno si no es antiadherente. Pela con cuidado el plátano macho para que se mantenga entero y no se parta. Colócalo en la bandeja.
3. Suaviza la mantequilla unos segundos en el microondas, y con una brocha de cocina pinta el plátano con una capa fina.
4. Mete al horno por 15-20 minutos hasta que comience a dorar (incluso algunos plátanos se inflan un poco).

Variantes: Puedes asar en Air Fryer a 195ºC por 20 minutos dándole la vuelta a los 10 minutos.', array['extra']::text[]),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb', 'Chop suey de gambas', '⏱ 35 min · Plan Metamorfosis.

1. Seca bien las gambas con toallas de papel absorbente y salpimiéntalas.
2. Corta el repollo en julianas finas y largas. Corta la zanahoria, el pimiento y el apio en tiras finas de aproximadamente el mismo tamaño. Corta la parte blanca de la cebolleta en julianas y la parte verde en finos aros.
3. En un bol añade el caldo de pollo, el almidón de maíz y el vinagre de arroz. Remueve hasta disolver bien el almidón.
4. Pon a calentar una sartén grande o wok a fuego alto. Añade el AOVE y cuando este bien caliente añade las gambas y saltéalas sin dejar de remover 30 segundos. Pásalas a un bol (no importa que estén un poquito crudas todavía).
5. Agrega el aceite de sésamo a la misma sartén o wok y cuando este caliente añade el repollo, la zanahoria, la cebolleta (parte blanca), el pimiento y los brotes. Saltea los vegetales por 2-3 minutos sin dejar de remover, luego baja la temperatura a fuego medio.
6. Regresa las gambas a la sartén con vegetales y añade el caldo con el almidón de maíz. Cocina removiendo hasta que todos los vegetales estén impregnados y el líquido comience a espesar.
7. Añade la salsa de soja, el jengibre molido y pimienta al gusto. Remueve todo de nuevo y retira del fuego para que termine la cocción con el calor remanente. Rectifica la sal o la salsa de soja en caso de que le falte.
8. Sirve con arroz blanco basmati o con fideos de arroz (o de guisante) previamente cocidos.

Variantes: Cambia las gambas por pechuga de pollo o chuleta de cerdo o un mix. Añade otros vegetales. Puedes usar la mezcla de congelados de “wok asiático” que venden lista en el supermercado para ahorrar tiempo.', array['comida','cena']::text[]),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4', 'Kung pao de ternera con brócoli', '⏱ 15 min · Plan Metamorfosis.

1. Cocina las flores de brócoli al vapor. Puedes hacerlo en el microondas en un bol apto para microondas tapado por 3 minutos.
2. Corta la carne en trozos o tiras de tamaño similar y salpimiéntala.
3. Corta finamente el ajo y el jengibre en tiras finas. Corta la cebolleta en julianas.
4. Mezcla en un bol el vinagre de arroz, la salsa de soja, la miel con 15ml de agua y luego añade el almidón de maíz (maicena) hasta disolver.
5. Calienta una sartén grande o wok a fuego alto. Añade el AOVE y distribuye bien en la sartén o en el wok. Agrega los cacahuetes y sofríelos durante 30 o 40 segundos sin dejar de remover hasta que doren. Sácalos y reservarlos para usarlos para servir.
6. Añade la carne a la sartén o al wok y salteala a fuego alto durante 1 minuto removiendo continuamente. Añade el brócoli y cocina durante 1 minuto más.
7. Baja un poco la temperatura y añade el ajo, el jengibre y la cebolleta y sofríe durante 1 minuto.
8. Remueve la mezcla líquida del bol y viértela sobre la carne. Cocina todo sin dejar de remover durante 2 minutos hasta que el liquido comience a espesar y cubra todos los vegetales. Retira del fuego, prueba y corrige la sal y la pimienta. Si gustas puedes añadir una pizca de 5 especias chinas.
9. Añade los cacahuetes al momento de servir. Acompaña con 125g de con arroz blanco basmati cocido.

Variantes: Puedes cambiar la carne por pollo y el brócoli por pimientos.', array['comida','cena']::text[]),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644', 'Huevos revueltos con queso y champiñones', '⏱ 10 min · De Cero a Ceto.

Antes de empezar: Cortar la mantequilla fría en cubos pequeños. Cortar finamente la cebolla. Cortar en láminas o cuartos los champiñones. Cortar el queso en trozos pequeños.

1. Partir los huevos en un bol, añadir la sal, la pimienta y la mantequilla.
2. Batir con un tenedor.
3. Precalentar la sartén por 5 minutos a fuego medio-bajo.
4. Colocar el aceite, distribuirlo y esperar que caliente un poco.
5. Sofreír la cebolla por 2 minutos.
6. Añadir los champiñones y saltear junto con la cebolla un minuto más.
7. Agregar los huevos y distribuirlos sobre toda la superficie de la sartén.
8. Ir desprendiéndolos del fondo con la espátula.
9. Esparcir el queso sobre los huevos mientras todavía estén crudos y continuar desprendiéndolos del fondo de la sartén, revolviendo con la espátula.
10. Cocinar hasta obtener la textura deseada y servir con un poco de pimienta recién molida (ver observaciones).', array['desayuno','cena','rapida']::text[]),
    ('b6a36c95-97fe-519b-a90c-2677fdfcbb8c', 'Yogur griego con fresas y frutos secos', '⏱ 5 min · De Cero a Ceto.

Antes de empezar: Cortar las fresas en láminas. Cortar las nueces y almendras.

1. Colocar el yogur en un recipiente.
2. Añadir las semillas de chía.
3. Si necesitas endulzante usa un poco de stevia o eritritol y mezcla con una cuchara.
4. Añadir las fresas o frutos rojos.
5. Añadir las nueces y almendras.
6. Espolvorear canela al gusto.', array['desayuno','rapida']::text[]),
    ('55e1425e-a053-5cbe-981e-fee228bd9296', 'Boniato asado', '⏱ 25 min · De Cero a Ceto.

Antes de empezar: Suavizar la mantequilla.

1. Precalentar el horno a 200°C y preparar la bandeja de horno (si no es antiadherente se sugiere colocar papel para hornear).
2. Pelar y cortar el boniato o camote en bastones o en ruedas de aproximadamente 0.5cm.
3. Colocar los bastones (o ruedas) de camote en el bol.
4. Untar con la mantequilla y espolvorear la canela.
5. Utilizar las manos para untar todo.
6. Distribuir los trozos de camote sobre la bandeja y hornear unos 20 minutos, o hasta que doren.', array['extra']::text[]),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178', 'Tortitas de coliflor y queso con salmón ahumado', '⏱ 30 min · De Cero a Ceto.

Antes de empezar: Rallar el queso parmesano por el lado fino del rallador. Batir el huevo en un bol. Cortar el cebollino en aros pequeños.

1. Cocinar el arroz de coliflor en el microondas por 2-3 minutos.
2. Sacar, remover y meter nuevamente al microondas por 2-3 minutos más.
3. Sacar y dejar enfriar por al menos 10 minutos o el tiempo que sea necesario para poder manejarlo con las manos.
4. Pasar el arroz al centro del paño de cocina.
5. Enrollar el paño y apretar el arroz lo más fuerte posible para sacar la mayor cantidad de agua.
6. Calentar la sartén a fuego medio y añadir el aceite de oliva.
7. Mezclar en el bol mediano la coliflor exprimida, el huevo, el queso, el lino, el cebollino, la sal y la pimienta.
8. Remover todo con la espátula hasta obtener una masa homogénea.
9. Anadir a la sartén una cucharada de la masa y aplastar con la espátula para hacer la tortita.
10. Cocinar hasta que dore por un lado (ver observaciones), luego voltear y cocinar por el otro lado hasta dorar.
11. Repetir el paso anterior hasta terminar la masa.
12. Colocar el salmón ahumado sobre las tortitas y servir calientes.', array['cena']::text[]),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad', 'Crema de champiñones', '⏱ 25 min · De Cero a Ceto.

Antes de empezar: Cortar los champiñones en trozos. Cortar finamente la cebolla. Cortar finamente el ajo.

1. Colocar una olla grande a fuego medio y derretir la mantequilla.
2. Agregar la cebolla y cocinar un minuto.
3. Agregar el ajo y cocinar moviendo regularmente hasta que los vegetales estén blandos y translúcidos.
4. Agregar el tomillo, los champiñones y un poco de sal.
5. Saltear todo y continuar moviendo regularmente, hasta que los champiñones comiencen a soltar agua.
6. Añadir el caldo de pollo y dejar hervir.
7. Bajar la temperatura del fuego hasta que el caldo burbujee ligeramente.
8. Tapar la olla y cocinar 15 minutos más.
9. Apagar el fuego, dejar enfriar y sacar la hoja de laurel.
10. Pasar todo a la licuadora y batir (ver observaciones).
11. Regresar la crema a la olla.
12. Probar y ajustar la sal.
13. Si la crema quedó muy líquida, dejar hervir unos minutos más, y si está muy espesa, agregar más caldo de pollo o agua hasta lograr la consistencia deseada.
14. Retirar la olla del fuego, añadir la nata líquida templada (no fría) y mezclar bien.
15. Servir con los crocantes de queso parmesano.', array['comida','cena']::text[]),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec', 'Verduras asadas', '⏱ 30 min · De Cero a Ceto.

Antes de empezar: Cortar la berenjena en ruedas de 1cm. Descartar el tallo y la base. Colocarla en un bol con un poco de sal por 20 minutos. Enjuagar y secar. Cortar el ajo finamente. Deshojar las ramitas de romero y tomillo.

1. Precalentar el horno a 200°C y preparar una bandeja (si no es antiadherente se sugiere colocar papel para hornear en el fondo).
2. Cortar el calabacín por la mitad larga y luego en medias lunas de 1-2cm.
3. Cortar la cebolla en octavos y los tomates por la mitad.
4. Distribuir todas las verduras en la bandeja de horno (ver observaciones).
5. Esparcir por encima el ajo, las hojas de romero, el tomillo, el aceite de oliva, la sal, la pimienta.
6. Hornear por 20 minutos o hasta que las verduras estén suaves y doradas.
7. Sacar del horno, dejar reposar y servir.', array['extra']::text[]),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4', 'Solomillo de ternera Stroganoff', '⏱ 25 min · De Cero a Ceto.

Antes de empezar: Cortar el solomillo en tiras. (1-1.5 cm aproximadamente de ancho) o cubos. Cortar los champiñones en láminas. Cortar finamente la cebolla. Cortar finamente el ajo. Cortar finamente el perejil.

1. Salpimentar el solomillo.
2. Colocar la sartén a fuego medio.
3. Agregar la mantequilla y la mitad del aceite de oliva.
4. Saltear la cebolla por 2 minutos.
5. Agregar el ajo y el tomillo y saltear todo por un minuto más.
6. Subir el fuego, agregar los champiñones y saltearlos con el resto de los vegetales moviendo constantemente por 3 minutos.
7. Pasar todo a un bol y reservar.
8. Agregar el resto del aceite a la sartén manteniendo el fuego alto.
9. Saltear el solomillo hasta que dore por fuera pero siga rosado por dentro.
10. Bajar el fuego.
11. Añadir los champiñones reservados a la sartén.
12. Saltear todo junto con la carne.
13. Apagar o retirar del fuego.
14. Mezclar el agua con la crema, y añadir a la carne.
15. Mezclar bien todo con una espátula y servir espolvoreando el perejil.', array['comida','cena']::text[]),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35', 'Escalopes de cerdo con tomillo y limón', '⏱ 15 min · De Cero a Ceto.

Antes de empezar: Cortar finamente el ajo. Deshojar el tomillo.

1. Secar bien el escalope con papel absorbente.
2. Adobar con sal y pimienta.
3. Calentar la sartén o plancha a fuego medio con el aceite de oliva.
4. Agregar el ajo y cuando comience a dorar pasarlo al bol (dejar el aceite en la sartén) y reservar.
5. Subir el fuego y calentar la sartén casi a punto de humo.
6. Sellar el escalope por ambos lados hasta que dore (2 a 3 minutos por lado).
7. Bajar el fuego, agregar el tomillo, el ajo y unas gotas de zumo de limón.
8. Tapar y dejar cocinar todo por aproximadamente 3 minutos (aunque depende del grosor del escalope).
9. Retirar del fuego, dejar reposar 2 minutos antes de servir.', array['comida','cena','rapida']::text[]),
    ('920dba03-3537-57b8-969d-51bb4102cb03', 'Pimientos rellenos de pavo', '⏱ 40 min · De Cero a Ceto.

Antes de empezar: Cortar finamente o machacar el ajo. Cortar finamente la cebolla. Rallar el queso parmesano.

1. Precalentar el horno a 180°C y preparar la bandeja de horno (si no es antiadherente se sugiere colocar papel para hornear en el fondo).
2. Cortar los pimientos por la parte superior (donde sale el tallo) y retirar todas las semillas.
3. Colocar sobre la bandeja de horno.
4. Colocar la sartén a fuego medio-alto y agregar el aceite de oliva.
5. Saltear la cebolla por 2 minutos.
6. Agregar el ajo y el orégano y saltearlo todo por un minuto más.
7. Añadir la carne picada, remover y saltear junto con la cebolla hasta que dore.
8. Añadir sal y pimienta.
9. Agregar la salsa de tomate y el pimentón.
10. Remover todo hasta lograr una consistencia de salsa.
11. Bajar el fuego, tapar y cocinar por 10 minutos más o hasta evaporar gran parte del líquido.
12. Retirar del fuego.
13. Rellenar los pimientos con la carne picada y añadir queso parmesano por encima.
14. Hornear los pimientos por 20 minutos.
15. Servir.', array['comida','cena']::text[]),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48', 'Hamburguesas Tex-Mex', '⏱ 20 min · De Cero a Ceto.

Antes de empezar: Cortar el tomate en ruedas. Cortar la cebolla en julianas. Cortar el queso en lonchas finas. Obtener las hojas enteras de la lechuga (no cortar). Cortar finamente o machacar el ajo.

1. Mezclar la carne, el chorizo, la mostaza, el ajo, el aceite, la sal y la pimienta en el bol.
2. Precalentar la sartén por 2-3 minutos a fuego medio-alto con un poco de aceite.
3. Hacer dos bolas con la carne y dar forma a las hamburguesas con las manos húmedas.
4. Si las prefieres más pequeñas haz tres.
5. Colocar las hamburguesas en la sartén y cocinar 5 minutos por cada lado o hasta que comiencen a dorar.
6. Pasar a un plato y mientras estén calientes colocar el queso cheddar por encima (en lonchas o rallado).
7. Servir sobre las hojas de lechuga, colocar por encima una rueda de tomate y cebolla.
8. Añadir un poco de Ceto-kétchup y/o mayonesa.', array['comida','cena']::text[]),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8', 'Hamburguesas de salmón envueltas con jamón', '⏱ 20 min · De Cero a Ceto.

Antes de empezar: Cortar el salmón en cubos de 1-2 cm. Cortar el cebollino en aros pequeños.

1. Precalentar el horno a 200°C y preparar la bandeja de horno (si no es antiadherente se sugiere colocar papel para hornear en el fondo).
2. Procesar el salmón crudo hasta que la carne quede gruesamente molida (ver observaciones).
3. Mezclar en el bol el salmón procesado, el huevo, el queso, el cebollino, el ajo, la sal, la pimienta y las especias.
4. Hacer dos bolas de carne picada de salmón (aproximadamente 70-100g cada una) y aplastar (1-2cm de ancho) con las manos.
5. Colocar las hamburguesas sobre la bandeja de horno.
6. Envolver todo el perímetro de las hamburguesas con las tiras de jamón.
7. Si es necesario, colocar un palillo de madera para sostener el jamón.
8. Hornear entre 15 y 20 minutos.
9. Servir.', array['comida','cena']::text[]),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae', 'Merluza con costra de almendras y parmesano', '⏱ 20 min · De Cero a Ceto.

Antes de empezar: Cortar las almendras en trozos pequeños en caso de que no estén fileteadas. Suavizar la mantequilla. Rallar tipo polvo el queso parmesano. Rallar la piel del limón y exprimir para obtener 5ml de zumo o algo menos.

1. Precalentar el horno a 170°C y preparar la bandeja de horno (si no es antiadherente se sugiere colocar papel para hornear en el fondo).
2. Colocar en el bol la mantequilla, las almendras, el queso y la ralladura de limón.
3. Mezclar todo con los dedos hasta obtener una especie de masa.
4. Limpiar el filete de pescado (en caso de ser necesario) y secar con una toalla de papel absorbente.
5. Sazonar con sal y pimienta.
6. Colocar el pescado en la bandeja de horno con la piel hacia abajo y cubrir todo el pescado con la masa de mantequilla y almendras.
7. Hornear entre 10 y 12 minutos (la merluza debe lograr una temperatura interna de 55°C) o hasta que la costra de almendras comience a dorar.
8. Agregar las gotas del zumo de limón y servir inmediatamente.', array['comida','cena']::text[]),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5', 'Guacamole', '⏱ 10 min · De Cero a Ceto.

Antes de empezar: Cortar el tomate en cubos pequeños. Cortar la cebolla finamente. Cortar el cilantro finamente (tallo y hojas). Exprimir el zumo de medio limón.

1. Cortar el aguacate por la mitad.
2. Retirar la semilla (ver observaciones) y sacar la carne con la cuchara.
3. Cortar una mitad del aguacate en trozos pequeños y reservar.
4. Colocar la otra mitad del aguacate en un bol, agregar gotas de zumo de limón, el aceite de oliva, la sal y la pimienta.
5. Machacar todo con un tenedor hasta obtener un puré.
6. Añadir la cebolla y el cilantro.
7. Remover.
8. Agregar el tomate (ver observaciones) y el resto del aguacate.
9. Añadir nuevamente unas gotas de limón, una pizca de sal y pimienta.
10. Remover con el tenedor sin machacar.
11. Servir.', array['extra','rapida']::text[]),
    ('70871448-94ab-59b3-9187-bb7af821b12b', 'Gyros de pollo con tzatziki', '⏱ 30 min · Plan Metamorfosis.

1. Mezcla todos los ingredientes de la marinada: AOVE , ajo, orégano, comino, pimentón, sal y pimienta.
2. Corta las pechugas en cubitos o tiras, añádelo a la marinada y asegúrate de que estén bien cubiertas. Deja marinar en la nevera durante al menos 30 minutos.
3. Mientras tanto, prepara la salsa Tzatziki. Ralla el pepino sin pelar, colócalo en un colador de malla fina y escúrrelo lo más que puedas. Combina el yogur griego, el pepino, el ajo machacado, el zumo de limón, el AOVE y el eneldo en un bol. Mezcla bien y sazona con sal y pimienta al gusto. Refrigera la salsa hasta el momento de servir.
4. Pon a calentar una sartén grande o una parrilla a fuego medio-alto con unas gotas de AOVE. Cocina las tiras de pollo marinadas durante unos 4-5 minutos por cada lado. Cuando el pollo esté cocido y dorado, retíralo del fuego.
5. Mientras se cocina el pollo, corta la cebolla y la lechuga en julianas finas, el tomate en cuartos, y las aceitunas en aros.
6. Calienta los panes de pita o tortillas en una sartén o parrilla.
7. Para armar los gyros, coloca las tiras de pollo en el centro de cada pita o tortilla. Agrega el tomate, la cebolla, la lechuga y aceitunas negras si lo deseas.
8. Finalmente, añade la salsa Tzatziki por encima o como acompañamiento.

Variantes: Cambia el pollo por pavo o cordero. En vez de pan pita o tortillas puedes hacerlo en forma de brocheta o acompañando con una ensalada.', array['comida','cena']::text[]),
    ('63397dbc-6308-5975-b829-1f7617cd382d', 'Musaka', '⏱ 60 min · Plan Metamorfosis.

1. Lava bien las berenjenas y córtalas en láminas longitudinales de 1/2 centímetros aproximadamente. Colócalas sobre una rejilla o sobre toallas de papel absorbente y añádeles una pizca de sal. Déjalas por 30 minutos.
2. Pela las patatas y córtalas del mismo modo que las berenjenas. Cuécelas 5-7 minutos en agua hirviendo con sal (que queden duritas) o 3 minutos en el microondas. Escurre y coloca sobre un plato con papel absorbente para retirarles la humedad.
3. Mezcla la carne de cerdo y la de ternera y salpimiéntala.
4. Corta finamente la cebolla, el pimiento y el ajo o tritúralos con la ayuda del procesador de alimentos (sin batirlos). Luego sofríelos en una sartén grande a fuego medio con el AOVE hasta que comiencen a ablandar. Agrega el orégano, el tomillo, el comino y la canela, sofríe por 30 segundos más.
5. Añade la carne removiendo continuamente para que quede suelta, sofríe por 2 minutos. Añade el tomate troceado con líquido y todo, el tomate concentrado, el sirope de dátil, el vinagre y 150-200ml de agua. Remueve bien, tapa y deja que se cocine a fuego medio bajo por 10 minutos. Destapa y deja que se cocine hasta que se haya evaporado toda la parte líquida. Finalmente ajusta la sal, retira del fuego y reserva.
6. Enjuaga la sal de las berenjenas y sécalas bien con un paño de cocina. Colócalas con cuidado en un plato y cocínalas en el microondas por 3 minutos a potencia media (también las puedes poner 20 minutos en el horno).
7. Para la bechamel, coloca una olla pequeña a fuego medio alto con la bebida de almendras y caliéntala sin que llegue a hervir. Añade la mantequilla, la pizca de sal, la pimienta y la nuez moscada y remueve hasta derretir la mantequilla. Diluye el kuzu en el agua fría y agrégalo sin dejar de remover. La salsa espesará cuando todo comience a hervir. Retira del fuego cuando aún esté líquida porque continuará espesando con el calor.
8. Para armar la Musaka engrasa una fuente para horno de 20X20 o 25X19cm aproximadamente. Primero coloca una capa de patatas cocidas, luego añade una capa fina de guiso de carne. Encima coloca una capa de berenjenas y sobre esta, guiso de carne y así sucesivamente terminando con las berenjenas. El número de capas dependerá del tamaño del molde.
9. Distribuye toda la bechamel y el queso sobre la última capa.
10. Precalienta el horno a 180°C con ventilador. Mete la Musaka al horno y cocina por 15 minutos o hasta que comience a dorar. Saca del horno y deja reposar unos 10 minutos antes de servir.

Variantes: Puedes utilizar solomillo de pavo o cordero y cambiar las berenjenas por calabacín. Para una versión vegetariana puedes cambiar la carne por lentejas cocidas.', array['comida','batch']::text[]),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82', 'Spanakopita (empanadillas de espinacas y queso)', '⏱ 40 min · Plan Metamorfosis.

1. Para el relleno corta la cebolla finamente. Desmenuza el queso feta con un tenedor y reserva.
2. Coloca una sartén mediana a fuego medio alto y agrega el AOEV. Cuando el aceite esté caliente, añade la cebolla y cocina hasta que ablande. Añade el eneldo y el ajo machacado y remueve 30 segundos más.
3. Agrega la espinaca y mézclala con la cebolla hasta que las hojas se ablanden. Si no caben todas las hojitas de una vez en la sartén, ve añadiéndolas por partes hasta incorporarlas completamente.
4. Finalmente añade el queso feta, el parmesano, los piñones tostados, una pizca de sal y pimienta al gusto (recuerda que el queso es salado). Cocina todo a fuego alto sin dejar de remover hasta evaporar todo el líquido que desprenden las espinacas y el queso. Retira del fuego y coloca las espinacas sobre un colador de malla fina para que continúen escurriendo y enfríen.
5. Derrite la mantequilla en el microondas por 30 segundo a baja potencia.
6. Coloca una lámina de masa filo y píntala con la mantequilla ayudándote con una brocha de cocina. Coloca otra lámina encima y píntala también.

Variantes: Cambia las espinacas por acelgas o kale. En vez de masa filo puedes usar las masas de empanadillas normales para ahorrar tiempo sigue las instrucciones del empaque.', array['cena']::text[]),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c', 'Crema de calabacín y guisantes', '⏱ 20 min · Plan Metamorfosis.

1. Corta la cebolla, el ajo y el calabacín en trozos medianos. Coloca una olla mediana a calentar a fuego medio con el AOVE. Cuando el aceite haya calentado un poco, agrega la cebolla y el ajo y sofríe moviendo regularmente por 1 minuto.
2. Agrega los calabacines, los guisantes, el caldo y la sal. Remueve todo y espera que hierva. Luego baja la temperatura hasta que el caldo quede burbujeando muy suavemente.
3. Tapa la olla y deja cocinar 7 minutos más o hasta que los calabacines estén blandos. Retira del fuego y agrega las ramitas de cilantro. Deja que enfríe.
4. Cuando el caldo alcance temperatura ambiente bate con una batidora de brazo o en una batidora americana y bate hasta lograr una textura de crema sin grumos.
5. Pasa la crema de nuevo a la olla. Prueba y rectifica el punto de sal si es necesario. Lleva a hervor nuevamente. Si quedó muy líquida déjala hervir unos minutos más, removiendo continuamente para que se reduzca el líquido, y si quedó muy espesa agrega un poquito más caldo o agua.
6. Apaga el fuego y deja reposar 5 minutos con la olla tapada. Durante este tiempo escurre los berberechos.
7. Sirve la mitad de la crema y guarda la otra porción para otro día. Añade los berberechos, algo de pimienta al gusto y sirve inmediatamente.

Variantes: Cambia los guisantes por edamames y el calabacín por espinacas. Sustituye los berberechos por taquitos de jamón o tofu.', array['comida','cena']::text[]),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c', 'Gachas overnight proteicas', '⏱ 5 min · Plan Metamorfosis.

1. En una botella tipo shaker o mezcladora añade el queso batido, la leche, el cacao en polvo y el edulcorante. Bate hasta tener una especie de leche chocolatada.
2. Corta en trozos el chocolate y las avellanas.
3. Distribuye la avena en un vaso de boca ancha o en un envase de vidrio con tapa. Luego añade la leche chocolatada hasta sobrepasar un poquito los copos y remueve con una cuchara.
4. Agrega los trozos de chocolate y las avellanas sobre los copos húmedos sin presionar para que queden en la superficie de la avena. Finalmente coloca los arándanos.
5. Coloca la tapa (para que no coja el olor de los alimentos de la nevera) y mete a la nevera durante toda la noche (o al menos 4 horas) para que los copos absorban el líquido y ablanden. Tendrás el desayuno listo al levantarte.
6. Si te gusta la avena más líquida añade un poco más de leche en la preparación. En este caso es mejor añadir primero la fruta y después los frutos secos para que no se humedezcan y se mantengan crocantes.
7. Versión exprés: Compra las gachas overnights de marcas comerciales y solam almendras y los toppings. Otra opción es comprar la leche de mezclar con la avena y resto de toppins.

Variantes: Puedes cambiar el queso batido por leche o agua con 15g de proteína de suero o vegana. Cambia los frutos rojos por otra fruta.', array['desayuno']::text[]),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3', 'Solomillo de cerdo con acelgas y garbanzos', '⏱ 15 min · Plan Metamorfosis.

1. Corta finamente el ajo, escurre y corta los pimientos en trozos. Lava, seca y corta las acelgas en caso de que las hayas comprado enteras.
2. Seca el solomillo con hojas de papel absorbente y salpimiéntalo muy bien por todos lados. Si es muy grueso puedes cortarlo en filetes para reducir el tiempo de cocción.
3. Pon una sartén mediana a calentar a fuego alto con la mitad de AOVE. Cuando haya calentado bien añade el lomo y dóralo por todos lados, si el lomo esta entero este proceso tardará algo más.
4. Cuando el solomillo haya dorado pásalo a un plato y baja el fuego de la sartén (espera que enfríe un poco).
5. Añade el resto de AOVE, el ajo, el pimiento y el comino, y cocina removiendo continuamente por unos segundos. Añade los garbanzos con parte de su líquido, las acelgas, una pizca de sal y el caldo (o dos cucharadas de agua). Deja que todo se cocine durante 2 minutos removiendo de vez en cuando hasta que las acelgas se marchiten.
6. Abre un espacio en el centro de la sartén y vuelve a colocar el solomillo con todos sus jugos (que quede tocando directamente la superficie de la sartén). Tapa y deja que se cocine a fuego medio bajo removiendo ocasionalmente hasta que la carne este cocida por dentro.
7. Retira del fuego y deja reposar tapado por 2 minutos. Sirve los garbanzos y las acelgas con la mitad del solomillo de cerdo. Añade sal y unas gotas de zumo de limón si deseas al momento de servir. Consume todos los garbanzos y guarda la mitad del solomillo cocido para otro día.
8. Versión exprés: Corta el lomo en trozos tamaño bocado y saltéalo junto con el ajo. ingredientes, remueve, tapa y deja que se cocine todo junto por 5

Variantes: Cambia el solomillo por otro corte magro de carne de tu preferencia, seitán o tofu para una versión vegana.', array['comida','cena','rapida']::text[]),
    ('f03428bb-fc20-5c89-8d96-21e67e894724', 'Ensalada griega con sardinillas', '⏱ 10 min · Plan Metamorfosis.

1. Corta los tomates cherry por la mitad y el pepino en trozos de tamaño similar. Corta el pimiento en cubos pequeños y la cebolla morada en juliana.
2. Corta o deshaz con la mano el queso feta y resérvalo para el final de la preparación.
3. Mete el diente de ajo sin pelar 20 segundos en el microondas. Luego pélalo y en un bol machácalo junto con una pizca de sal y el zumo de limón.
4. Mezcla en una ensaladera el pepino, la cebolla, el pimiento, los tomates, las aceitunas y las lechugas. Agrega el aderezo y remueve con un tenedor o con unas pinzas (si no la vas a consumir inmediatamente no la adereces y consérvala tapada en la nevera).
5. Añade el queso y el orégano a la ensaladera y vuelve a remover todo.
6. Escurre bien las sardinillas y colócalas sobre la ensalada al momento de servir.

Variantes: Cambia las sardinillas por bonito, caballa o mejillones.', array['comida','cena','rapida']::text[]),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827', 'Tostada de aguacate y huevo', '⏱ 7 min · Plan Metamorfosis.

1. Pela el aguacate, ponlo en un bol y machácalo con un tenedor, añade unas gotas de zumo de limón, una pizca de sal y pimienta al gusto.
2. Coloca el pan en una plancha o tostador y dóralo al gusto por ambos lados, Mientras tanto prepara el huevo a la plancha en una sartén antiadherente engrasada con AOVE y cocina hasta que comience a cuajar la yema (si te gusta más cocida déjala más tiempo).
3. Unta el pan con la crema de aguacate y coloca encima el huevo. Puedes añadir encima o consumir aparte el queso cottage.
4. Esparce las semillas y una pizca de sal y pimienta sobre el huevo y consume inmediatamente. Acompaña con rúcula o tomates cherry.', array['desayuno','rapida']::text[]),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974', 'Curry de solomillo de cerdo y arroz basmati', '⏱ 10 min · Plan Metamorfosis.

1. Corta el solomillo de cerdo cocido en cubos tamaño bocado. Si no tienes restos, corta el solomillo de cerdo crudo en cubos, salpimiéntalo y dóralo en una sartén la plancha. Reserva aparte.
2. Corta finamente la cebolla, el ajo y el jengibre si es fresco. Corta el pimiento rojo en trozos pequeños y también las espinacas si están enteras.
3. Coloca una sartén a calentar a fuego medio con el AOVE. Añade la cebolla, el ajo y el jengibre y saltéalos por 15 segundos sin dejar de remover. Luego añade el curry molido y el pimiento rojo y saltea todo por 15 segundos más. Finalmente agrega las espinacas y rehógalas en el sofrito.
4. Añade el solomillo, la bebida de almendras, la salsa de soja, el endulzante y algo más de curry si hace falta. Remueve bien, lleva todo a un ligero hervor y deja que se cocine por 3 minutos. Si te gusta el curry más líquido añade un poco más de bebida de almendras o agua. Si te gusta más espeso déjalo hervir unos minutos más.
5. Apaga el fuego, agrega el queso y remueve bien hasta integrarlo en el curry. Tapa y deja reposar unos minutos mientras calientas el arroz basmati en el microondas.
6. Sirve el curry junto con el arroz y esparce cilantro cortadito por encima.

Variantes: Sustituye el queso por yogur. Puedes cambiar el cerdo por pollo o tofu.', array['comida','cena','rapida']::text[]),
    ('a5e1f765-e765-56e8-9b22-fe251a121378', 'Ensalada de invierno con pavo', '⏱ 10 min · Plan Metamorfosis.

1. Corta la cebolla en julianas finas. Pela la zanahoria y con el mismo pelador saca cintas de zanahoria hasta terminarla.
2. Corta la naranja por la mitad. Una mitad pélala con un cuchillo y luego córtala en ruedas o trozos pequeños. Exprime la otra mitad, extrae el zumo y ralla un poco de su piel para usar en el aderezo.
3. Mezcla todos los ingredientes del aderezo en un bote pequeño con tapa. Tapa y bate vigorosamente hasta que emulsione.
4. Coloca las espinacas, la zanahoria y la cebolla en una ensaladera. Añade la mitad del aderezo y mezcla bien. Luego agrega la naranja y mezcla con el resto de los vegetales. No aderezar si no la vas a consumir inmediatamente.
5. Calienta un poco las pechugas de pavo en el microondas, córtalas en láminas o daditos y añádelas sobre la ensalada. Esparce el resto del aderezo, las almendras y la sal al gusto.
6. Versión exprés: Cambia el pavo por pechuga de pollo en conserva o envasada com verduras lista para servir tipo 4 estaciones.

Variantes: Añade lombarda o kale, cambia la naranja por pomelo o mandarina. Sustituye el pavo por pollo o tofu a la plancha.', array['comida','cena','rapida']::text[]),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df', 'Frittata de salmón y espinacas', '⏱ 30 min · Plan Metamorfosis.

1. Corta la cebolla en julianas y las espinacas en trozos si hace falta.
2. Coloca una sartén pequeña antiadherente a fuego medio y añade el AOVE. Cuando el aceite haya calentado agrega la cebolla y sofríela por 1 minuto. Luego agrega las espinacas y cocina removiendo hasta que ablanden (si no caben todas de una vez añádelas en tandas).
3. Escurre la conserva de salmón y desmenúzalo. Añádelo a la sartén y remueve hasta integrarlo con la cebolla y las espinacas. Baja el fuego al mínimo posible y distribuye el sofrito en el fondo de la sartén.
4. Bate en un bol los huevos con el queso batido, la sal y la pimienta. Viértelos en la sartén y remueve un poco para que cubra el sofrito. A continuación, esparce el queso feta desmenuzado por encima de los huevos.
5. Tapa (dejando un poquito abierto) y cocina a fuego bajo por 10-15 minutos o hasta que la tortilla este casi cuajada (el tiempo dependerá del grosor de la tortilla). Luego voltea la tortilla y cocina por 1 o 2 minutos más destapada para que termine de cuajar.
6. Sirve la mitad de la tortilla y guarda la otra para el día siguiente. Acompaña con una ensalada verde.

Variantes: Cambia las espinacas por espárragos, bimis, brócoli o añade la verdura que quieras. Cambia el salmón por taquitos de jamón, bacon o tofu.', array['comida','cena']::text[]),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631', 'Donuts saludables con chocolate negro', '⏱ 25 min · Plan Metamorfosis.

1. Precalienta el horno a 180°C con aire (si es de convección). Engrasa un molde para donuts o recipiente apto para microondas con un poco de mantequilla o aceite de coco.
2. En un bol mezcla el huevo, el queso batido, el extracto de vainilla, el vinagre de manzana y el edulcorante. Bate hasta que tengas una mezcla homogénea y el edulcorante esté disuelto.
3. Añade la harina de avena, la de almendras, el polvo de hornear, el bicarbonato y una pizca de sal e integra todo removiendo con una espátula.
4. Vierte la mezcla en el molde para donuts llenando cada uno hasta la mitad (puedes ayudarte con una cuchara). Luego da unos golpecitos con el molde sobre la superficie de trabajo para que la masa se asiente.
5. Mete al horno por 20 minutos o hasta que los donuts estén inflados y dorados. Considera que el tiempo dependerá de la profundidad del molde y de la potencia del horno.
6. Mientras se hornean derrite el chocolate en microondas en tandas de 30 segundos para evitar que se queme. Puedes añadirle la mantequilla o el aceite de coco si te sobró luego de engrasar los moldes.
7. Saca los donuts del horno y déjalos enfriar un poco antes de desmoldarlos. Colócalos en una rejilla y esparce sobre ellos el chocolate derretido con una cuchara. También puedes sumergir parte de su superficie en el chocolate y esparcir coco o granillos de almendras al gusto. Otra opción es barnizar un poco con miel y espolvorear algo de harina de almendras.
8. Versión exprés: Si el molde es de silicona puedes meterlas en el microondas por 2 no se cocinen uniformemente.

Variantes: Para donuts de chocolate puedes añadir chocolate 100% molido a la mezcla y un pudding proteico de chocolate en vez del queso batido.', array['extra']::text[]),
    ('57516c74-b253-5358-ac37-6a3986414978', 'Pad thai de gambas y tofu', '⏱ 20 min · Plan Metamorfosis.

1. Pela y corta finamente el ajo. Corta en aros la parte verde de la cebolleta. Corta en aritos la guindilla si la usas.
2. Seca con toallas de papel absorbente las gambas y salpimiéntalas.
3. Escurre bien el tofu y córtalo en dados de tamaño similar a las gambas.
4. Parte el huevo en un bol y bátelo ligeramente con un tenedor.
5. Enjuaga y escurre en un colador los brotes de soja si son de bote.
6. Prepara los fideos de arroz según las indicaciones del empaque, evita que se sobre cocinen o quedarán pegajosos. Añade agua fría para detener la cocción, escurre, y reserva.
7. Mezcla todos los ingredientes del aderezo en un bote pequeño con tapa. Tapa y bate vigorosamente hasta emulsionar.
8. Mientras se hacen los fideos coloca una sartén grande o wok a calentar a fuego alto con la mitad del AOVE. Cuando caliente añade el ajo, el jengibre y la guindilla y saltea todo sin dejar de remover por 10 segundos o hasta que comience a soltar aroma.
9. Añade la otra mitad del aceite, agrega las gambas y el tofu y saltea hasta que las gambas tomen color rosado. En este momento añade los fideos y mezcla.
10. Aparta todo a un lado de la sartén y añade el huevo batido en el lado vacío. Deja que se cocine por 20 segundos, luego remueve combinando con los fideos, las gambas y el tofu.
11. Esparce el aderezo y remueve para que se impregnen los fideos. A continuación, añade los brotes de soja y la cebolleta y sigue salteando todo por 30 segundos más. Agrega los cacahuates partidos y retira del fuego.
12. Sirve la mitad del Pad Thai en un plato hondo con más cacahuetes y las hojas de cilantro y guarda la otra porción para el día siguiente.
13. Versión exprés: Puedes cambiar el Pad Thai por un salteado de verduras de work congeladas comercial y las salteadas con las gambas, tofu y el huevo batido.

Variantes: Puedes cambiar las gambas por cubitos de pollo, pavo, cerdo o carne y utilizar otras verduras más al gusto como zanahorias, pimientos, etc. Puedes añadir picante a tu gusto.', array['comida','cena']::text[]),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5', 'Lubina al horno con patatas y picada', '⏱ 35 min · Plan Metamorfosis.

1. Lava y pela la patata. Córtala en ruedas de 0,5cm a 1cm de espesor. Coloca las ruedas en un envase apto para microondas con una cucharadita de agua y cocínalas tapadas a máxima potencia por 5 minutos. También las puedes hervir. No importa que queden un poquito crudas porque se terminaran de cocinar en el horno con la lubina.
2. Mientras se hacen las patatas, añade a un mortero o bol un diente de ajo machacado, el AOVE, el zumo de limón, las avellanas, una pizca de sal y el perejil cortadito. Machaca por unos minutos hasta tener una especie de pasta (también puedes meter todo en un procesador de alimentos).
3. Precalienta el horno a 200°C y prepara una bandeja de horno con papel para hornear si no es antiadherente (fíjate que la lubina entre en la bandeja).
4. Seca bien la lubina con toallas de papel absorbente y salpimiéntala.
5. Coloca la lubina sobre la bandeja de horno y úntala con la mezcla del bol. Luego distribuye las patatas precocidas a su alrededor. Hornea por 8-10 minutos a 190°C. El tiempo dependerá del tamaño y de la temperatura inicial de la lubina.
6. Saca del horno y sirve la lubina con las patatas y una pizca de sal al gusto.

Variantes: Puedes intercambiar la lubina por dorada, corvina o salmón. Cambia las patatas por boniatos o vegetales de preferencia.', array['comida']::text[]),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa', 'Ensalada fácil de legumbres', '⏱ 10 min · Plan Metamorfosis.

1. Corta el pepino y la cebolla en dados pequeños, los tomates y las aceitunas por la mitad y el perejil finamente.
2. En un bol mezcla los garbanzos escurridos (o la pasta), el pepino, la cebolla, los tomates, las aceitunas, el perejil y los brotes si los usas. Añade el bonito escurrido y adereza con zumo de limón, sal y pimienta al gusto.
3. Remueve un poco para que el AOVE de las sardinillas impregne el resto de la ensalada. Sirve y consume inmediatamente.

Variantes: Añade las verduras que te queden en la nevera o las que más te gusten: aguacates, champiñones, brócoli, bimis, espárragos, etc.', array['comida','cena','rapida']::text[]),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b', 'Galletas crujientes de almendras y coco', '⏱ 20 min · Plan Metamorfosis.

1. Precalienta el horno a 180°C y forra una bandeja para hornear con papel de horno.
2. Mezcla en un bol las almendras y el coco.
3. Bate el huevo junto con el endulzante con un batidor manual (tipo globo) o con la varilla de una batidora hasta que esté un poco firme y el endulzante se haya disuelto.
4. Añade la ralladura, las almendras y el coco a las claras y mezcla bien con una cuchara.
5. Coloca 4 cucharadas de la mezcla separadas entre si sobre la bandeja de horno y aplástalas un poco con la ayuda de una cuchara o tenedor.
6. Hornea entre 15 minutos o hasta que comiencen a dorar. Saca del horno y espera que enfríen bien antes de moverlas.

Variantes: Báñalas con chocolate derretido (registra estas calorías adicionales).', array['extra']::text[]),
    ('387c9599-865a-5df2-befc-4714376891b4', 'Batido de café moka', '⏱ 5 min · Plan Metamorfosis.

1. Añade todos los ingredientes a la batidora menos el hielo.
2. Bate a velocidad alta.
3. Añade el hielo en función de cuan espeso o frío prefieras el batido. Si te queda muy espeso agrégale un poquito más de agua y bate nuevamente.

Variantes: Si eres intolerante a la lactosa puedes usar alternativas de lácteos deslactosados o sustituir por productos vegetales similares (sin azúcar). También puedes intercambiar el yogur por kéfir.', array['desayuno','rapida']::text[]),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43', 'Gachas overnight golden milk', '⏱ 5 min · Plan Metamorfosis.

1. En una botella tipo shaker o mezcladora añade el queso, la bebida de almendras, la cúrcuma, la canela y el edulcorante. Bate hasta tener una especie de leche dorada.
2. Corta en trozos los orejones y las almendras.
3. Distribuye la avena en un vaso de boca ancha o en un envase de vidrio con tapa. Luego añade la leche dorada hasta sobrepasar un poquito los copos y remueve con una cuchara.
4. Agrega los trozos de orejones y las almendras sobre los copos húmedos sin presionar para que queden en la superficie de la avena. Finalmente coloca las frambuesas.
5. Coloca la tapa (para que no coja el olor de los alimentos de la nevera) y mete a la nevera durante toda la noche (o al menos 4 horas) para que los copos absorban el líquido y ablanden. Tendrás el desayuno listo al levantarte.
6. Si te gusta la avena más líquida añade un poco más de bebida de almendras en la preparación. En este caso es mejor añadir primero la fruta y después los frutos secos para que no se humedezcan y se mantengan crocantes.
7. Versión exprés: Compra las gachas overnights de marcas comerciales y solam almendras y los toppings. Otra opción es comprar la leche de la avena y resto de toppins.

Variantes: Puedes cambiar el queso batido por yogur de coco, leche o agua con 15g de proteína de suero o vegana. Cambia los frutos rojos por otra fruta.', array['desayuno']::text[]),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d', 'Chuletas de cerdo al romero con boniato asado', '⏱ 30 min · Plan Metamorfosis.

1. Lava el boniato. Fórralo bien con papel de aluminio y mete al horno a 200ºC por 25 minutos, estará listo cuando puedas atravesarlo fácilmente con la punta de un cuchillo. El tiempo de horneado dependerá del tamaño del boniato. Puedes cortarlo por la mitad para que se haga más rápido
2. Corta el romero finamente si es fresco. Suaviza la mantequilla para untar a la chuleta (dejándola a temperatura ambiente un tiempo o calentándola 5-10 segundos en el microondas)
3. Quita con un cuchillo algún exceso de grasa del borde de la chuleta y salpimiéntala bien.
4. Coloca una sartén antiadherente a calentar a fuego alto con el AOVE. Cuando esté bien caliente cocina la chuleta 2 minutos por cada lado hasta dorar.
5. Cuando esté dorada, baja el fuego y agrega encima la mantequilla y el romero. Tapa la sartén y deja que se cocine por 3 minutos más, dándole la vuelta en el medio de la cocción.
6. Pasa la chuleta a un plato y dejar reposar tapada por 1 minuto. Sírvela con unas gotas de limón y con el boniato asado abierto por la mitad.

Variantes: Cambia la chuleta por medallones de lomo grueso. Se puede utilizar otra hierba aromática como tomillo, orégano o mejorana.', array['comida','cena']::text[]),
    ('204918bc-9363-5974-867f-2c52bf0e1192', 'Frittata de chorizo, brócoli y cheddar', '⏱ 30 min · Plan Metamorfosis.

1. Corta el brócoli en flores pequeñas, corta la cebolla y el pimiento en daditos.
2. Quítale la piel al chorizo para obtener su carne y córtala en trocitos. Ralla el queso cheddar si hace falta.
3. Mete el brócoli en un bol apto para microondas y cocínalo en el microondas tapado por 3 minutos (puedes comprar el brócoli en bolsa y cocinar en la misma bolsa)
4. Coloca una sartén pequeña antiadherente a fuego medio y añade el AOVE. Cuando el aceite haya calentado, agrega el chorizo y saltéalo hasta que comience a soltar su propia grasa. Añade la cebolla y el pimiento y cocina removiendo constantemente por 1 minuto.
5. Añade el brócoli y salteálo junto con la cebolla, el pimiento y el chorizo. Baja el fuego al mínimo posible y distribuye el sofrito en el fondo de la sartén.
6. Bate en un bol los huevos con el queso batido, el queso cheddar, la sal y la pimienta. Viértelos en la sartén y remueve un poco para que cubra el sofrito.
7. Tapa (dejando un poquito abierto) y cocina a fuego bajo por 10-15 minutos o hasta que la tortilla esté cuajada (el tiempo dependerá del grosor de la tortilla). Luego voltea la tortilla y cocina por 1 o 2 minutos más destapada para que termine de dorar y cuajar.
8. Sirve la mitad de la tortilla y guarda la otra para el día siguiente. Acompaña con una ensalada verde. NOTA: Si la sartén es apta para horno puedes hornear la tortilla en la pro cuajado. También puedes pasar la mezcla del huevo con el sofrito hornear.

Variantes: Cambia el brócoli por espárragos, bimis, o añade la verdura que quieras. Sustituye el chorizo por bacon ahumado, taquitos de jamón o de pavo.', array['comida','cena']::text[]);
  delete from _imp i where exists (select 1 from recipes r where r.household_id = h and (r.id = i.id or lower(r.name) = lower(i.name)));
  insert into recipes(id, household_id, name, body, tags, favorite, created_by)
  select id, h, name, body, tags, false, 'Adri' from _imp;

  insert into recipe_ingredients(id, household_id, recipe_id, product_id, qty, unit, raw, sort)
  select gen_random_uuid(), h, v.rid, (select id from products p where p.household_id = h and lower(p.name) = lower(v.prod) limit 1), v.qty, v.unit, v.raw, v.sort
  from (values
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Huevos', 3.0::numeric, null::text, '3 huevos', 0),
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Tomate', 80.0::numeric, 'g', '80g de tomate (uno mediano)', 1),
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Cebolla', 30.0::numeric, 'g', '30g de cebolla', 2),
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Pimiento verde', 20.0::numeric, 'g', '20g de pimiento verde (opcional)', 3),
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva', 4),
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Cilantro', 5.0::numeric, null::text, '5-10 hojitas de cilantro (opcional)', 5),
    ('c14847e0-cb45-500c-bea0-8ad2128a09d5'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 6),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Salmón', 200.0::numeric, 'g', '200g de lomo de salmón con piel', 0),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Judías verdes', 150.0::numeric, 'g', '150g de judías verdes', 1),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Cebolla morada', 20.0::numeric, 'g', '20g de cebolla roja', 2),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Limón', 0.5::numeric, null::text, '½ limón (zumo y piel)', 3),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Salsa de soja', 30.0::numeric, 'ml', '30ml de salsa de soja (estilo Tamari)', 4),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Miel', 10.0::numeric, 'g', '10-15g de miel', 5),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo (o 0,5g de ajo molido)', 6),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Semillas de sésamo', 5.0::numeric, 'g', '5g de semillas de sésamo', 7),
    ('39367d51-b7e8-5d52-b891-ddb016712185'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 8),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Huevos', 3.0::numeric, null::text, '3 huevos', 0),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Espinacas', 50.0::numeric, 'g', '50g de espinaca', 1),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Cebolla', 30.0::numeric, 'g', '30g de cebolla', 2),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Queso feta', 30.0::numeric, 'g', '30g de queso de queso feta o de cabra fresco', 3),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Mantequilla', 10.0::numeric, 'g', '10g de mantequilla sin sal fría', 4),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva', 5),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Nueces', 10.0::numeric, 'g', '10g de nueces o 5g de piñones', 6),
    ('f3607089-875d-513a-a409-4fc542b7cfa0'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta negra al gusto', 7),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Fideos de arroz', 50.0::numeric, 'g', '50 g de pasta fina de arroz (pesada en seco)', 0),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Gambas', 170.0::numeric, 'g', '170-200 g de gambas peladas y cocidas', 1),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Zanahoria', 70.0::numeric, 'g', '70 g de zanahoria', 2),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Pimiento rojo', 30.0::numeric, 'g', '30 g de pimiento rojo', 3),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Ensaladas', 80.0::numeric, 'g', '80 g de hojas de lechuga', 4),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Hierbabuena', 2.0::numeric, 'g', '2 g de hojas de hierbabuena', 5),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Cilantro', 2.0::numeric, 'g', '2 g de hojas de cilantro', 6),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Cebolleta', 2.0::numeric, 'g', '2 g de cebollino', 7),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Aguacate', 100.0::numeric, 'g', '100 g de aguacate (opcional)', 8),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Papel de arroz', 6.0::numeric, null::text, '6-8 hojas redondas de papel de arroz (de 22 cm de diámetro)', 9),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Salsa de soja', 60.0::numeric, 'ml', '60 ml de salsa de soja (sin gluten)', 10),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, null::text, 40.0::numeric, 'ml', '40 ml de agua tibia', 11),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Crema de cacahuete', 30.0::numeric, 'g', '30 g de crema de cacahuete', 12),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Edulcorante', 5.0::numeric, 'g', '5 g de azúcar de coco (o endulzante)', 13),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Vinagre', 20.0::numeric, 'ml', '20 ml de vinagre de arroz o de manzana', 14),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo machacado', 15),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Aceite de sésamo', 5.0::numeric, 'ml', '5 ml de aceite de sésamo', 16),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Guindilla', 1.0::numeric, null::text, '1 guindilla o hojuelas de pimentón picante (opcional)', 17),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Pimienta', null::numeric, null::text, 'Pizca de pimienta negra', 18),
    ('695a8400-63d5-54c4-9ff1-fcc1e41f80c6'::uuid, 'Cacahuetes', 5.0::numeric, 'g', '5 g de cacahuetes tostados', 19),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Garbanzos cocidos', 70.0::numeric, 'g', '70g de garbanzos cocidos y escurridos', 0),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Salmón ahumado', 100.0::numeric, 'g', '100g de salmón ahumado', 1),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Espinacas', 70.0::numeric, 'g', '70g de hojas de espinacas baby', 2),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Manzana', 120.0::numeric, 'g', '120g de manzana verde', 3),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Cebolla morada', 30.0::numeric, 'g', '30g de cebolla roja', 4),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Nueces', 10.0::numeric, 'g', '10g de frutos secos combinados (nueces, semillas y pasas)', 5),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Limón', 10.0::numeric, 'ml', '10ml de zumo de limón', 6),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Yogur', 15.0::numeric, 'g', '15g de yogur griego natural', 7),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE', 8),
    ('cbcc6fb6-c002-59be-a5ad-5aa48a5d4eff'::uuid, 'Sal', null::numeric, null::text, 'Sal al gusto', 9),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Bacalao', 400.0::numeric, 'g', '400g de bacalao desalado', 0),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Patata', 350.0::numeric, 'g', '350g de patatas (2 pequeñas)', 1),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Leche', 100.0::numeric, 'ml', '100ml de leche o bebida de almendras', 2),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, null::text, 250.0::numeric, 'ml', '250ml de agua o de caldo de pescado', 3),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Mantequilla', 15.0::numeric, 'g', '15g de mantequilla sin sal', 4),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Cebolla', 100.0::numeric, 'g', '100g de cebolla blanca', 5),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Laurel', 1.0::numeric, null::text, '1 hoja de laurel', 6),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Tomillo', 0.5::numeric, 'g', '0.5g de tomillo', 7),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Nuez moscada', 0.5::numeric, 'g', '0.5g de nuez moscada (opcional)', 8),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta blanca al gusto', 9),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Queso batido 0%', 50.0::numeric, 'ml', '50ml de queso batido 0%', 10),
    ('bc68b978-adda-58f2-98e2-f5a05244051b'::uuid, 'Parmesano', 40.0::numeric, 'g', '40g de queso parmesano o cheddar rallado', 11),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Pollo', 250.0::numeric, 'g', '250g de pierna o pechuga de pollo con hueso y piel', 0),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Limón', 0.5::numeric, null::text, '1/2 limón (ralladura de piel)', 1),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo', 2),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Romero', null::numeric, null::text, '<1g de romero seco', 3),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Orégano', null::numeric, null::text, '<1g de orégano seco', 4),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Mostaza Dijon', 15.0::numeric, 'g', '15g de mostaza Dijon', 5),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE', 6),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta', 7),
    ('789dc92c-0b7c-5878-87cb-7fcb82ff58eb'::uuid, 'Patata', 150.0::numeric, 'g', '150-200g de patatas', 8),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Jamón serrano', 30.0::numeric, 'g', '30g taquitos de jamón (opcional)', 0),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Aceite', 5.0::numeric, 'ml', '5-10ml de AOVE', 1),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Cebolla', 100.0::numeric, 'g', '100g cebolla blanca', 2),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Ajo', 2.0::numeric, null::text, '2 dientes de ajo (1g de ajo en polvo)', 3),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Caldo de pollo', 750.0::numeric, 'ml', '750ml de caldo de pollo o verduras', 4),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, null::text, 100.0::numeric, 'ml', '100ml de agua', 5),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Judías blancas cocidas', 400.0::numeric, 'g', '400g de alubias blancas ligeramente escurridas', 6),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Pollo', 200.0::numeric, 'g', '200g de pechuga de pollo o restos de pollo horneado desmenuzado', 7),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 8),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Col rizada', 100.0::numeric, 'g', '100g de kale o col rizada o espinacas', 9),
    ('df99bb36-a4f1-534d-845e-3ce9f4fcc5ef'::uuid, 'Parmesano', 20.0::numeric, 'g', '20g de queso parmesano (opcional, 20g cada porción)', 10),
    ('9e360469-3ca1-5be0-a7d2-14d1df918f3d'::uuid, 'Gelatina neutra', 15.0::numeric, 'g', '15-20g de gelatina neutra', 0),
    ('9e360469-3ca1-5be0-a7d2-14d1df918f3d'::uuid, 'Bebida de almendras', 500.0::numeric, 'ml', '500ml de bebida de almendras o leche desnatada', 1),
    ('9e360469-3ca1-5be0-a7d2-14d1df918f3d'::uuid, 'Cacao puro', 40.0::numeric, 'g', '40g de cacao puro en polvo 100%', 2),
    ('9e360469-3ca1-5be0-a7d2-14d1df918f3d'::uuid, 'Edulcorante', 5.0::numeric, 'g', '5-10g de edulcorante', 3),
    ('9e360469-3ca1-5be0-a7d2-14d1df918f3d'::uuid, 'Chocolate negro', 40.0::numeric, 'g', '40g de chocolate para poste 70% sin azúcar', 4),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, 'Harina de maíz precocida', 100.0::numeric, 'g', '100g de harina de maíz precocida', 0),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, null::text, 130.0::numeric, 'ml', '130ml de agua tibia', 1),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, 'Espinacas', 50.0::numeric, 'g', '50g de hojas espinacas', 2),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE suave', 3),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, null::text, 15.0::numeric, 'ml', '15ml de agua', 4),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, 'Sal', 2.0::numeric, 'g', '2g de sal', 5),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, 'Aguacate', 60.0::numeric, 'g', '60g de aguacate + 60g de queso (requesón o queso feta)', 6),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, 'Huevos', 3.0::numeric, null::text, '3 huevos revueltos', 7),
    ('5f074b78-5626-51cb-b188-1d115a3513ec'::uuid, null::text, null::numeric, null::text, 'Reina Pepiada (ver receta)', 8),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Pollo', 100.0::numeric, 'g', '100g de pechuga de pollo sin piel (también puedes utilizar restos de un pollo asado)', 0),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Cebolla', 60.0::numeric, 'g', '60g de cebolla blanca', 1),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Aguacate', 100.0::numeric, 'g', '100g de aguacate maduro', 2),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Guisantes', 30.0::numeric, 'g', '30g de guisantes tiernos en conserva o congelados (opcional)', 3),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Pimiento rojo', 20.0::numeric, 'g', '20g de pimiento rojo (opcional)', 4),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Cilantro', 5.0::numeric, 'g', '5g de cilantro fresco', 5),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta negra al gusto', 6),
    ('9bfaf46c-d1cf-5d0d-a32b-596930170744'::uuid, 'Yogur', 15.0::numeric, 'g', '15g de yogur griego ligero, 7ml AOVE y 5g de mostaza Dijon (o 15g de mayonesa casera o de calidad)', 7),
    ('01a5e65d-41c3-5f1d-b044-66c257c21ed3'::uuid, 'Plátano macho', 250.0::numeric, 'g', '250g de plátano macho maduro (1 unidad mediana)', 0),
    ('01a5e65d-41c3-5f1d-b044-66c257c21ed3'::uuid, 'Mantequilla', 10.0::numeric, 'g', '10g de mantequilla', 1),
    ('01a5e65d-41c3-5f1d-b044-66c257c21ed3'::uuid, 'Queso feta', 60.0::numeric, 'g', '60g de queso feta o mozzarella rallado', 2),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Gambas', 250.0::numeric, 'g', '250g de gambas peladas crudas (o 150g cocidas)', 0),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE suave', 1),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Aceite de sésamo', 10.0::numeric, 'ml', '10ml de aceite de sésamo (o más', 2),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Repollo', 80.0::numeric, 'g', '80g de repollo liso (col blanca)', 3),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Zanahoria', 80.0::numeric, 'g', '80g de zanahoria', 4),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Apio', 30.0::numeric, 'g', '30g de apio', 5),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Cebolleta', 50.0::numeric, 'g', '50g de cebolleta (parte verde y blanca)', 6),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Brotes de soja', 80.0::numeric, 'g', '80g de brotes de soja (frescos o en conserva)', 7),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Caldo de pollo', 150.0::numeric, 'ml', '150ml de caldo de pollo', 8),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Maicena', 5.0::numeric, 'g', '5g de almidón de maíz (maicena) o Kuzu', 9),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Vinagre', 10.0::numeric, 'ml', '10ml de vinagre de arroz (opcional)', 10),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Salsa de soja', 30.0::numeric, 'ml', '30ml de salsa de soja', 11),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Jengibre', null::numeric, null::text, '<1g de jengibre molido', 12),
    ('89d614c3-bdfe-5ca4-94e0-934ffc7d50eb'::uuid, 'Pimienta', null::numeric, null::text, 'Pimienta al gusto', 13),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Brócoli', 60.0::numeric, 'g', '60g de flores de brócoli', 0),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Solomillo de ternera', 160.0::numeric, 'g', '160g de filetes de ternera para plancha', 1),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo', 2),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Jengibre', 15.0::numeric, 'g', '15g de jengibre o (<1g de jengibre molido)', 3),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Cebolleta', 30.0::numeric, 'g', '30g de cebolleta', 4),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Vinagre', 10.0::numeric, 'ml', '10ml de vinagre de arroz', 5),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Salsa de soja', 20.0::numeric, 'ml', '20ml de salsa de soja', 6),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Miel', 10.0::numeric, 'ml', '10ml de miel (o 8g de azúcar)', 7),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Maicena', 5.0::numeric, 'g', '5g de almidón de maíz (maicena)', 8),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE suave o aceite de sésamo', 9),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Cacahuetes', 20.0::numeric, 'g', '20g de cacahuetes o anacardos naturales', 10),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 11),
    ('cb19768c-a3e1-5b38-9048-68c5282896e4'::uuid, 'Comino', null::numeric, null::text, 'Pizca de 5 especias chinas (opcional)', 12),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Huevos', 3.0::numeric, null::text, '3 huevos', 0),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Queso', 30.0::numeric, 'g', '30g de queso gouda', 1),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Champiñones', 50.0::numeric, 'g', '50g de champiñones', 2),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Cebolla', 30.0::numeric, 'g', '30g de cebolla blanca (opcional)', 3),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Mantequilla', 10.0::numeric, 'g', '10g de mantequilla sin sal fría', 4),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva (½ cucharada)', 5),
    ('df8e84f5-1bbc-59d6-9fea-7cc93dd9f644'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 6),
    ('b6a36c95-97fe-519b-a90c-2677fdfcbb8c'::uuid, 'Yogur', 200.0::numeric, 'g', '200g yogur griego natural', 0),
    ('b6a36c95-97fe-519b-a90c-2677fdfcbb8c'::uuid, 'Frutos rojos', 100.0::numeric, 'g', '100-150g de fresas (o frutos rojos)', 1),
    ('b6a36c95-97fe-519b-a90c-2677fdfcbb8c'::uuid, 'Nueces', 30.0::numeric, 'g', '30g de nueces y almendras', 2),
    ('b6a36c95-97fe-519b-a90c-2677fdfcbb8c'::uuid, 'Semillas de chía', 10.0::numeric, 'g', '10-20g de chía', 3),
    ('b6a36c95-97fe-519b-a90c-2677fdfcbb8c'::uuid, 'Canela', null::numeric, null::text, 'Canela al gusto', 4),
    ('55e1425e-a053-5cbe-981e-fee228bd9296'::uuid, 'Boniato', 200.0::numeric, 'g', '200g boniato o camote (1 mediano)', 0),
    ('55e1425e-a053-5cbe-981e-fee228bd9296'::uuid, 'Mantequilla', 10.0::numeric, 'g', '10g de mantequilla', 1),
    ('55e1425e-a053-5cbe-981e-fee228bd9296'::uuid, 'Canela', null::numeric, null::text, 'Canela en polvo', 2),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Coliflor', 200.0::numeric, 'g', '200g de arroz de coliflor (ver receta)', 0),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Huevos', 1.0::numeric, null::text, '1 huevo', 1),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Parmesano', 30.0::numeric, 'g', '30g de queso parmesano', 2),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Cebolleta', 4.0::numeric, 'g', '4g de cebollino', 3),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, null::text, 10.0::numeric, 'g', '10g de lino molido (opcional)', 4),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 5),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Salmón ahumado', 50.0::numeric, 'g', '50g de salmón ahumado', 6),
    ('8789badd-dea7-5dff-bb9e-ccefaa8f4178'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva', 7),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Champiñones', 600.0::numeric, 'g', '600g de champiñones', 0),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Mantequilla', 20.0::numeric, 'g', '20g de mantequilla sin sal', 1),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Cebolla', 100.0::numeric, 'g', '100g de cebolla blanca', 2),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Ajo', 1.0::numeric, null::text, '1-2 dientes de ajo', 3),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Caldo de pollo', 500.0::numeric, 'ml', '500ml de caldo de pollo (o agua)', 4),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Tomillo', 0.5::numeric, 'g', '0.5g de tomillo seco (3g si es fresco)', 5),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Laurel', 1.0::numeric, null::text, '1 hojita de laurel (opcional)', 6),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 7),
    ('6ea3c746-57a0-5bed-be87-e97e590df4ad'::uuid, 'Nata para cocinar', 50.0::numeric, 'ml', '50ml de nata líquida (opcional)', 8),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Calabacín', 100.0::numeric, 'g', '100g calabacín (1 unidad mediana)', 0),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Berenjena', 100.0::numeric, 'g', '100g de berenjena (1 unidad mediana)', 1),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Tomates cherry', 50.0::numeric, 'g', '50g de tomates cherry', 2),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Cebolla morada', 50.0::numeric, 'g', '50g de cebolla morada', 3),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Ajo', 2.0::numeric, null::text, '2 dientes de ajo', 4),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Romero', 3.0::numeric, 'g', '3g de romero fresco (opcional)', 5),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Tomillo', 3.0::numeric, 'g', '3g de tomillo fresco (opcional)', 6),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 7),
    ('9e63ad1d-b39f-5180-a1b8-33415149f9ec'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de aceite de oliva', 8),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Solomillo de ternera', 150.0::numeric, 'g', '150-200g de solomillo de ternera', 0),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Champiñones', 100.0::numeric, 'g', '100g de champiñones', 1),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Cebolla', 50.0::numeric, 'g', '50g de cebolla blanca', 2),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo', 3),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Perejil', 2.0::numeric, 'g', '2g de perejil fresco', 4),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva (½ cucharada)', 5),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Mantequilla', 10.0::numeric, 'g', '10g mantequilla sin sal', 6),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Nata para cocinar', 30.0::numeric, 'ml', '30ml de nata líquida', 7),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Tomillo', 0.5::numeric, 'g', '0.5g de tomillo seco (3g si es fresco)', 8),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, null::text, 10.0::numeric, 'ml', '10ml de agua', 9),
    ('4693ed3f-462c-5e77-b007-1f7b54eea1f4'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 10),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35'::uuid, 'Filetes de lomo de cerdo', 150.0::numeric, null::text, '150–200g de escalopes de lomo de cerdo (en 1 o 2 piezas)', 0),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de aceite de oliva', 1),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo', 2),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35'::uuid, 'Limón', 0.5::numeric, null::text, '½ limón', 3),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35'::uuid, 'Tomillo', 1.0::numeric, 'g', '1g de tomillo fresco (o 0.5g seco)', 4),
    ('f15c6c51-039a-5f0d-8017-fa3fe6771a35'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 5),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Pimiento rojo', 2.0::numeric, null::text, '2 pimientos (rojos, amarillos o verdes)', 0),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Pechuga de pavo', 300.0::numeric, 'g', '300g de pavo picado (molido)', 1),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Ajo', 2.0::numeric, null::text, '2 dientes de ajo', 2),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Cebolla', 50.0::numeric, 'g', '50g de cebolla blanca', 3),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Tomate triturado', 225.0::numeric, 'ml', '225ml de tomate triturado natural (ver observaciones)', 4),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de aceite de oliva (una cucharada)', 5),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Orégano', 3.0::numeric, 'g', '3g de orégano fresco (0.5g en polvo)', 6),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Pimentón', 1.0::numeric, 'g', '1g de pimentón dulce en polvo', 7),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 8),
    ('920dba03-3537-57b8-969d-51bb4102cb03'::uuid, 'Parmesano', 60.0::numeric, 'g', '60g de queso parmesano', 9),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Carne picada de ternera', 300.0::numeric, 'g', '300g de carne picada de vacuno', 0),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Chorizo', 20.0::numeric, 'g', '20g de chorizo (opcional)', 1),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Mostaza Dijon', 15.0::numeric, 'g', '15g de mostaza Dijon (o 3g de pimentón dulce en polvo)', 2),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Ajo', 2.0::numeric, null::text, '2 dientes de ajo', 3),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Aceite', 15.0::numeric, 'g', '15g de aceite de oliva', 4),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 5),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Beicon', 30.0::numeric, 'g', '30g de bacon (opcional)', 6),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Queso cheddar', 50.0::numeric, 'g', '50g de queso cheddar (en lonchas o rallado)', 7),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Tomate', 80.0::numeric, 'g', '80g de tomate', 8),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Cebolla morada', 20.0::numeric, 'g', '20g de cebolla morada', 9),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Ensaladas', 20.0::numeric, 'g', '20g de lechuga', 10),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Mayonesa', 30.0::numeric, 'g', '30g de mayonesa (ver receta)', 11),
    ('e9475734-3f13-5390-a935-5f0f19cc4e48'::uuid, 'Kétchup', 30.0::numeric, 'g', '30g de Ceto-kétchup (ver receta)', 12),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Salmón', 1.0::numeric, null::text, '1 lomo de salmón sin piel (150-200g)', 0),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Huevos', 1.0::numeric, null::text, '1 huevo', 1),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Cebolleta', 8.0::numeric, 'g', '8g de cebollino o parte verde de una cebolleta', 2),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo', 3),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva (½ cucharada)', 4),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Parmesano', 20.0::numeric, 'g', '20g de queso parmesano', 5),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Comino', null::numeric, null::text, 'Especias al gusto (ver variantes)', 6),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 7),
    ('b9eb31ce-6dbe-5fa9-9f66-91ff523585c8'::uuid, 'Jamón serrano', 1.0::numeric, null::text, '1 loncha de jamón', 8),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae'::uuid, 'Merluza', 1.0::numeric, null::text, '1 filete de merluza con piel (150-200g)', 0),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae'::uuid, 'Mantequilla', 10.0::numeric, 'g', '10g de mantequilla sin sal', 1),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae'::uuid, 'Almendras', 15.0::numeric, 'g', '15g de almendras fileteadas', 2),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae'::uuid, 'Parmesano', 10.0::numeric, 'g', '10g de queso parmesano', 3),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae'::uuid, 'Limón', 0.5::numeric, null::text, '½ limón', 4),
    ('d41ae608-ef8d-53c8-adec-ed7928f540ae'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 5),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Aguacate', 200.0::numeric, 'g', '200g de aguacate maduro (una unidad)', 0),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Tomate', 100.0::numeric, 'g', '100g de tomate (uno pequeño)', 1),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Cebolla', 30.0::numeric, 'g', '30g de cebolla blanca', 2),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Cilantro', 10.0::numeric, 'g', '10g de cilantro (hojas y tallos)', 3),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Limón', 1.0::numeric, null::text, '1 limón', 4),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de aceite de oliva', 5),
    ('98760c4d-6398-580a-87df-8aa1dc437ad5'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 6),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Pollo', 200.0::numeric, 'g', '200-250g de pechuga de pollo sin piel', 0),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Aceite', 10.0::numeric, 'g', '10g de AOVE', 1),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Ajo en polvo', null::numeric, null::text, '<1g de ajo molido (o diente de ajo machacado)', 2),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Orégano', 1.0::numeric, 'g', '1g orégano seco', 3),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Comino', 1.0::numeric, 'g', '1g comino molido', 4),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Pimentón', 1.0::numeric, 'g', '1g de pimentón dulce molido', 5),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 6),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Yogur', 125.0::numeric, 'g', '125g de yogur griego natural', 7),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Pepino', 25.0::numeric, 'g', '25g de pepino sin pelar', 8),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Ajo en polvo', null::numeric, null::text, '<1g de ajo molido (o 1/2 diente de ajo machacado)', 9),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Limón', 10.0::numeric, 'g', '10g de zumo de limón', 10),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Aceite', 10.0::numeric, 'g', '10g de AOVE', 11),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Eneldo', 2.0::numeric, 'g', '2g de eneldo u oregano (seco o fresco picado)', 12),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 13),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Copos de avena', 2.0::numeric, null::text, '2 tortillas de avena o panes de pita pequeños', 14),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Tomates cherry', 100.0::numeric, 'g', '100g tomates cherry', 15),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Cebolla morada', 30.0::numeric, 'g', '30g de cebolla morada', 16),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Ensaladas', 30.0::numeric, 'g', '30-40g de hojas de lechuga', 17),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Aceitunas', 5.0::numeric, null::text, '5-6 aceitunas negras sin huesos (opcional)', 18),
    ('70871448-94ab-59b3-9187-bb7af821b12b'::uuid, 'Perejil', null::numeric, null::text, 'Perejil fresco', 19),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Berenjena', 600.0::numeric, 'g', '600g de berenjena (2 pequeñas)', 0),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Patata', 1.0::numeric, null::text, '1 patata mediana (opcional)', 1),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Sal', null::numeric, null::text, 'Sal', 2),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Carne picada de cerdo', 350.0::numeric, 'g', '350g de lomo magro de cerdo picado o molido', 3),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Carne picada de ternera', 350.0::numeric, 'g', '350g de carne de ternera magra picada o molida', 4),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Cebolla', 150.0::numeric, 'g', '150g de cebolla', 5),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Pimiento rojo', 80.0::numeric, 'g', '80g de pimiento rojo', 6),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Ajo', 2.0::numeric, null::text, '2-3 dientes de ajo', 7),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de AOVE', 8),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Tomate triturado', 400.0::numeric, 'ml', '400ml de tomate troceado en conserva', 9),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Concentrado de tomate', 30.0::numeric, 'g', '30g de tomate concentrado', 10),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Sirope de dátil', 15.0::numeric, 'ml', '15ml de sirope de dátil (o vino tinto dulce)', 11),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Vinagre', 10.0::numeric, 'ml', '10ml de vinagre balsámico o vino tinto (opcional)', 12),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Orégano', null::numeric, null::text, '<1g de orégano seco', 13),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Comino', null::numeric, null::text, '<1g de comino molido', 14),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Canela', null::numeric, null::text, '<1g de canela', 15),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Tomillo', null::numeric, null::text, '<1g de tomillo seco', 16),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 17),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Bebida de almendras', 250.0::numeric, 'ml', '250ml de bebida de almendras', 18),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Mantequilla', 15.0::numeric, 'g', '15g de mantequilla o AOVE', 19),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Maicena', 30.0::numeric, 'g', '30g de Kuzu (o almidón de maíz)', 20),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, null::text, 30.0::numeric, 'ml', '30ml de agua fría', 21),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Sal', null::numeric, null::text, 'Sal, pimienta blanca y nuez moscada al gusto', 22),
    ('63397dbc-6308-5975-b829-1f7617cd382d'::uuid, 'Parmesano', 20.0::numeric, 'g', '20g de queso parmesano u otro para gratinar (opcional)', 23),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Espinacas', 400.0::numeric, 'g', '400g de hojas de espinacas baby', 0),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Queso feta', 100.0::numeric, 'g', '100g de queso feta', 1),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Cebolla', 100.0::numeric, 'g', '100g de cebolla (o cebolleta)', 2),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Eneldo', null::numeric, null::text, '<1g de eneldo u orégano seco', 3),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Ajo en polvo', null::numeric, null::text, '<1g de ajo molido (opcional)', 4),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de AOVE', 5),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Parmesano', 10.0::numeric, 'g', '10g de queso parmesano rallado', 6),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta negra al gusto', 7),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Nueces', 10.0::numeric, 'g', '10g de piñones tostados (opcional)', 8),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Mantequilla', 15.0::numeric, 'g', '15g de mantequilla o AOVE', 9),
    ('31de2c51-3fe9-5e1c-a56a-48fa5e367b82'::uuid, 'Masa filo', 4.0::numeric, null::text, '4-6 láminas de masa filo', 10),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Calabacín', 600.0::numeric, 'g', '600g de calabacín (1-2 grandes)', 0),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Guisantes', 250.0::numeric, 'g', '250g de guisantes tiernos (congelados o en conserva)', 1),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Cebolla', 100.0::numeric, 'g', '100g de cebolla blanca', 2),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Ajo', 2.0::numeric, null::text, '2 dientes de ajo (o 1g de ajo molido)', 3),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Caldo de pollo', 500.0::numeric, 'ml', '500ml de caldo de pollo o vegetal', 4),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de AOVE', 5),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Cilantro', 10.0::numeric, 'g', '10g de cilantro (opcional)', 6),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Berberechos', 40.0::numeric, 'g', '40g de berberechos pequeños naturales o queso cottage para servir (20g cada porción)', 7),
    ('b41014f4-deb9-50e2-93b4-9e0a2475898c'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 8),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Copos de avena', 60.0::numeric, 'g', '60g de copos de avena enteros', 0),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Queso batido 0%', 100.0::numeric, 'g', '100g de queso batido 0%', 1),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Leche', 130.0::numeric, 'ml', '130ml de leche entera o bebida de almendras', 2),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Cacao puro', 5.0::numeric, 'g', '5g de cacao puro 100% en polvo (opcional)', 3),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Edulcorante', 5.0::numeric, 'g', '5g de edulcorante', 4),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Chocolate negro', 10.0::numeric, 'g', '10g de chocolate mayor a 85%', 5),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Nueces', 10.0::numeric, 'g', '10g de avellanas o nueces naturales', 6),
    ('09e51c20-3a94-5bef-85f3-c28a8232208c'::uuid, 'Frutos rojos', 60.0::numeric, 'g', '60g de arándanos frescos', 7),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Solomillo de cerdo', 400.0::numeric, 'g', '400g de solomillo de cerdo', 0),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Pimiento rojo', 100.0::numeric, 'g', '100g de pimientos rojos asados', 1),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Acelgas', 100.0::numeric, 'g', '100g de acelgas cortadas', 2),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de AOVE (en dos partes)', 3),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Garbanzos cocidos', 100.0::numeric, 'g', '100g de garbanzos cocidos', 4),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo (o <1g de ajo molido)', 5),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Comino', 1.0::numeric, 'g', '1g de comino molido', 6),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Caldo de pollo', 50.0::numeric, 'ml', '50-70ml de caldo de pollo o vegetal (opcional)', 7),
    ('3d5a0603-f975-5e1b-bb7d-12d114285fe3'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 8),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Tomates cherry', 100.0::numeric, 'g', '100g de tomates cherry', 0),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Pepino', 100.0::numeric, 'g', '100g de pepino', 1),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Cebolla morada', 15.0::numeric, 'g', '15g de cebolla morada', 2),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Pimiento verde', 50.0::numeric, 'g', '50g de pimiento verde y/o rojo (opcional)', 3),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Aceitunas', 5.0::numeric, null::text, '5 aceitunas negras sin hueso', 4),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Queso feta', 15.0::numeric, 'g', '15g de queso feta (o 50g de aguacate)', 5),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Orégano', null::numeric, null::text, '<1g de orégano seco', 6),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Sardinas en lata', 60.0::numeric, 'g', '60g de sardinillas en AOVE', 7),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Ensaladas', 30.0::numeric, 'g', '30g de variedad de lechugas o brotes tiernos', 8),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Limón', 10.0::numeric, 'ml', '10ml de zumo de limón (o vinagre de manzana)', 9),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo pequeño (opcional)', 10),
    ('f03428bb-fc20-5c89-8d96-21e67e894724'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 11),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Pan', 50.0::numeric, 'g', '50g de pan de masa madre o 2 tortitas de arroz inflado', 0),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Aguacate', 50.0::numeric, 'g', '50g de aguacate maduro', 1),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Limón', 5.0::numeric, 'ml', '5ml de zumo de limón', 2),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Huevos', 1.0::numeric, null::text, '1 huevo', 3),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 4),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Queso cottage', 30.0::numeric, 'g', '30g de queso cottage', 5),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, 'Ensaladas', 10.0::numeric, 'g', '10g de rúcula o brotes mixtos para servir', 6),
    ('e76f2826-bb19-57dd-97ba-d029d0eb1827'::uuid, null::text, 5.0::numeric, 'g', '5g de semillas mixtas para servir (opcional)', 7),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Solomillo de cerdo', 200.0::numeric, 'g', '200g de restos de solomillo de cerdo (ver receta 6)', 0),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Cebolla', 50.0::numeric, 'g', '50g de cebolla o cebolleta (parte verde y blanca)', 1),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Pimiento rojo', 50.0::numeric, 'g', '50g de pimiento rojo y/o verde', 2),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Espinacas', 50.0::numeric, 'g', '50g de espinacas baby o acelgas', 3),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Ajo', 1.0::numeric, null::text, '1-2 dientes de ajo (<1g molido)', 4),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Jengibre', null::numeric, null::text, '<1g de jengibre molido (o 5g fresco)', 5),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Curry en polvo', 1.0::numeric, 'g', '1g de curry molido', 6),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Bebida de almendras', 100.0::numeric, 'ml', '100ml de bebida de almendras o leche entera', 7),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Queso batido 0%', 50.0::numeric, 'g', '50g de queso batido 0%', 8),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE', 9),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Salsa de soja', 15.0::numeric, 'ml', '15ml de salsa de soja', 10),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Edulcorante', 2.0::numeric, 'g', '2g de edulcorante (opcional)', 11),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 12),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Arroz basmati', 125.0::numeric, null::text, '125 de arroz basmati cocido para servir', 13),
    ('b9e3c00c-d4fc-56be-98b6-afb83bb16974'::uuid, 'Cilantro', 5.0::numeric, 'g', '5g de cilantro (opcional)', 14),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Pechuga de pavo', 150.0::numeric, 'g', '150g de pavo cocido a la plancha (ver receta 2)', 0),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Cebolla morada', 25.0::numeric, 'g', '25g de cebolla morada', 1),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Zanahoria', 100.0::numeric, 'g', '100g de zanahoria', 2),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Naranjas', 1.0::numeric, null::text, '1 naranja', 3),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Espinacas', 60.0::numeric, 'g', '60g de espinacas baby', 4),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Almendras', 5.0::numeric, 'g', '5g de almendras laminadas', 5),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Sal', null::numeric, null::text, 'Sal al gusto', 6),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml de AOVE', 7),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Naranjas', 15.0::numeric, 'ml', '15ml de zumo de naranja natural más ralladura de piel', 8),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Mostaza Dijon', 5.0::numeric, 'g', '5g de mostaza', 9),
    ('a5e1f765-e765-56e8-9b22-fe251a121378'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 10),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Huevos', 4.0::numeric, null::text, '4 huevos', 0),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Queso batido 0%', 100.0::numeric, 'g', '100g de queso batido 0%', 1),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Espinacas', 100.0::numeric, 'g', '100g de espinacas baby (bolsa)', 2),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Salmón', 100.0::numeric, 'g', '100g de salmón al natural', 3),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Cebolla', 50.0::numeric, 'g', '50g de cebolla blanca', 4),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Queso feta', 40.0::numeric, 'g', '40g de queso feta', 5),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de AOVE o mantequilla', 6),
    ('32bc65a6-f7bb-5d64-b7ef-c16097d9d3df'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 7),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Huevos', 90.0::numeric, 'g', '90g de claras de huevo o 2 huevos', 0),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Esencia de vainilla', 10.0::numeric, 'ml', '10ml de extracto de vainilla', 1),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Queso batido 0%', 100.0::numeric, 'g', '100g de queso batido 0%', 2),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Edulcorante', 20.0::numeric, 'g', '20g de edulcorante', 3),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Copos de avena', 70.0::numeric, 'g', '70g de harina de avena (o copos triturados)', 4),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Almendra molida', 40.0::numeric, 'g', '40g de harina de almendras (o de cacahuetes)', 5),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Levadura química', 8.0::numeric, 'g', '8g de polvo de hornear o levadura química', 6),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Levadura química', null::numeric, null::text, '<1g de bicarbonato de sodio', 7),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Vinagre', 5.0::numeric, 'ml', '5ml de vinagre de manzana o zumo de limón', 8),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Aceite de coco', 10.0::numeric, 'g', '10g de aceite de coco o mantequilla derretida', 9),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Sal', null::numeric, null::text, 'Pizca de sal', 10),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Chocolate negro', 20.0::numeric, 'g', '20g de chocolate 85-90% para fundir', 11),
    ('486a697e-f658-5d74-bb1d-3ac6d93fd631'::uuid, 'Almendra molida', 5.0::numeric, 'g', '5g de harina de almendra para decorar (opcional)', 12),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Fideos de arroz', 60.0::numeric, 'g', '60g de fideos de arroz secos', 0),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Ajo', 1.0::numeric, null::text, '1-2 dientes de ajo 1g', 1),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Jengibre', null::numeric, null::text, '<1g de jengibre molido', 2),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Guindilla', 10.0::numeric, 'g', '10g de guindilla (opcional)', 3),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de AOVE (de coco o de cacahuete)', 4),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Gambas', 300.0::numeric, 'g', '300g de gambas medianas crudas y peladas', 5),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Tofu', 100.0::numeric, 'g', '100g de tofu firme cortado cubitos (opcional)', 6),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Huevos', 1.0::numeric, null::text, '1 huevo', 7),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Cebolleta', 100.0::numeric, 'g', '100g cebolleta (parte verde del tallo)', 8),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Brotes de soja', 50.0::numeric, 'g', '50g de brotes de soja en conserva', 9),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Cilantro', 10.0::numeric, 'g', '10g de hojitas de cilantro para servir (5g cada porción)', 10),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Cacahuetes', 10.0::numeric, 'g', '10g de cacahuetes tostados para servir (5g cada porción)', 11),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Edulcorante', 2.0::numeric, 'g', '2-3g de edulcorante', 12),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Naranjas', 15.0::numeric, 'ml', '15ml de zumo de naranja', 13),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Salsa de soja', 15.0::numeric, 'ml', '15ml de salsa de soja', 14),
    ('57516c74-b253-5358-ac37-6a3986414978'::uuid, 'Crema de cacahuete', 10.0::numeric, 'g', '10g de crema de cacahuates (*) Si tienes salsa de pescado o vinagre de arroz úsalos en sustitución de zumo de naranja', 15),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Lubina', 1.0::numeric, null::text, '1 lubina limpia abierta a la espalda y descamada (400g)', 0),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Patata', 150.0::numeric, 'g', '150g de patata', 1),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Ajo', 1.0::numeric, null::text, '1 diente de ajo', 2),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Aceite', 15.0::numeric, 'ml', '15ml de aceite de oliva virgen extra', 3),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Limón', 10.0::numeric, 'ml', '10ml de zumo de limón', 4),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Perejil', 5.0::numeric, 'g', '5-10g de perejil', 5),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Nueces', 10.0::numeric, 'g', '10g de avellanas (opcional)', 6),
    ('8e8d7ff3-62b2-561e-a08b-c83c822054b5'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 7),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Pasta de lentejas', 100.0::numeric, 'g', '100g de pasta de legumbres cocida (40g cruda)', 0),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Salmón', 60.0::numeric, 'g', '60g de salmón al natural o bonito en AOVE', 1),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Cebolla morada', 15.0::numeric, 'g', '15g de cebolla morada', 2),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Pepino', 50.0::numeric, 'g', '50g de pepino o calabacín', 3),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Tomates cherry', 75.0::numeric, 'g', '75g de tomates cherry', 4),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Aceitunas', 5.0::numeric, null::text, '5 aceitunas sin hueso', 5),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Perejil', 5.0::numeric, 'g', '5g de perejil o menta', 6),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Limón', 15.0::numeric, 'ml', '15ml de zumo de limón', 7),
    ('e7112ae8-00fc-5071-9479-8c9262376cfa'::uuid, 'Ensaladas', 40.0::numeric, 'g', '40g de ensalada de brotes tiernos (opcional)', 8),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b'::uuid, 'Huevos', 1.0::numeric, null::text, '1 clara de huevo pequeña (30g aprox)', 0),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b'::uuid, 'Edulcorante', 5.0::numeric, 'g', '5g de edulcorante', 1),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b'::uuid, 'Almendras', 40.0::numeric, 'g', '40g de almendras laminadas', 2),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b'::uuid, 'Coco rallado', 15.0::numeric, 'g', '15g de coco natural rallado sin azúcar', 3),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b'::uuid, 'Esencia de vainilla', null::numeric, null::text, 'Esencia de vainilla', 4),
    ('e89575fb-c7c7-51d7-8bb4-8bd7fa92993b'::uuid, 'Sal', null::numeric, null::text, 'Pizca de sal', 5),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, 'Yogur', 100.0::numeric, 'g', '100g de yogur natural normal o griego', 0),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, 'Leche', 100.0::numeric, 'ml', '100ml de leche o bebida de almendras', 1),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, 'Café', 2.0::numeric, 'g', '2-5g de café instantáneo', 2),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, 'Cacao puro', 10.0::numeric, 'g', '10g de cacao en polvo 100%', 3),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, 'Proteína en polvo', 25.0::numeric, 'g', '25g de proteína de suero (o vegetal) neutra o de vainilla', 4),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, 'Edulcorante', null::numeric, null::text, 'Edulcorante al gusto (opcional)', 5),
    ('387c9599-865a-5df2-befc-4714376891b4'::uuid, null::text, null::numeric, null::text, 'Cubos de hielo al gusto', 6),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Copos de avena', 60.0::numeric, 'g', '60g de copos de avena enteros', 0),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Queso batido 0%', 100.0::numeric, 'g', '100g de queso batido 0%', 1),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Bebida de almendras', 100.0::numeric, 'ml', '100ml de bebida de almendras 0%', 2),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Cúrcuma', null::numeric, null::text, '<1g de cúrcuma en polvo', 3),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Canela', null::numeric, null::text, '<1g de canela en polvo', 4),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Edulcorante', 5.0::numeric, 'g', '5-10g de edulcorante', 5),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Almendras', 10.0::numeric, 'g', '10g de almendras tostadas naturales', 6),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Orejones', 10.0::numeric, 'g', '10g orejones (opcional)', 7),
    ('55b04c31-ed7d-5dd2-a595-601b13adba43'::uuid, 'Frutos rojos', 60.0::numeric, 'g', '60g de frambuesas', 8),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Boniato', 150.0::numeric, 'g', '150g de boniato (1 pequeño)', 0),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Chuletas de cerdo', 250.0::numeric, 'g', '250g de chuleta de cerdo con hueso (ver variantes)', 1),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Romero', 1.0::numeric, 'g', '1g de romero fresco (0.5g si es seco)', 2),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 3),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Mantequilla', 5.0::numeric, 'g', '5g de mantequilla sin sal', 4),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Aceite', 10.0::numeric, 'ml', '10ml aceite de oliva', 5),
    ('a08f540c-334b-5c93-afbe-fd94a24bcf8d'::uuid, 'Limón', 0.5::numeric, null::text, '1/2 limón', 6),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Huevos', 4.0::numeric, null::text, '4 huevos', 0),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Queso batido 0%', 100.0::numeric, 'g', '100g de queso batido 0%', 1),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Chorizo', 50.0::numeric, 'g', '50g de chorizo artesano o bacon ahumado', 2),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Queso cheddar', 50.0::numeric, 'g', '50g de queso cheddar', 3),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Brócoli', 100.0::numeric, 'g', '100g de brócoli (ver observaciones)', 4),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Cebolla', 50.0::numeric, 'g', '50g de cebolla blanca', 5),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Pimiento rojo', 50.0::numeric, 'g', '50g de pimiento rojo (crudo o asado)', 6),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Aceite', 7.0::numeric, 'ml', '7ml de AOVE', 7),
    ('204918bc-9363-5974-867f-2c52bf0e1192'::uuid, 'Sal', null::numeric, null::text, 'Sal y pimienta al gusto', 8)
  ) as v(rid, prod, qty, unit, raw, sort)
  where exists (select 1 from _imp i where i.id = v.rid);
end $$;

select count(*) as recetas from recipes;
