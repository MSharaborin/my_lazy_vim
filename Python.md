# Python.md — Справочник по Python

Это полная шпаргалка: встроенные функции, все основные методы всех типов и часто используемые функции стандартных библиотек.
Интерактивную справку проверить можно через `help(имя)` и `dir(объект)`.

---

## 1. Встроенные функции (builtins)

- `abs(x)` — абсолютное значение числа.
- `aiter(obj)` (3.10+) — асинхронный итератор для `async for`.
- `all(iterable)` — `True`, если все элементы истинны (пустой итератор → `True`).
- `anext(aiterator[, default])` (3.10+) — следующий элемент асинхронного итератора; `default` при исчерпании.
- `any(iterable)` — `True`, если хотя бы один элемент истинен.
- `ascii(obj)` — как `repr`, но все не-ASCII символы выводятся escape-последовательностями.
- `bin(x)` — двоичная строка: `bin(5)` → `'0b101'`.
- `bool(x)` — булево значение.
- `breakpoint(*args, **kwargs)` — вход в отладчик (`pdb`).
- `bytearray([source[, encoding[, errors]]])` — изменяемый массив байтов.
- `bytes([source[, encoding[, errors]]])` — неизменяемый массив байтов.
- `callable(obj)` — `True`, если объект имеет `__call__`.
- `chr(i)` — строка-символ по коду Unicode.
- `classmethod(f)` — дескриптор: метод класса (первый аргумент — класс `cls`).
- `compile(source, filename, mode[, flags[, dont_inherit[, optimize]]])` — компиляция в code object.
- `complex([real[, imag]])` — комплексное число.
- `delattr(obj, name)` — удаляет атрибут объекта.
- `dict(...)` — словарь: `dict()`, `dict(a=1)`, `dict([(1, 2)])`, `dict(other)`.
- `dir([obj])` — список имён атрибутов/подмодулей, отсортированный.
- `divmod(a, b)` — пара `(a // b, a % b)`.
- `enumerate(iterable[, start=0])` — итератор пар `(индекс, значение)`.
- `eval(expr[, globals[, locals]])` — вычисляет выражение.
- `exec(source[, globals[, locals]])` — выполняет код.
- `filter(function, iterable)` — итератор над элементами, где `function(x)` истинен.
- `float([x])` — число с плавающей точкой.
- `format(value[, spec])` — `value.__format__(spec)`.
- `frozenset([iterable])` — неизменяемое множество.
- `getattr(obj, name[, default])` — значение атрибута.
- `globals()` — словарь глобального пространства имён модуля.
- `hasattr(obj, name)` — `True`, если атрибут существует.
- `hash(obj)` — хеш объекта.
- `help([obj])` — интерактивная справка.
- `hex(x)` — строка `'0x…'`.
- `id(obj)` — уникальный идентификатор объекта.
- `input([prompt])` — чтение строки с stdin.
- `int([x[, base]])` — целое число; `int('ff', 16)`.
- `isinstance(obj, classinfo)` — `True`, если `obj` — экземпляр класса.
- `issubclass(cls, classinfo)` — `True`, если класс наследник.
- `iter(obj[, sentinel])` — итератор; вариант с `sentinel` вызывает `obj` до возврата `sentinel`.
- `len(obj)` — длина/количество элементов.
- `list([iterable])` — список.
- `locals()` — словарь локальных переменных текущей функции.
- `map(function, *iterables)` — итератор, применяющий `function` к элементам.
- `max(iterable[, key[, default]])` / `max(a, b, *args[, key])` — максимум.
- `memoryview(obj)` — представление памяти буфера.
- `min(...)` — минимум (аналогично `max`).
- `next(iterator[, default])` — следующий элемент; `StopIteration`/`default` при исчерпании.
- `object()` — базовый объект (пустой).
- `oct(x)` — строка `'0o…'`.
- `open(file[, mode[, buffering[, encoding[, errors[, newline[, closefd[, opener]]]]]]])` — открывает файл, возвращает файловый объект (io).
- `ord(c)` — код символа `str`.
- `pow(base, exp[, mod])` — возведение в степень (`base ** exp`); с `mod` — `base**exp % mod` без больших чисел.
- `print(*objects[, sep[, end[, file[, flush]]])` — вывод в stdout.
- `property(fget=None, fset=None, fdel=None[, doc])` — дескриптор свойства.
- `range([start,] stop[, step])` — диапазон (объект последовательности).
- `repr(obj)` — официальное строковое представление.
- `reversed(seq)` — итератор по последовательности задом наперёд.
- `round(number[, ndigits])` — округление (банковское).
- `set([iterable])` — множество.
- `setattr(obj, name, value)` — устанавливает атрибут.
- `slice(stop)` / `slice(start, stop[, step])` — объект среза.
- `sorted(iterable[, key[, reverse]])` — отсортированный список.
- `staticmethod(f)` — статический метод класса.
- `str(object='')` — строка.
- `sum(iterable[, start=0])` — сумма элементов.
- `super([type[, obj]])` — доступ к методам родительского класса.
- `tuple([iterable])` — кортеж.
- `type(obj)` / `type(name, bases, dict)` — метакласс объекта или создание класса.
- `vars([obj])` — `obj.__dict__` или `locals()`.
- `zip(*iterables[, strict=False])` — параллельная итерация; `strict=True` — ошибка при разной длине (3.10+).
- `__import__(name[, globals[, locals[, fromlist[, level]]]])` — импорт.

