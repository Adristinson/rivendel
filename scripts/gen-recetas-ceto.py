import json, re, uuid, unicodedata

META = {  # key: (name, tags, minutes, source)
 '45608ad4 10': ('Huevos perico', ['desayuno','rapida'], 15, 'M'),
 '45608ad4 11': ('Salmón teriyaki con judías verdes', ['comida','cena'], 15, 'M'),
 '45608ad4 12': ('Tortilla turca', ['desayuno','cena','rapida'], 15, 'M'),
 '45608ad4 13': ('Rollos vietnamitas de gambas', ['cena'], 45, 'M'),
 '45608ad4 30': ('Ensalada de garbanzos, salmón, espinacas, manzana y nueces', ['comida','cena','rapida'], 10, 'M'),
 '4e67f975 9': ('Gratén de bacalao', ['comida','cena'], 30, 'M'),
 '4e67f975 10': ('Pollo horneado a las finas hierbas con patatas', ['comida'], 30, 'M'),
 '4e67f975 11': ('Sopa fácil de pollo con judías blancas', ['comida','cena','batch'], 15, 'M'),
 '4e67f975 12': ('Gelatina de chocolate', ['extra'], 10, 'M'),
 '7d56b2a2 1': ('Arepas de espinacas', ['cena'], 35, 'M'),
 '7d56b2a2 2': ('Ensalada de reina pepiada', ['comida','cena'], 15, 'M'),
 '7d56b2a2 3': ('Plátano macho al horno con queso', ['extra'], 30, 'M'),
 '98977729 1': ('Chop suey de gambas', ['comida','cena'], 35, 'M'),
 '98977729 2': ('Kung pao de ternera con brócoli', ['comida','cena'], 15, 'M'),
 'c0516f30 109': ('Huevos revueltos con queso y champiñones', ['desayuno','cena','rapida'], 10, 'K'),
 'c0516f30 112': ('Yogur griego con fresas y frutos secos', ['desayuno','rapida'], 5, 'K'),
 'c0516f30 126': ('Boniato asado', ['extra'], 25, 'K'),
 'c0516f30 131': ('Tortitas de coliflor y queso con salmón ahumado', ['cena'], 30, 'K'),
 'c0516f30 133': ('Crema de champiñones', ['comida','cena'], 25, 'K'),
 'c0516f30 135': ('Verduras asadas', ['extra'], 30, 'K'),
 'c0516f30 140': ('Solomillo de ternera Stroganoff', ['comida','cena'], 25, 'K'),
 'c0516f30 144': ('Escalopes de cerdo con tomillo y limón', ['comida','cena','rapida'], 15, 'K'),
 'c0516f30 145': ('Pimientos rellenos de pavo', ['comida','cena'], 40, 'K'),
 'c0516f30 148': ('Hamburguesas Tex-Mex', ['comida','cena'], 20, 'K'),
 'c0516f30 153': ('Hamburguesas de salmón envueltas con jamón', ['comida','cena'], 20, 'K'),
 'c0516f30 154': ('Merluza con costra de almendras y parmesano', ['comida','cena'], 20, 'K'),
 'c0516f30 165': ('Guacamole', ['extra','rapida'], 10, 'K'),
 'ce1140d3 1': ('Gyros de pollo con tzatziki', ['comida','cena'], 30, 'M'),
 'ce1140d3 3': ('Musaka', ['comida','batch'], 60, 'M'),
 'ce1140d3 4': ('Spanakopita (empanadillas de espinacas y queso)', ['cena'], 40, 'M'),
 'e7fe57df 12': ('Crema de calabacín y guisantes', ['comida','cena'], 20, 'M'),
 'e7fe57df 13': ('Gachas overnight proteicas', ['desayuno'], 5, 'M'),
 'e7fe57df 14': ('Solomillo de cerdo con acelgas y garbanzos', ['comida','cena','rapida'], 15, 'M'),
 'e7fe57df 15': ('Ensalada griega con sardinillas', ['comida','cena','rapida'], 10, 'M'),
 'e7fe57df 16': ('Tostada de aguacate y huevo', ['desayuno','rapida'], 7, 'M'),
 'e7fe57df 17': ('Curry de solomillo de cerdo y arroz basmati', ['comida','cena','rapida'], 10, 'M'),
 'e7fe57df 18': ('Ensalada de invierno con pavo', ['comida','cena','rapida'], 10, 'M'),
 'e7fe57df 19': ('Frittata de salmón y espinacas', ['comida','cena'], 30, 'M'),
 'e7fe57df 20': ('Donuts saludables con chocolate negro', ['extra'], 25, 'M'),
 'e7fe57df 21': ('Pad thai de gambas y tofu', ['comida','cena'], 20, 'M'),
 'e7fe57df 22': ('Lubina al horno con patatas y picada', ['comida'], 35, 'M'),
 'e7fe57df 23': ('Ensalada fácil de legumbres', ['comida','cena','rapida'], 10, 'M'),
 'e7fe57df 24': ('Galletas crujientes de almendras y coco', ['extra'], 20, 'M'),
 'e7fe57df 25': ('Batido de café moka', ['desayuno','rapida'], 5, 'M'),
 'ef0e6586 10': ('Gachas overnight golden milk', ['desayuno'], 5, 'M'),
 'ef0e6586 11': ('Chuletas de cerdo al romero con boniato asado', ['comida','cena'], 30, 'M'),
 'ef0e6586 12': ('Frittata de chorizo, brócoli y cheddar', ['comida','cena'], 30, 'M'),
}

