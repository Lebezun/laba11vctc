# Звіт: Лабораторна робота №8 - Makefile для автоматизації складання

## 1. Вступ

Це робота демонструє використання Makefile для автоматизації процесу складання програм на мові C. Makefile визначає залежності між вихідними файлами та командами для їхної компіляції.

---

## 2. Структура проекту

### Файли проекту:

```
t:\sysprog\laba8\
├── main.c                # Головний файл програми
├── utils.c               # Модуль з утилітами для роботи зі строками
├── utils.h               # Заголовний файл для utils.c
├── math_utils.c          # Модуль з математичними функціями
├── math_utils.h          # Заголовний файл для math_utils.c
├── Makefile              # Файл для автоматизації складання (Unix)
└── build.bat             # Альтернативний скрипт для Windows
```

---

## 3. Описання вихідних файлів

### 3.1 main.c
Головний файл програми, який демонструє використання функцій з обох утилітарних модулів.

**Функціональність:**
- Виведення інформації про програму
- Демонстрація конкатенації строк
- Демонстрація математичних операцій

### 3.2 utils.c та utils.h
Модуль з утилітами для роботи зі строками.

**Функції:**
- `print_separator()` - вивести розділювач лінію
- `string_concat(str1, str2, str3, result)` - конкатенація трьох строк

### 3.3 math_utils.c та math_utils.h
Модуль з математичними функціями.

**Функції:**
- `add(a, b)` - додавання
- `subtract(a, b)` - віднімання
- `multiply(a, b)` - множення
- `divide(a, b)` - ділення (з перевіркою на нуль)
- `max(a, b)` - максимум
- `min(a, b)` - мінімум

---

## 4. Makefile - детальний опис

### 4.1 Змінні Makefile

```makefile
# Компілятор
CC = gcc

# Флаги компіляції для звичайної збірки
CFLAGS = -Wall -Wextra -O2

# Флаги компіляції для debug версії
CFLAGS_DEBUG = -Wall -Wextra -g -O0

# Бібліотеки для лінкування
LIBS = -lm

# Назва вихідного файлу
TARGET = program

# Вихідні файли
SOURCES = main.c utils.c math_utils.c

# Заголовні файли
HEADERS = utils.h math_utils.h

# Об'єктні файли
OBJECTS = main.o utils.o math_utils.o
```

### 4.2 Цілі (Targets)

#### `all` (за замовчуванням)
Компілює всі вихідні файли та створює виконуваний файл.

```bash
make all
```

**Процес:**
1. Перевіряються залежності (main.o, utils.o, math_utils.o)
2. Компілюються лише змінені файли
3. Лінкуються об'єктні файли в執行файл

#### `clean`
Видаляє всі проміжні файли (*.o) та виконуваний файл.

```bash
make clean
```