---

## 2. str — методы строк

- `s.capitalize()` — первый символ заглавный, остальные маленькие: `'abc'.capitalize()` → `'Abc'`.
- `s.casefold()` — агрессивное приведение к нижнему регистру (для Unicode-сравнений).
- `s.center(width[, fillchar])` — центрирование в ширине `width`.
- `s.count(sub[, start[, end]])` — сколько раз входит `sub`.
- `s.encode([encoding[, errors]])` — в `bytes`; `errors`: `'strict'`, `'ignore'`, `'replace'`, `'backslashreplace'`.
- `s.endswith(suffix[, start[, end]])` — заканчивается ли на `suffix`.
- `s.expandtabs([tabsize=8])` — табуляции в пробелы.
- `s.find(sub[, start[, end]])` — индекс первого вхождения или `-1`.
- `s.format(*args, **kwargs)` — `'{a} {b}'.format(a=1, b=2)`.
- `s.format_map(mapping)` — как `format`, но берёт данные из словаря.
- `s.index(sub[, start[, end]])` — индекс вхождения, `ValueError`, если нет.
- `s.isalnum()`, `s.isalpha()`, `s.isascii()`, `s.isdecimal()`, `s.isdigit()`, `s.isidentifier()`, `s.islower()`, `s.isnumeric()`, `s.isprintable()`, `s.isspace()`, `s.istitle()`, `s.isupper()` — проверки свойств строки.
- `s.join(iterable)` — `', '.join(['a', 'b'])` → `'a, b'`.
- `s.ljust(width[, fillchar])`, `s.rjust(width[, fillchar])` — выравнивание (`center` тоже есть).
- `s.lower()`, `s.upper()`, `s.title()`, `s.swapcase()` — регистр.
- `s.lstrip([chars])`, `s.rstrip([chars])`, `s.strip([chars])` — удаление пробельных символов (или указанных в `chars`).
- `s.maketrans(x[, y[, z]])` (staticmethod) — создание таблицы для `translate`.
- `s.partition(sep)` — `(before, sep, after)` по первому разделителю.
- `s.removeprefix(prefix)`, `s.removesuffix(suffix)` — удаление префикса/суффикса (3.9+).
- `s.replace(old, new[, count])` — замена.
- `s.rfind`, `s.rindex` — поиск с конца.
- `s.rpartition(sep)` — `(before, sep, after)` по последнему разделителю.
- `s.rsplit([sep[, maxsplit]])` — разделение с конца.
- `s.split([sep[, maxsplit]])` — разделение по `sep` (`sep=None` — по пробельным символам).
- `s.splitlines([keepends=False])` — разделение по строкам.
- `s.startswith(prefix[, start[, end]])` — начинается ли.
- `s.translate(table[, deletechars])` — трансляция символов.
- `s.zfill(width)` — дополнение нулями слева: `'5'.zfill(3)` → `'005'`.

Также работает `sub in s` (`__contains__`), `s[i]`, `s[i:j]`, `len(s)`.

---

## 3. list — методы списков