# (pattern, product, category, staple) — first match wins; product None = skip linking
P = [
 (r'sal y pimienta|^sal\b|pizca de sal|sal al gusto|^\d+g? de sal\b', 'Sal','Despensa',True),
 (r'pimienta', 'Pimienta','Despensa',True),
 (r'brotes de soja|soja germinada', 'Brotes de soja','Fruta y verdura',False),
 (r'repollo|col blanca|col china', 'Repollo','Fruta y verdura',False),
 (r'champiñ|setas', 'Champiñones','Fruta y verdura',False),
 (r'arroz de coliflor', 'Coliflor','Fruta y verdura',False),
 (r'pasta fina de arroz|pasta de arroz|fideos de arroz', 'Fideos de arroz','Despensa',False),
 (r'pasta de legumbres|pasta de lentejas', 'Pasta de lentejas','Despensa',False),
 (r'sardin', 'Sardinas en lata','Pescado',False),
 (r'lubina', 'Lubina','Pescado',False),
 (r'cerdo.*(picad|molid)', 'Carne picada de cerdo','Carne',False),
 (r'(carne|ternera|vacuno).*(picad|molid)', 'Carne picada de ternera','Carne',False),
 (r'pierna|muslo|contramuslo', 'Pollo','Carne',False),
 (r'kuzu', 'Maicena','Despensa',False),
 (r'proteína', 'Proteína en polvo','Despensa',False),
 (r'harina de almendra|almendra molida', 'Almendra molida','Despensa',False),
 (r'naranja', 'Naranjas','Fruta y verdura',False),
 (r'avellana', 'Nueces','Despensa',False),
 (r'frambuesa', 'Frutos rojos','Fruta y verdura',False),
 (r'orejon', 'Orejones','Despensa',False),
 (r'sirope', 'Sirope de dátil','Despensa',False),
 (r'apio', 'Apio','Fruta y verdura',False),
 (r'tomate troceado|tomate triturado', 'Tomate triturado','Despensa',False),
 (r'tomate concentrado', 'Concentrado de tomate','Despensa',False),
 (r'hielo', None,None,None),
 (r'k[eé]tchup', 'Kétchup','Despensa',False),
 (r'aceite de sésamo', 'Aceite de sésamo','Despensa',False),
 (r'aceite de coco', 'Aceite de coco','Despensa',False),
 (r'ajo en polvo|ajo molido|ajo granulado', 'Ajo en polvo','Despensa',True),
 (r'\bajo', 'Ajo','Fruta y verdura',False),
 (r'cebolla roja|cebolla morada', 'Cebolla morada','Fruta y verdura',False),
 (r'cebolleta|cebollino', 'Cebolleta','Fruta y verdura',False),
 (r'cebolla', 'Cebolla','Fruta y verdura',False),
 (r'huevo', 'Huevos','Lácteos',False),
 (r'tomates? cherry', 'Tomates cherry','Fruta y verdura',False),
 (r'tomate triturado|tomate natural triturado|tomate en conserva|salsa de tomate|tomate frito|tomate entero', 'Tomate triturado','Despensa',False),
 (r'tomates? secos|deshidratad', 'Tomates secos','Despensa',False),
 (r'concentrado de tomate|pasta de tomate', 'Concentrado de tomate','Despensa',False),
 (r'tomate', 'Tomate','Fruta y verdura',False),
 (r'pimiento verde', 'Pimiento verde','Fruta y verdura',False),
 (r'pimientos? asados', 'Pimientos asados','Despensa',False),
 (r'pimiento', 'Pimiento rojo','Fruta y verdura',False),
 (r'pimentón|paprika', 'Pimentón','Despensa',True),
 (r'cilantro', 'Cilantro','Fruta y verdura',False),
 (r'perejil', 'Perejil','Fruta y verdura',False),
 (r'hierbabuena|menta', 'Hierbabuena','Fruta y verdura',False),
 (r'eneldo', 'Eneldo','Despensa',True),
 (r'albahaca', 'Albahaca','Fruta y verdura',False),
 (r'salmón ahumado', 'Salmón ahumado','Pescado',False),
 (r'salmón', 'Salmón','Pescado',False),
 (r'judías verdes', 'Judías verdes','Fruta y verdura',False),
 (r'judías blancas|alubias', 'Judías blancas cocidas','Despensa',False),
 (r'limón|limon', 'Limón','Fruta y verdura',False),
 (r'lima', 'Lima','Fruta y verdura',False),
 (r'soja', 'Salsa de soja','Despensa',False),
 (r'miel', 'Miel','Despensa',False),
 (r'sésamo', 'Semillas de sésamo','Despensa',False),
 (r'espinaca', 'Espinacas','Fruta y verdura',False),
 (r'feta', 'Queso feta','Lácteos',False),
 (r'queso de cabra', 'Queso de cabra','Lácteos',False),
 (r'mantequilla de cacahu[ea]te|crema de cacahu[ea]te', 'Crema de cacahuete','Despensa',False),
 (r'cacahu[ea]te', 'Cacahuetes','Despensa',False),
 (r'mantequilla', 'Mantequilla','Lácteos',False),
 (r'nuez moscada', 'Nuez moscada','Despensa',True),
 (r'nueces|frutos secos|piñones', 'Nueces','Despensa',False),
 (r'almendra molida|harina de almendra', 'Almendra molida','Despensa',False),
 (r'bebida de almendras', 'Bebida de almendras','Lácteos',False),
 (r'almendra', 'Almendras','Despensa',False),
 (r'pasta de arroz|fideos de arroz|tallarines de arroz', 'Fideos de arroz','Despensa',False),
 (r'papel de arroz', 'Papel de arroz','Despensa',False),
 (r'vinagre', 'Vinagre','Despensa',True),
 (r'arroz', 'Arroz basmati','Despensa',False),
 (r'gamba|langostino', 'Gambas','Pescado',False),
 (r'zanahoria', 'Zanahoria','Fruta y verdura',False),
 (r'lechuga|hojas verdes|mezclum|canónigo|rúcula|brotes', 'Ensaladas','Fruta y verdura',False),
 (r'aguacate', 'Aguacate','Fruta y verdura',False),
 (r'azúcar de coco|edulcorante|eritritol|stevia', 'Edulcorante','Despensa',True),
 (r'guindilla|chile', 'Guindilla','Despensa',False),
 (r'garbanzo', 'Garbanzos cocidos','Despensa',False),
 (r'manzana', 'Manzana','Fruta y verdura',False),
 (r'yogur', 'Yogur','Lácteos',False),
 (r'bacalao', 'Bacalao','Pescado',False),
 (r'patata', 'Patata','Fruta y verdura',False),
 (r'queso batido', 'Queso batido 0%','Lácteos',False),
 (r'cottage', 'Queso cottage','Lácteos',False),
 (r'parmesano', 'Parmesano','Lácteos',False),
 (r'cheddar', 'Queso cheddar','Lácteos',False),
 (r'mozzarella', 'Mozzarella rallada','Lácteos',False),
 (r'nata|crema de leche', 'Nata para cocinar','Lácteos',False),
 (r'queso crema|queso untable', 'Queso crema','Lácteos',False),
 (r'queso', 'Queso','Lácteos',False),
 (r'leche de coco', 'Leche de coco','Despensa',False),
 (r'coco', 'Coco rallado','Despensa',False),
 (r'leche|bebida vegetal', 'Leche','Lácteos',False),
 (r'laurel', 'Laurel','Despensa',True),
 (r'tomillo', 'Tomillo','Despensa',True),
 (r'romero', 'Romero','Despensa',True),
 (r'orégano', 'Orégano','Despensa',True),
 (r'comino', 'Comino','Despensa',True),
 (r'cúrcuma', 'Cúrcuma','Despensa',True),
 (r'canela', 'Canela','Despensa',True),
 (r'jengibre', 'Jengibre','Fruta y verdura',False),
 (r'curry', 'Curry en polvo','Despensa',True),
 (r'mostaza', 'Mostaza Dijon','Despensa',False),
 (r'caldo de pollo', 'Caldo de pollo','Despensa',False),
 (r'caldo de pescado|fumet', 'Caldo de pescado','Despensa',False),
 (r'caldo', 'Caldo de verduras','Despensa',False),
 (r'pechuga de pavo|pavo', 'Pechuga de pavo','Carne',False),
 (r'carne picada de pavo|picada de pavo', 'Carne picada de pavo','Carne',False),
 (r'carne picada|picada de ternera|picada mixta', 'Carne picada de ternera','Carne',False),
 (r'solomillo de cerdo', 'Solomillo de cerdo','Carne',False),
 (r'chuleta', 'Chuletas de cerdo','Carne',False),
 (r'escalope|filete de cerdo|lomo de cerdo', 'Filetes de lomo de cerdo','Carne',False),
 (r'solomillo de ternera|ternera', 'Solomillo de ternera','Carne',False),
 (r'pollo', 'Pollo','Carne',False),
 (r'jamón', 'Jamón serrano','Carne',False),
 (r'chorizo', 'Chorizo','Carne',False),
 (r'beicon|bacon|panceta', 'Beicon','Carne',False),
 (r'guisante', 'Guisantes','Fruta y verdura',False),
 (r'calabac', 'Calabacín','Fruta y verdura',False),
 (r'berenjena', 'Berenjena','Fruta y verdura',False),
 (r'champiñ|setas', 'Champiñones','Fruta y verdura',False),
 (r'brócoli', 'Brócoli','Fruta y verdura',False),
 (r'coliflor', 'Coliflor','Fruta y verdura',False),
 (r'acelga', 'Acelgas','Fruta y verdura',False),
 (r'kale|col rizada|col ', 'Col rizada','Fruta y verdura',False),
 (r'repollo|col china|bok choy|pak choi', 'Repollo','Fruta y verdura',False),
 (r'brotes de soja|soja germinada', 'Brotes de soja','Fruta y verdura',False),
 (r'pepino', 'Pepino','Fruta y verdura',False),
 (r'aceitun', 'Aceitunas','Despensa',False),
 (r'sardin', 'Sardinas en lata','Pescado',False),
 (r'lubina', 'Lubina','Pescado',False),
 (r'merluza', 'Merluza','Pescado',False),
 (r'berberecho', 'Berberechos','Pescado',False),
 (r'atún|bonito', 'Atún en lata','Pescado',False),
 (r'tofu', 'Tofu','Despensa',False),
 (r'masa filo|pasta filo', 'Masa filo','Panadería',False),
 (r'pan de pita|pan pita|pita', 'Pan de pita','Panadería',False),
 (r'pan rallado', 'Pan rallado','Despensa',False),
 (r'pan', 'Pan','Panadería',False),
 (r'harina de maíz|harina pan', 'Harina de maíz precocida','Despensa',False),
 (r'maicena|almidón', 'Maicena','Despensa',False),
 (r'harina de avena|copos de avena|avena', 'Copos de avena','Despensa',False),
 (r'harina', 'Harina','Despensa',True),
 (r'levadura|polvo de hornear|bicarbonato', 'Levadura química','Despensa',True),
 (r'gelatina', 'Gelatina neutra','Despensa',False),
 (r'cacao', 'Cacao puro','Despensa',False),
 (r'chocolate', 'Chocolate negro','Despensa',False),
 (r'café', 'Café','Despensa',False),
 (r'chía', 'Semillas de chía','Despensa',False),
 (r'plátano macho', 'Plátano macho','Fruta y verdura',False),
 (r'plátano', 'Plátanos','Fruta y verdura',False),
 (r'fresa|frutos rojos|arándano', 'Frutos rojos','Fruta y verdura',False),
 (r'pasas|dátil', 'Pasas','Despensa',False),
 (r'vainilla', 'Esencia de vainilla','Despensa',True),
 (r'proteína', 'Proteína en polvo','Despensa',False),
 (r'boniato|camote', 'Boniato','Fruta y verdura',False),
 (r'mayonesa', 'Mayonesa','Despensa',False),
 (r'salsa de pescado|salsa de ostras|hoisin|sriracha|salsa picante|tabasco', 'Salsas orientales','Despensa',False),
 (r'comino|especias|garam', 'Comino','Despensa',True),
 (r'vino', 'Vino blanco','Despensa',False),
 (r'agua', None,None,None),
]

