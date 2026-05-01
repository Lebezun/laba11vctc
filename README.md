# Лабораторна робота №11: Makefile для автоматизації складання

## 📋 Огляд

Цей проект демонструє використання Makefile для автоматизації процесу компіляції програм на мові C. Програма складається з трьох модулів:
- **main.c** - головна програма
- **utils.c** - утилітарні функції для роботи зі строками
- **math_utils.c** - математичні функції

## 📂 Структура файлів

```
├── main.c              # Головна програма
├── utils.c             # Модуль утилітарних функцій
├── utils.h             # Заголовний файл utils.c
├── math_utils.c        # Модуль математичних функцій
├── math_utils.h        # Заголовний файл math_utils.c
├── Makefile            # Файл для автоматизації (Unix/Linux/Mac)
├── build.bat           # Альтернативний скрипт для Windows
├── demo.sh             # Демонстраційний скрипт
├── README.md           # Цей файл
└── REPORT.md           # Детальний звіт
```

## 🚀 Початок роботи

### На Linux/Mac/WSL з установленим make та gcc:

```bash
# Компіляція
make

# Запуск
./program

# Debug версія
make debug

# Очищення
make clean
```

### На Windows без Unix інструментів:

```cmd
# Компіляція
build.bat all

# Очищення
build.bat clean
```

## 🎯 Доступні цілі Makefile

| Ціль | Опис |
|------|------|
| `make` або `make all` | Стандартна компіляція |
| `make debug` | Компіляція з налагодженням (-g -O0) |
| `make clean` | Видалення проміжних файлів |
| `make run` | Компіляція і запуск |
| `make install` | Встановлення до /usr/local/bin |
| `make uninstall` | Видалення з /usr/local/bin |
| `make help` | Довідка по командам |
| `make info` | Інформація про конфігурацію |

## 🔧 Використання Makefile

### Базова компіляція:
```bash
make
```

### Компіляція з налагодженням:
```bash
make debug
gdb ./program_debug
```

### Зміна компілятора:
```bash
make CC=clang
```

### Зміна флагів компіляції:
```bash
make CFLAGS="-g -O3 -Wall"
```

### Додавання бібліотек:
```bash
make LIBS="-lm -lpthread"
```

## 📊 Структура Makefile

### Змінні:
```makefile
CC = gcc                              # Компілятор
CFLAGS = -Wall -Wextra -O2           # Флаги для звичайної збірки
CFLAGS_DEBUG = -Wall -Wextra -g -O0  # Флаги для debug
LIBS = -lm                            # Підключені бібліотеки
```

### Правила компіляції:
```makefile
main.o: main.c utils.h math_utils.h
	$(CC) $(CFLAGS) -c main.c

utils.o: utils.c utils.h
	$(CC) $(CFLAGS) -c utils.c

math_utils.o: math_utils.c math_utils.h
	$(CC) $(CFLAGS) -c math_utils.c

program: main.o utils.o math_utils.o
	$(CC) $(CFLAGS) -o program main.o utils.o math_utils.o $(LIBS)
```

## 📝 Як працює Makefile

### Перевірка залежностей:
1. Якщо `program` не існує - компілюються всі файли
2. Якщо `main.c` змінився - перекомпілюється `main.o`
3. Якщо `utils.h` змінився - перекомпілюються `main.o` та `utils.o`
4. Якщо `main.o`, `utils.o` або `math_utils.o` змінилися - програма перелінковується

### Приклад компіляції:
```bash
$ make
Compiling main.c...
gcc -Wall -Wextra -O2 -c main.c
Compiling utils.c...
gcc -Wall -Wextra -O2 -c utils.c
Compiling math_utils.c...
gcc -Wall -Wextra -O2 -c math_utils.c
Linking program...
gcc -Wall -Wextra -O2 -o program main.o utils.o math_utils.o -lm
Build complete: program
```

## 🧪 Тестування

### Запуск програми:
```bash
make run
```

### Очікуваний вивід:
```
=== Makefile Lab Assignment ===

String operations:
------------------------------------
Concatenated: Hello World

Math operations:
------------------------------------
Numbers: a = 15, b = 7
Sum: 22
Difference: 8
Product: 105
Division: 2
Max: 15
Min: 7

Program completed successfully!
```

## 🔍 Практичні приклади

### Сценарій 1: Зміна однієї функції
```bash
# Редагуємо utils.c
nano utils.c

# Повторна компіляція
make
# Результат: перекомпілюється тільки utils.o, залишальні файли не змінюються
```

### Сценарій 2: Зміна заголовного файлу
```bash
# Редагуємо utils.h
nano utils.h

# Повторна компіляція
make
# Результат: main.o і utils.o перекомпілюються, бо обидва залежать від utils.h
```

### Сценарій 3: Повна переборка
```bash
make clean
make
# Видаляються всі проміжні файли та програма, потім вся система перекомпілюється
```

## 💡 Переваги Makefile

✅ **Автоматична перевірка залежностей** - лише необхідні файли перекомпілюються  
✅ **Швидкість** - на великих проектах економія часу значна  
✅ **Портативність** - працює на Unix/Linux/Mac/Windows (з make)  
✅ **Документація** - Makefile служить описом процесу збірки  
✅ **Параметризація** - легко змінювати компілятор та флаги  
✅ **Спеціальні цілі** - clean, install, debug, тощо  

## 📚 Розширена документація

Див. [REPORT.md](REPORT.md) для детального опису:
- Архітектури проекту
- Кожної цілі Makefile
- Примерів використання
- Перевірки залежностей
- Очікуваних результатів

## 🛠️ Вимоги

### На Unix/Linux/Mac:
```bash
# Встановити GCC та Make
sudo apt-get install build-essential  # Debian/Ubuntu
brew install gcc make                  # macOS
```

### На Windows:
- Опція 1: Встановити [MinGW](http://www.mingw.org/)
- Опція 2: Використати WSL (Windows Subsystem for Linux)
- Опція 3: Використати `build.bat` для простої компіляції

## ❓ FAQ

**Питання:** Чому Makefile краще за ручну компіляцію?
**Відповідь:** На великих проектах це може бути десятки файлів. Makefile забезпечує автоматичну перевірку залежностей і перекомпілює лише те, що змінилося.

**Питання:** Як я можу використовувати інший компілятор?
**Відповідь:** `make CC=clang` або відредагуйте `CC = gcc` в Makefile.

**Питання:** Що робить флаг `-Wall -Wextra`?
**Відповідь:** Це увімкнення додаткових попереджень компілятора, що допомагає знайти потенційні помилки.

**Питання:** Для чого флаг `-O2`?
**Відповідь:** Це рівень оптимізації компілятора, який прискорює執行програми.

---

**Версія:** 1.0  
**Автор:** Студент системного програмування  
**Ліцензія:** MIT