- `lst.append(x)` — добавить в конец.
- `lst.extend(iterable)` — добавить все элементы.
- `lst.insert(i, x)` — вставить `x` по индексу `i`.
- `lst.remove(x)` — удалить первое вхождение `x` (или `ValueError`).
- `lst.pop([i])` — удалить и вернуть элемент (`i` по умолчанию — последний).
- `lst.clear()` — очистить список.
- `lst.index(x[, start[, end]])` — индекс первого вхождения `x`.
- `lst.count(x)` — сколько раз входит `x`.
- `lst.sort([key=None[, reverse=False]])` — сортировка на месте.
- `lst.reverse()` — перевернуть на месте.
- `lst.copy()` — поверхностная копия списка.

---

## 4. tuple — кортеж

Неизменяемый последовательность; содержит всего:

- `t.count(x)`, `t.index(x[, start[, end]])`.

---

## 5. set / frozenset — множества

- `s.add(x)` — добавить элемент (`set`).
- `s.discard(x)` — удалить, если есть (нет ошибки).
- `s.remove(x)` — удалить, `KeyError` если нет.
- `s.pop()` — удалить и вернуть произвольный элемент.
- `s.clear()` — очистить.
- `s.update(other)`, `s |= other` — объединение.
- `s.intersection_update(other)`, `s &= other` — пересечение.
- `s.difference_update(other)`, `s -= other` — разность.
- `s.symmetric_difference_update(other)`, `s ^= other` — симметрическая разность.
- `s.copy()` — копия.
- `s.union(other)`, `s.intersection(other)`, `s.difference(other)`, `s.symmetric_difference(other)` — новые множества.
- `s.issubset(other)`, `s.issuperset(other)`, `s.isdisjoint(other)` — проверки.
- Операторы: `|` (объединение), `&` (пересечение), `-` (разность), `^` (симметрическая разность); сравнения `<`, `<=`, `>`, `>=`, `==`, `!=`.

`frozenset`: все выше, кроме изменяющих (`add`, `discard`, `remove`, `pop`, `clear`, `update`, `symmetric_difference_update`, `difference_update`, `intersection_update`).

---

## 6. dict — словари

- `d[key]`, `d[key] = value`, `del d[key]`, `key in d`.
- `d.get(key[, default])` — значение по ключу или `default`/`None`.
- `d.keys()`, `d.values()`, `d.items()` — view-объекты (имеют операции как у множеств: `in`, `&`, `|`, ...).
- `d.update([other[, **kwargs]])` — обновить из словаря/итерабла/пар.
- `d.setdefault(key[, default])` — `d[key]`, или `d[key] = default`.
- `d.pop(key[, default])` — удалить и вернуть значение.
- `d.popitem()` — удалить и вернуть пару `(key, value)` (LIFO с 3.7).
- `d.clear()` — очистить.
- `d.copy()` — поверхностная копия.
- `d.fromkeys(iterable[, value])` — classmethod: словарь с ключами из `iterable`.
- Порядок ключей сохраняется (3.7+).

---

## 7. bytes / bytearray

- `b.decode([encoding[, errors]])` — в `str`.
- `b.hex([sep[, bytes_per_sep]])`, `bytes.fromhex(s)` — hex-строка и обратно.
- `b.count(sub[, start[, end]])`, `b.find(sub[, start[, end]])`, `b.rfind(...)`, `b.index(...)`, `b.rindex(...)`.
- `b.split([sep[, maxsplit]])`, `b.rsplit([sep[, maxsplit]])`, `b.splitlines([keepends])`.
- `b.startswith(prefix[, start[, end]])`, `b.endswith(suffix[, start[, end]])`, `b.join(iterable)`.
- `b.partition(sep)`, `b.rpartition(sep)`, `b.replace(old, new[, count])`.
- `b.lower()`, `b.upper()`, `b.title()`, `b.capitalize()`, `b.swapcase()`, `b.center(width[, fillchar])`, `b.ljust(...)`, `b.rjust(...)`, `b.zfill(width)`, `b.expandtabs([tabsize])`, `b.lstrip([chars])`, `b.rstrip([chars])`, `b.strip([chars])`, `b.translate(table[, delete])`, `b.format(*args, **kwargs)`.
- `b.isalpha()`, `b.isalnum()`, `b.isascii()`, `b.isdigit()`, `b.islower()`, `b.isspace()`, `b.istitle()`, `b.isupper()`.
- `bytes.maketrans(from, to[, delete])` — таблица для `translate`.