OVERRIDE = {'c0516f30 153': (['1 lomo de salmón sin piel (150-200g)','1 huevo','8g de cebollino o parte verde de una cebolleta','1 diente de ajo','7ml de aceite de oliva (½ cucharada)','20g de queso parmesano','Especias al gusto (ver variantes)','Sal y pimienta al gusto','1 loncha de jamón'], ['Cortar el salmón en cubos de 1-2 cm.','Cortar el cebollino en aros pequeños.'])}

def norm(s): return s.lower()

def clean_join(lines):
    t = ''
    for l in lines:
        l = l.strip()
        if not l: continue
        if t.endswith('-') and not t.endswith(' -'): t = t[:-1] + l
        else: t = (t + ' ' + l) if t else l
    return re.sub(r'\s+', ' ', t).strip()

STOP = re.compile(r'^(MÁS CALORÍAS|E\W*QUIPO|PREPARACI|OBSERVACI|VARIANTES|RELLENOS|SALSA|ADEREZO|PARA |TOPPING|MARINADA|C O N|CON )', re.I)

def parse_ing(txt):
    items, cur, prep = [], None, []
    mode = 'ing'
    for l in txt.split('\n'):
        s = l.strip()
        if not s or s == 'INGREDIENTES': continue
        u = s.replace('· ', '').replace('•', '').strip()
        if re.match(r'^(MÁS CALORÍAS|E\W*QUIPO)', s.replace('·','').strip()):
            if cur: items.append(cur); cur = None
            mode = 'skip'; continue
        if re.match(r'^PREPARACI', s):
            if cur: items.append(cur); cur = None
            mode = 'prep'; continue
        if mode == 'skip':
            continue
        if mode == 'prep':
            if s.startswith('·'): prep.append(s[1:].strip())
            elif prep: prep[-1] = clean_join([prep[-1], s])
            continue
        if s.startswith('•') or s.startswith('·'):
            if cur: items.append(cur)
            cur = s.lstrip('•· ').strip()
        elif s.isupper() and len(s) > 3:   # sub-heading inside ingredients
            if cur: items.append(cur); cur = None
            items.append('## ' + s.capitalize())
        elif cur is not None:
            cur = clean_join([cur, s])
    if cur: items.append(cur)
    items = [i for i in items if i and not i.startswith('## ') or (i.startswith('## '))]
    return items, prep