**Видаляються файли:**
- *.o (об'єктні файли)
- program (виконуваний файл)
- program_debug (debug версія)

#### `debug`
Компілює програму з символами для налагодження.

```bash
make debug
```

**Особливості:**
- Флаг `-g` додає информацію про налагодження
- Флаг `-O0` вимикає оптимізацію для кращої відладки
- Створюється файл `program_debug`

#### `install`
Копіює виконуваний файл у системну папку.

```bash
make install
```

**На Unix системах:** копіює у `/usr/local/bin`
**На Windows:** потрібні адміністраторські права

#### `uninstall`
Видаляє встановлений файл.

```bash
make uninstall
```

#### `run`
Компілює та запускає програму одною командою.

```bash
make run
```

#### `help`
Виводить інформацію про доступні цілі.

```bash
make help
```

#### `info`
Виводить інформацію про поточну конфігурацію проекту.

```bash
make info
```

---

## 5. Правила компіляції

### Основні правила:

```makefile
main.o: main.c $(HEADERS)
	$(CC) $(CFLAGS) -c main.c

utils.o: utils.c utils.h
	$(CC) $(CFLAGS) -c utils.c

math_utils.o: math_utils.c math_utils.h
	$(CC) $(CFLAGS) -c math_utils.c

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS) $(LIBS)
```

**Як це працює:**
- Кожен .o файл залежить від відповідного .c файлу та заголовних файлів
- Якщо .c файл був змінений після .o, файл перекомпілюється
- Фінальний виконуваний файл залежить від всіх .o файлів

---

## 6. Приклади використання

### Звичайна збірка:
```bash
make
# або
make all
```

### Збірка з налагодженням:
```bash
make debug
# Потім запустити з GDB:
gdb ./program_debug
```

### Очищення:
```bash
make clean
```

### Встановлення:
```bash
make install
```

### Запуск:
```bash
make run
```

### Зміна компілятора:
```bash
make CC=clang
```

### Зміна флагів:
```bash
make CFLAGS="-g -O0"
```

---

## 7. Перевірка залежностей

### Сценарій 1: Зміна utils.c
```bash
make clean
make
# Виконується повна компіляція

# Змінюємо utils.c
# Виконуємо make знову

make
# Перекомпілюється лише utils.c та utils.o
# Лінкування виконується повторно
```

### Сценарій 2: Зміна utils.h
```bash
# utils.h використовується в main.c
# Тому, змінивши utils.h, перекомпілюється main.c

# Проте utils.o залежить від utils.h напрямку
# Тому перекомпілюється і utils.o

make
# Результат: main.c, utils.c перекомпіловуються
# Потім виконується лінкування
```

---

## 8. Переваги Makefile

1. **Автоматична перевірка залежностей** - перекомпілюються лише змінені файли
2. **Підвищення швидкості** - великі проекти складаються швидше
3. **Зручність** - одна команда замість багатьох
4. **Портативність** - працює на всіх Unix-like системах
5. **Документація** - Makefile служить документацією процесу збірки

---

## 9. Розширені можливості реалізовані в проекті

### ✓ Три вихідні файли
- main.c, utils.c, math_utils.c

### ✓ Ціль install
```makefile
install: $(TARGET)
	@echo "Installing $(TARGET) to $(INSTALL_DIR)..."
	@if not exist $(INSTALL_DIR) mkdir $(INSTALL_DIR)
	@copy $(TARGET) $(INSTALL_DIR)\$(TARGET) >nul
```

### ✓ Ціль debug
```makefile
debug: clean
	@echo "Building debug version..."
	$(CC) $(CFLAGS_DEBUG) -o $(TARGET)_debug $(SOURCES) $(LIBS)
```

### ✓ Змінна LIBS
```makefile
LIBS = -lm
# Використовується при лінкуванні
$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS) $(LIBS)
```

### ✓ Змінні CC та CFLAGS
- Легко змінюються для різних компіляторів та параметрів
- Можна переписати з командного рядка: `make CC=clang CFLAGS="-g"`

---

## 10. Результати виконання

### Структура після успішної компіляції:

```
project/
├── main.o              # Об'єктний файл main.c
├── utils.o             # Об'єктний файл utils.c  
├── math_utils.o        # Об'єктний файл math_utils.c
├── program             # Виконуваний файл (на Linux/Mac)
│                        # або program.exe (на Windows)
└── program_debug       # Версія для налагодження (якщо `make debug`)
```

### Очікуваний вивід програми:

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

---

## 11. Команди для тестування на Unix системі

```bash
# Первинна компіляція
$ make
Compiling main.c...
Compiling utils.c...
Compiling math_utils.c...
Linking program...
Build complete: program

# Перевірка залежностей - змінюємо utils.c
$ echo "// modified" >> utils.c
$ make
Compiling utils.c...
Linking program...
Build complete: program

# Debug версія
$ make debug
Building debug version...
Debug build complete: program_debug

# Запуск
$ make run
Running program...
=== Makefile Lab Assignment ===
...

# Встановлення
$ make install
Installing program to /usr/local/bin/...
Installation copy complete

# Очищення
$ make clean
Cleaning intermediate files...
Clean complete
```

---

## 12. Для Windows користувачів

У проекту також є `build.bat` - аналог Makefile для Windows.

```cmd
REM Звичайна компіляція
build.bat all

REM Debug версія
build.bat debug

REM Очищення
build.bat clean
```

---

## 13. Висновки

Цей проект демонструє:
- Як використовувати Makefile для автоматизації процесу компіляції
- Управління залежностями між файлами
- Використання змінних та вбудованих правил Make
- Реалізацію спеціалізованих цілей (clean, install, debug)
- Оптимізацію процесу складання великих проектів

Makefile є невід'ємною частиною робочого процесу розробника, забезпечуючи швидку та надійну компіляцію програм.

---

**Автор:** Студент системного програмування  
**Дата:** 2026  
**Версія:** 1.0