`bytearray` дополнительно: `append(x)`, `extend(it)`, `insert(i, x)`, `pop([i])`, `remove(x)`, `reverse()`, `index`, `count`, `copy()`.

---

## 8. int, float, complex, bool

int:

- `int.bit_length()` — количество бит для `abs(x)`.
- `int.to_bytes(length, byteorder[, signed=False])`, `int.from_bytes(b, byteorder[, signed=False])`.
- `int.conjugate()`.

float:

- `f.is_integer()` — `True`, если `f` целое значение.
- `f.as_integer_ratio()` — пара `(numerator, denominator)`.
- `f.hex()` / `float.fromhex(s)`.
- `f.conjugate()`.

complex: `c.real`, `c.imag`, `c.conjugate()`.

bool: подкласс `int` (`int(True) == 1`, `isinstance(True, int)`).

---

## 9. range

- `r = range(start[, stop[, step]])` — атрибуты `r.start`, `r.stop`, `r.step`.
- `len(r)`, `r[i]` (индекс), `i in r`.
- `r.index(value)`, `r.count(value)`.

---

## 10. object — базовые магические методы

- `__init__(self[, ...])`, `__new__(cls)`.
- `__repr__()`, `__str__()`, `__format__(spec)`.
- `__hash__()`, `__eq__()`, `__ne__()`, `__lt__()`, `__le__()`, `__gt__()`, `__ge__()`.
- `__bool__()`, `__len__()`.
- `__getitem__(key)`, `__setitem__(key, value)`, `__delitem__(key)`.
- `__iter__()`, `__next__()`, `__contains__(x)`.
- `__call__(*args, **kwargs)`.
- `__enter__()`, `__exit__(exc_type, exc, tb)` — контекстные менеджеры.
- `__getattr__(name)`, `__getattribute__(name)`, `__setattr__(name, value)`, `__delattr__(name)`.
- `__init_subclass__()`, `__class_getitem__(cls)` (generic types).
- `__copy__()`, `__deepcopy__(memo)`, `__reduce__()`, `__reduce_ex__(protocol)`, `__sizeof__()`, `__subclasshook__()`, `__dir__()`.

---

## 11. Файлы: open, io, pathlib

### open() и методы файлового объекта

- `open(file[, mode[, buffering[, encoding[, errors[, newline[, closefd[, opener]]]]]]])` — режимы `'r'`, `'w'`, `'a'`, `'x'` (исключительное создание), `'+'` (`r+`, `w+`, `a+`), буква `'b'` — бинарный.
- Чтение: `f.read([size])`, `f.readline([size])`, `f.readlines([hint])`.
- Запись: `f.write(s)`, `f.writelines(lines)`.
- Позиционирование: `f.seek(offset[, whence])` (`whence`: 0=`SEEK_SET`, 1=`SEEK_CUR`, 2=`SEEK_END`), `f.tell()`, `f.truncate([size])`.
- Ручное управление: `f.flush()`, `f.close()`.
- Проверки: `f.readable()`, `f.writable()`, `f.seekable()`, `f.isatty()`, `f.fileno()`.
- Атрибуты: `f.mode`, `f.name`, `f.closed`, `f.encoding`, `f.newlines`.
- Используйте `with open(...) as f:` — автоматический `close`.

### pathlib.Path

- `Path(...)`, `Path.cwd()`, `Path.home()`.
- `p.exists()`, `p.is_file()`, `p.is_dir()`, `p.is_symlink()`.
- `p.name`, `p.stem`, `p.suffix`, `p.suffixes`, `p.parent`, `p.parents`, `p.parts`, `p.anchor`.
- `p.mkdir(parents=False, exist_ok=False)`, `p.rmdir()`, `p.unlink(missing_ok=False)`, `p.touch(exist_ok=True)`.
- `p.read_text([encoding[, errors]])`, `p.read_bytes()`, `p.write_text(data[, encoding[, errors]])`, `p.write_bytes(data)`.
- `p.open([mode[, buffering[, encoding[, errors[, newline]]]]])`.
- `p.rename(target)`, `p.replace(target)`, `p.resolve(strict=False)`, `p.absolute()`, `p.as_posix()`.
- `p.iterdir()`, `p.glob(pattern)`, `p.rglob(pattern)`.
- `p.with_name(name)`, `p.with_suffix(suffix)`, `p.with_stem(stem)`.
- `p.stat()`, `p.lstat()`, `p.chmod(mode)`, `p.samefile(other)`, `p.expanduser()`.