def parse_el(txt, keto):
    txt = txt.replace('—', '')
    var = ''
    if 'VARIANTES:' in txt:
        txt, var = txt.split('VARIANTES:', 1)
        var = var.split('EQUIPO')[0]
        var = clean_join([l for l in var.split('\n') if l.strip() not in ('VARIANTES',) and not l.startswith('EQUIPO') and not l.startswith('Boles') and not l.startswith('Olla')])
        var = var.replace('VARIANTES ', '').strip()
    lines = [l for l in txt.split('\n')]
    if keto:
        # step numbers appear as standalone digits or as leading "N "
        out = []
        for l in lines:
            s = l.strip()
            if re.fullmatch(r'\d{1,2}|1 0|1 1|1 2', s): continue
            s = re.sub(r'^(\d{1,2}|1 \d)\s+(?=[A-ZÁÉÍÓÚ])', '', s)
            out.append(s)
        flat = clean_join(out)
        sents = re.split(r'(?<=[.)])\s+(?=[A-ZÁÉÍÓÚ¿])', flat)
        steps = [s for s in sents if s]
    else:
        express = ''
        joined = '\n'.join(lines)
        if 'ELABORACIÓN EXPRESS:' in joined:
            joined, express = joined.split('ELABORACIÓN EXPRESS:', 1)
            express = clean_join(express.split('\n'))
        parts = re.split(r'(?m)^\s*(\d{1,2})\.\s*', joined)
        steps = []
        for i in range(2, len(parts), 2):
            st = clean_join(parts[i].split('\n'))
            if st: steps.append(st)
        if not steps: steps = [clean_join(joined.split('\n'))]
        if express: steps.append('Versión exprés: ' + express)
    return steps, var