---

## 12. os

- `os.getcwd()`, `os.chdir(path)`.
- `os.listdir(path='.')`, `os.walk(top, topdown=True, onerror=None, followlinks=False)` — даёт `(dirpath, dirnames, filenames)`.
- `os.makedirs(path, exist_ok=False)`, `os.mkdir(path)`, `os.remove(path)`/`os.unlink(path)`, `os.rmdir(path)`, `os.rename(a, b)`, `os.replace(a, b)`.
- `os.path`: `exists/isfile/isdir/islink`, `os.path.join`, `os.path.dirname`, `os.path.basename`, `os.path.splitext`, `os.path.abspath`, `os.path.relpath`, `os.path.normpath`, `os.path.realpath`, `os.path.expanduser`.
- `os.environ` (dict-like), `os.getenv(name[, default])`, `os.system(cmd)`, `os.popen(cmd)`.
- Константы: `os.sep`, `os.altsep`, `os.pathsep`, `os.linesep`, `os.name`.

---

## 13. sys

- `sys.argv` — список аргументов командной строки.
- `sys.path` — пути импорта; `sys.modules` — загруженные модули.
- `sys.stdin`, `sys.stdout`, `sys.stderr`.
- `sys.exit([status])` — выход с кодом.
- `sys.exc_info()` — информация о текущей исключительной ситуации `(type, value, traceback)`.
- `sys.version_info`, `sys.version`, `sys.implementation`.
- `sys.maxsize`, `sys.getrecursionlimit()/setrecursionlimit(n)`.
- `sys.getfilesystemencoding()`, `sys.getdefaultencoding()`.

---

## 14. datetime

### Класс `datetime.datetime`

- Фабрики: `datetime.now([tz])`, `datetime.today()`, `datetime.fromtimestamp(ts[, tz])`, `datetime.strptime(s, fmt)`, `datetime.fromisoformat(s)`, `datetime.combine(date, time)`.
- Методы: `.date()`, `.time()`, `.timestamp()`, `.isoformat([sep])`, `.strftime(fmt)`, `.strptime`? (нет у экземпляра), `.weekday()`, `.isoweekday()`, `.isocalendar()`, `.replace(**kw)`, `.year`, `.month`, `.day`, `.hour`, `.minute`, `.second`, `.microsecond`, `.tzinfo`, `.fold`.

### Класс `datetime.timedelta`

- Конструктор: `timedelta(days=0, seconds=0, microseconds=0, milliseconds=0, minutes=0, hours=0, weeks=0)`.
- `td.total_seconds()` — суммарное количество секунд (float).
- Атрибуты: `td.days`, `td.seconds`, `td.microseconds`.
- Арифметика: `date + timedelta`, `timedelta + timedelta`, `abs(td)`.

### Класс `datetime.date`

- `date.today()`, `date.fromordinal(n)`, `date.fromisoformat(s)`.
- `.toordinal()`, `.weekday()`, `.isoweekday()`, `.isocalendar()`, `.isoformat()`, `.replace(...)`, `.year`, `.month`, `.day`.

### Класс `datetime.time`

- `time(hour=0, minute=0, second=0, microsecond=0, tzinfo=None)`.
- `.isoformat()`, `.strptime(s, fmt)`, `.replace()`, `.utcoffset()`, `.tzname()`, `.dst()`.

### Класс `datetime.timezone`

- `timezone(offset[, name])`, `timezone.utc`.
- `.utcoffset()`, `.tzname()`, `.dst()`, `.fromutc()`.

### Примеры форматов

`%Y` (4-значный год), `%m`, `%d`, `%H` (часы), `%M` (минуты), `%S`, `%f` (микросекунды), `%A`/`%a` (день недели), `%B`/`%b` (месяц), `%j`.
Пример: `dt.strftime('%Y-%m-%d %H:%M:%S')`.

---

## 15. json

- `json.dumps(obj[, skipkeys=False, ensure_ascii=True, check_circular=True, allow_nan=True, cls=None, indent=None, separators=None, default=None, sort_keys=False])` — в строку.
- `json.loads(s[, cls=None, object_hook=None, parse_float=None, parse_int=None, parse_constant=None, object_pairs_hook=None])` — из строки.
- `json.dump(obj, fp[, ...])`, `json.load(fp[, ...])` — в файл.
- `json.JSONDecodeError` — исключение с атрибутами `.msg`, `.doc`, `.pos`.
- Полезные параметры: `indent=2` (pretty-print), `ensure_ascii=False` (не escape'ить Unicode), `sort_keys=True`, `default=callable` (как обрабатывать несериализуемые объекты), `cls=JSONEncoder` (свой класс).

---

## 16. re

### `re.compile(pattern[, flags])` → Pattern

- `p.search(s[, pos[, endpos]])`, `p.match(s)`, `p.fullmatch(s)` — поиск в строке.
- `p.findall(s)` — все совпадения (список строк или кортежей групп).
- `p.finditer(s)` — итератор по `Match`.
- `p.sub(repl, s[, count=0])` — замена; `repl` — строка с `\1`, `\g<name>` или функция `lambda m: ...`.
- `p.subn(repl, s)` — `(new_string, number_of_subs_made)`.
- `p.split(s[, maxsplit])` — разделение по совпадениям.
- `p.pattern` — исходная строка, `p.flags` — флаги, `p.groups` — число групп, `p.groupindex` — имена групп.

### `re.Match` (объект совпадения)

- `m.group([i])` — `m.group(0)` всё совпадение, `m.group(1)` — группа, `m.group('name')` — по имени.
- `m.groups()` — кортеж всех групп.
- `m.groupdict()` — словарь имён групп → значения.
- `m.start([i])`, `m.end([i])`, `m.span([i])` — индексы начала/конца (`span(i) == (start(i), end(i))`).
- `m.string` — строка поиска, `m.re` — объект pattern.
- `m.expand(template)` — строка с `\1`/`\g<name>` подставленная из групп.

### re-функции (без предварительной компиляции)

- `re.match(pattern, string[, flags])`, `re.search`, `re.fullmatch`, `re.findall`, `re.finditer`, `re.sub`, `re.subn`, `re.split`, `re.escape(s)` — escape-спецсимволов, `re.purge()` — очистка кэша.
- Флаги: `re.IGNORECASE`/`re.I`, `re.MULTILINE`/`re.M`, `re.DOTALL`/`re.S`, `re.VERBOSE`/`re.X`, `re.ASCII`/`re.A`, `re.UNICODE`/`re.U`, `re.LOCALE`, `re.DEBUG`.
- Синтаксис: `.` любой символ, `^`/`$` границы строки, `[]` класс символов, `()` группа, `(?:...)` группа без захвата, `(?P<name>...)` именованная группа, `|` альтернатива, `*`, `+`, `?`, `{m,n}`, ленивые `*?`, `+?`, `??`, `\d`, `\w`, `\s`, `\b`, `\D`, `\W`, `\S`, `[^...]`, `\A`/`\Z` начало/конец строки.

---

## 17. functools

- `functools.partial(func, *args, **kwargs)` — вызываемый объект с предзаполненными аргументами.
- `functools.reduce(function, iterable[, initializer])` — свёртка.
- `functools.lru_cache(maxsize=128, typed=False)` и `functools.cache` — мемоизация (декоратор).
- `functools.wraps(wrapped[, assigned, updated])` — копирует метаданные функции в декоратор.
- `functools.total_ordering` — декоратор: определи `__eq__` и один из `__lt__/__le__/__gt__/__ge__`, остальные выводятся.
- `functools.cmp_to_key(cmp)` — адаптер функции сравнения для `sort`.
- `functools.singledispatch` — диспетчер по типу первого аргумента.

---

## 18. itertools

- `itertools.chain(*iterables)`, `itertools.chain.from_iterable(iterable)`.
- `itertools.combinations(iterable, r)`, `itertools.permutations(iterable[, r])`, `itertools.product(*iterables[, repeat])`, `itertools.combinations_with_replacement(iterable, r)`.
- `itertools.count([start[, step]])`, `itertools.cycle(iterable)`, `itertools.repeat(object[, times])`.
- `itertools.islice(iterable, start, stop[, step])`, `itertools.takewhile(predicate, iterable)`, `itertools.dropwhile(predicate, iterable)`, `itertools.filterfalse(predicate, iterable)`.
- `itertools.tee(iterable[, n=2])`, `itertools.starmap(function, iterable)`, `itertools.accumulate(iterable[, func[, initial]])`, `itertools.compress(data, selectors)`.
- `itertools.groupby(iterable[, key])` — группирует идущие подряд равные элементы; возвращает `(key, iterator)`.
- `itertools.zip_longest(*iterables[, fillvalue])`.

---

## 19. collections

- `collections.Counter([iterable or mapping])`:
  - `c.most_common([n])` — самые частые элементы и частоты.
  - `c.elements()` — итератор: элемент `n` раз, где `n = count`.
  - `c.update(...)`, `c.subtract(...)`.
- `collections.defaultdict(default_factory)` — словарь: недостающий ключ → `default_factory()`.
- `collections.deque([iterable[, maxlen]])`:
  - `d.append(x)`, `d.appendleft(x)`, `d.pop()`, `d.popleft()`, `d.extend(it)`, `d.extendleft(it)`, `d.insert(i, x)`, `d.remove(x)`, `d.index(x[, start[, end]])`, `d.count(x)`, `d.reverse()`, `d.rotate([n])`, `d.clear()`, `d.copy()`, `d.maxlen` (атрибут).
- `collections.namedtuple(typename, field_names[, defaults])` — кортеж с именованными полями (`Point(x=1, y=2)`, `._asdict()`, `._replace(**kwargs)`, `._fields`).
- `collections.OrderedDict()` — словарь с порядком вставки; `move_to_end(key[, last=True])`, `popitem(last=True)`.
- `collections.ChainMap(*maps)` — объединение словарей: поиск по `maps` в порядке, запись в первый.
- `collections.UserDict`, `UserList`, `UserString` — обёртки для наследования.

---

## 20. dataclasses, typing, contextlib (сокращённо)

- `dataclasses.dataclass` — автосоздание `__init__`, `__repr__`, `__eq__` из аннотированных полей; `field(default_factory=list)`.
- `typing`: `List`, `Dict`, `Tuple`, `Set`, `Optional`, `Union`, `Any`, `Callable`, `Iterable`, `Iterator`, `Sequence`, `Mapping`, `Literal` (3.8+).
- `contextlib.suppress(Exception)` — контекстный менеджер, игнорирующий исключение; `contextlib.contextmanager` — декоратор для создания контекстных менеджеров.

---

## 21. Полезные идиомы и частые задачи

- Чтение файла: `text = Path('f.txt').read_text(encoding='utf-8')` или `with open('f.txt', encoding='utf-8') as f: text = f.read()`.
- Запись: `Path('f.txt').write_text(text, encoding='utf-8')`.
- Итерация с индексами: `for i, v in enumerate(seq, 1): ...`.
- Пары в обратном порядке: `for a, b in zip(xs, xs[1:]): ...`.
- Частоты: `Counter(words).most_common(5)`.
- Уникальность с сохранением порядка: `list(dict.fromkeys(seq))`.
- Сортировка по ключу: `sorted(items, key=lambda x: x[1], reverse=True)`.
- Поиск в строке: `'sub' in s`, `s.find('x')`, `re.search(r'\d+', s)`.
- Массовая замена: `s.replace('a', 'b')`, `p.sub('a', 'b', s)`.
- Создание директории: `Path('a/b').mkdir(parents=True, exist_ok=True)`.
- Обход директории: `for p in Path('dir').rglob('*.py'): ...` или `os.walk`.
- Парсинг аргументов: `argparse` — `parser.add_argument('--flag', type=int)`, `args = parser.parse_args()`.
- Основной блок: `if __name__ == '__main__': main()`.
- Декораторы: `@functools.cache`, `@staticmethod`, `@classmethod`, `@property`, `@dataclasses.dataclass`, `@contextmanager`.
- Обработка ошибок: `try: ... except (ValueError, KeyError) as e: ... finally: ...`.

---

## 22. Примеры с классами, MRO и lambda

### Базовый класс с методами, свойствами и статикой

```python
class Person:
    species = 'Homo sapiens'          # атрибут класса

    def __init__(self, name, age):    # вызывается при создании экземпляра
        self.name = name              # атрибут экземпляра
        self.age = age

    def __repr__(self):               # официальное представление объекта
        return f'Person({self.name!r}, {self.age})'

    def __str__(self):                # "дружелюбное" представление
        return f'{self.name} — {self.age} лет'

    @property                          # свойство: доступ как к атрибуту
    def is_adult(self):
        return self.age >= 18

    @classmethod                       # метод класса (первый аргумент — cls)
    def kind(cls):
        return cls.species

    @staticmethod                      # статический метод (без cls и self)
    def hello():
        return 'Привет!'

    def greet(self):
        return f'{self.hello()} {self.name}!'

p = Person('Анна', 30)
print(p)              # Анна — 30 лет
print(repr(p))        # Person('Анна', 30)
print(p.is_adult)     # True
print(Person.kind())  # Homo sapiens
print(p.greet())      # Привет! Анна!
```

### MRO (Method Resolution Order)

Порядок, в котором Python ищет методы/атрибуты по MRO (C3-линейнизация). Для `class C(A, B)` порядок — `C, A, B, object`: первым идёт `C`, потом `A`, потом `B`. Метод с первого класса в MRO, где он есть, выигрывает.

```python
class A:
    def who(self): return 'A'

class B:
    def who(self): return 'B'

class C(A, B):
    pass

print([c.__name__ for c in C.__mro__])
# ['C', 'A', 'B', 'object']
print(C().who())   # 'A' — A идёт раньше B в порядке C, A, B, object

class D(B, A):
    pass
print([c.__name__ for c in D.__mro__])
# ['D', 'B', 'A', 'object']
print(D().who())   # 'B'
```

Другие способы увидеть MRO: `C.mro()` (список), `C.__bases__` (прямые родители).

Сплошная иерархия:

```python
class Animal:
    def speak(self): return '...'

class Dog(Animal):
    def speak(self): return 'Гав!'

class Puppy(Dog):
    pass

print([c.__name__ for c in Puppy.__mro__])
# ['Puppy', 'Dog', 'Animal', 'object']
print(Puppy().speak())   # 'Гав!'
```

### super() — вызов метода следующего класса в MRO

```python
class Base:
    def __init__(self):
        self.a = 1

class Mid(Base):
    def __init__(self):
        super().__init__()   # -> Base.__init__ (следующий в MRO после Mid)
        self.b = 2

m = Mid()
print(m.a, m.b)   # 1 2
```

Ромбовидное наследование с super():

```python
class A:
    def work(self): return 'A'

class B(A):
    def work(self): return 'B -> ' + super().work()

class C(A):
    def work(self): return 'C -> ' + super().work()

class D(B, C):
    pass

print([c.__name__ for c in D.__mro__])
# ['D', 'B', 'C', 'A', 'object']
print(D().work())
# 'B -> C -> A'
```

### Примеры lambda

`lambda` — анонимная функция из одного выражения; используется там, где удобнее не заводить `def`.

```python
double = lambda x: x * 2
print(double(21))                     # 42

two_args = lambda x, y: x + y
print(two_args(2, 3))                 # 5

xs = [-3, 1, -2, 4]
print(sorted(xs, key=lambda x: abs(x)))        # [1, -2, -3, 4]
print(list(map(lambda x: x + 1, [1, 2, 3])))   # [2, 3, 4]
print(list(filter(lambda x: x > 1, [1, 2, 3])))  # [2, 3]

pairs = [(1, 'b'), (0, 'a'), (2, 'c')]
print(sorted(pairs, key=lambda p: (p[1], p[0])))  # [(0, 'a'), (1, 'b'), (2, 'c')]

# Ограничения: одно выражение, нет утверждений/docstring,
# для сложной логики лучше использовать def.
```

### Методы с двойным подчёркиванием и контекстные менеджеры

```python
class Stack:
    def __init__(self):
        self.items = []
    def push(self, x):
        self.items.append(x)
    def __len__(self):
        return len(self.items)
    def __getitem__(self, i):
        return self.items[i]
    def __contains__(self, x):
        return x in self.items
    def __iter__(self):
        return iter(self.items)
    def __call__(self):                # объект становится вызываемым
        return list(self.items)

s = Stack(); s.push(1); s.push(2)
print(len(s), 2 in s, s[0], s())       # 2 True 1 [1, 2]

class Ctx:
    def __enter__(self):
        print('enter'); return self
    def __exit__(self, *exc):
        print('exit'); return False

with Ctx() as c:
    print('body')
# вывод:
# enter
# body
# exit
```

---

*Документ создан как справочник: точечно найти нужный метод можно по названию над соответствующим блоком. Полную документацию — `help(объект.метод)` или `help(тип)`.*