def qty_unit(raw):
    r = raw.lower().replace(',', '.')
    if r.strip().startswith('<'): return None, None
    r = r.replace('1/2','½').replace('1/4','¼')
    m = re.match(r'^\+?\s*(\d+(?:\.\d+)?|½|¼|¾)(?:\s*-\s*\d+(?:\.\d+)?)?\s*(kg|g|gr|ml|l|cl)?\b', r)
    if not m: return None, None
    q = {'½': .5, '¼': .25, '¾': .75}.get(m.group(1)) or float(m.group(1))
    u = m.group(2)
    if u == 'gr': u = 'g'
    return q, u

def product_for(raw):
    r = norm(raw).replace('<','')
    r = re.split(r'\(| o | y/o |,', r)[0]
    r2 = re.sub(r'^[\d.,½¼¾/\-–\s]*(kg|g|gr|ml|l)?\b\s*(de\s+)?', '', r).strip()
    if re.match(r'(aove|aceite)\b', r2) and 'sésamo' not in r2 and 'coco' not in r2: return 'Aceite','Despensa',True
    for pat, prod, cat, st in P:
        if re.search(pat, r2): return prod, cat, st
    return None, None, None

def lit(s): return "'" + s.replace("'", "''") + "'"

def main():
    d = json.load(open('/home/claude/ceto2/sel.json'))
    recs, report = [], []
    for r in d:
        key = r['file'][:8] + ' ' + str(r['page'])
        name, tags, mins, src = META[key]
        keto = src == 'K'
        ings, prep = parse_ing(r['ing'])
        if key in OVERRIDE: ings, prep = OVERRIDE[key]
        steps, var = parse_el(r['el'], keto)
        origin = 'Plan Metamorfosis' if src == 'M' else 'De Cero a Ceto'
        body = f'⏱ {mins} min · {origin}.\n\n'
        if prep: body += 'Antes de empezar: ' + ' '.join(p.rstrip('.') + '.' for p in prep) + '\n\n'
        body += '\n'.join(f'{i+1}. {s}' for i, s in enumerate(steps))
        if var: body += '\n\nVariantes: ' + var
        rid = str(uuid.uuid5(uuid.NAMESPACE_URL, 'rivendel-ceto/' + name))
        lines = []
        for i, it in enumerate([x for x in ings if not x.startswith('## ')]):
            q, u = qty_unit(it)
            prod, cat, st = product_for(it)
            lines.append((rid, prod, cat, st, q, u, it, i))
            report.append(f'{name[:28]:28} | {it[:60]:60} -> {prod} {q} {u}')
        recs.append((rid, name, body, tags, lines))
    open('/home/claude/ceto2/report.txt', 'w').write('\n'.join(report))
    prods = {}
    for rec in recs:
        for (_, prod, cat, st, *_r) in rec[4]:
            if prod: prods[prod] = (cat, st)
    sql = ['-- Rivendel · recetas del Plan Metamorfosis y De Cero a Ceto (%d recetas)' % len(recs),
           '-- Se puede ejecutar más de una vez: no duplica recetas ni productos.',
           'do $$', 'declare h uuid;', 'begin',
           '  select id into h from households order by created_at limit 1;',
           "  if h is null then raise exception 'No hay hogar'; end if;", '',
           '  insert into products(household_id, name, category_id, is_staple)',
           '  select h, v.name, (select id from categories c where c.household_id = h and c.name = v.cat), v.staple',
           '  from (values']
    sql.append(',\n'.join(f'    ({lit(p)}, {lit(c)}, {str(s).lower()})' for p, (c, s) in prods.items()))
    sql += ['  ) as v(name, cat, staple)',
            '  where not exists (select 1 from products p where p.household_id = h and lower(p.name) = lower(v.name));', '',
            '  create temp table _imp(id uuid, name text, body text, tags text[]) on commit drop;',
            '  insert into _imp values']
    sql.append(',\n'.join(f"    ('{rid}', {lit(n)}, {lit(b)}, array[{','.join(lit(t) for t in tg)}]::text[])" for rid, n, b, tg, _ in recs) + ';')
    sql += ['  delete from _imp i where exists (select 1 from recipes r where r.household_id = h and (r.id = i.id or lower(r.name) = lower(i.name)));',
            "  insert into recipes(id, household_id, name, body, tags, favorite, created_by)",
            "  select id, h, name, body, tags, false, 'Adri' from _imp;", '',
            '  insert into recipe_ingredients(id, household_id, recipe_id, product_id, qty, unit, raw, sort)',
            '  select gen_random_uuid(), h, v.rid, (select id from products p where p.household_id = h and lower(p.name) = lower(v.prod) limit 1), v.qty, v.unit, v.raw, v.sort',
            '  from (values']
    vals = []
    for rec in recs:
        for (rid, prod, cat, st, q, u, raw, i) in rec[4]:
            vals.append(f"    ('{rid}'::uuid, {lit(prod) if prod else 'null::text'}, {q if q is not None else 'null'}::numeric, {lit(u) if u else 'null::text'}, {lit(raw)}, {i})")
    sql.append(',\n'.join(vals))
    sql += ['  ) as v(rid, prod, qty, unit, raw, sort)',
            '  where exists (select 1 from _imp i where i.id = v.rid);',
            'end $$;', '', 'select count(*) as recetas from recipes;']
    open('/home/claude/rivendel/supabase/imports/2026-12-recetas-metamorfosis-ceto.sql', 'w').write('\n'.join(sql) + '\n')
    print(len(recs), 'recetas', sum(len(r[4]) for r in recs), 'ingredientes', len(prods), 'productos')
main()
