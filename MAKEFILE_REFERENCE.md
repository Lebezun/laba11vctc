# Довідник по Makefile

## Зміст
1. [Базова синтаксис](#базова-синтаксис)
2. [Змінні](#змінні)
3. [Правила](#правила)
4. [Вбудовані змінні](#вбудовані-змінні)
5. [Функції](#функції)
6. [Спеціальні цілі](#спеціальні-цілі)
7. [Поради та трюки](#поради-та-трюки)

---

## Базова синтаксис

### Структура правила:

```makefile
ціль: залежність1 залежність2
[TAB] команда
```

**Важливо:** Перед командою ОБОВ'ЯЗКОВО має бути символ табуляції (не пробіли)!

### Приклад:

```makefile
program: main.o utils.o
	gcc -o program main.o utils.o

main.o: main.c
	gcc -c main.c
```

---

## Змінні

### Визначення та використання:

```makefile
# Визначення змінної
VARIABLE_NAME = value

# Розширення змінної
gcc $(VARIABLE_NAME)
```

### Приклади у нашому проекті:

```makefile
CC = gcc
CFLAGS = -Wall -Wextra -O2
LIBS = -lm
TARGET = program
SOURCES = main.c utils.c math_utils.c
OBJECTS = main.o utils.o math_utils.o

# Використання:
$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS) $(LIBS)
```

### Види змінних:

**1. Звичайні змінні:**
```makefile
VAR = value
```

**2. Zmíни умовного розширення:**
```makefile
VAR ?= default_value  # Встановиться лише якщо VAR не визначена
```

**3. Змінні з додаванням:**
```makefile
CFLAGS += -Wall  # Додає до існуючого значення
```

---

## Правила

### Типи правил:

**1. Експліцитні правила:**
```makefile
main.o: main.c
	gcc -c main.c
```

**2. Статистичні правила (Pattern Rules):**
```makefile
%.o: %.c
	$(CC) $(CFLAGS) -c $<
```

### Автоматичні змінні в правилах:

| Змінна | Значення |
|--------|----------|
| `$@` | Ім'я цілі |
| `$<` | Ім'я першої залежності |
| `$^` | Усі залежності |
| `$+` | Усі залежності (з повторенням) |
| `$?` | Залежності, що змінилися |

### Приклад з автоматичними змінними:

```makefile
%.o: %.c
	@echo "Компіляція $<..."
	$(CC) $(CFLAGS) -c $< -o $@
```

---

## Вбудовані змінні

| Змінна | Значення за замовчуванням |
|--------|---------------------------|
| `CC` | cc |
| `CFLAGS` | (порожньо) |
| `RM` | rm -f |
| `RMDIR` | rm -rf |

### Переписання вбудованих змінних:

```bash
make CC=gcc CFLAGS="-O2 -Wall"
```

---

## Функції

### Текстові функції:

**1. subst - заміна тексту:**
```makefile
result := $(subst old,new,text)
```

**2. patsubst - заміна за шаблоном:**
```makefile
OBJECTS = $(patsubst %.c,%.o,$(SOURCES))
```

**3. wildcard - пошук файлів:**
```makefile
SOURCES = $(wildcard *.c)
```

**4. shell - виконання команди оболонки:**
```makefile
VERSION = $(shell git describe --tags)
```

### Приклади у проекті:

```makefile
# Якби у проекту було багато файлів:
SOURCES = $(wildcard *.c)
OBJECTS = $(patsubst %.c,%.o,$(SOURCES))
```

---

## Спеціальні цілі

### .PHONY - не справжні цілі

```makefile
.PHONY: clean install debug help

clean:
	rm -f *.o program

# Важливо: .PHONY уповільнює пошук файлу з іменем "clean"
# і завжди виконує команду
```

### .PRECIOUS - важливі проміжні файли

```makefile
.PRECIOUS: %.o

# Makefile не видалятиме такі файли
```

### .SILENT - без виведення команд

```makefile
.SILENT: help info

help:
	@echo "Available targets..."
```

### .NOTPARALLEL - послідовне виконання

```makefile
.NOTPARALLEL: clean all
```

---

## Керування виведенням

### Приховування команд:

```makefile
# Без @ - виводиться команда:
main.o: main.c
	gcc -c main.c

# З @ - команда прихована:
main.o: main.c
	@gcc -c main.c
```

### Приховування помилок:

```makefile
clean:
	-rm -f *.o program
	# Мінус перед командою дозволяє продовжити, якщо команда не вдалася
```

### Контролю дослідження команди:

```makefile
debug:
	@echo "Building debug version..."
	$(CC) $(CFLAGS_DEBUG) -o program_debug *.c
```

---

## Умовні конструкції

### Синтаксис:

```makefile
ifdef VARIABLE
# команди якщо VARIABLE визначена
endif

ifndef VARIABLE
# команди якщо VARIABLE не визначена
endif

ifeq (value1,value2)
# команди якщо значення рівні
endif

ifneq (value1,value2)
# команди якщо значення не рівні
endif
```

### Приклад:

```makefile
ifdef DEBUG
CFLAGS += -g -O0
else
CFLAGS += -O2
endif
```

---

## Включення інших файлів

### Синтаксис:

```makefile
include other.mk
-include optional.mk  # Мінус робить помилку некритичною
```

---

## Поради та трюки

### 1. Визначення всіх цілей на початку:

```makefile
.PHONY: all clean debug install help info run
```

### 2. Структурована організація:

```makefile
# VARIABLES
# RULES
# SPECIAL TARGETS
# INFORMATION TARGETS
```

### 3. Документація у Makefile:

```makefile
# Основна цель - збірка програми
all: $(TARGET)
```

### 4. Перевірка файлів перед використанням:

```makefile
$(TARGET): $(SOURCES) $(HEADERS)
	# Цей таргет залежить від всіх .c і .h файлів
```

### 5. Обробка помилок компіляції:

```makefile
all:
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES) || exit 1
	@echo "Build successful"
```

### 6. Вивід інформації в процесі збірки:

```makefile
%.o: %.c
	@echo "Compiling $<..."
	@$(CC) $(CFLAGS) -c $< -o $@
```

### 7. Паралельна компіляція:

```bash
# На багатоядерній системі
make -j4  # 4 паралельні процеси
```

### 8. Версійність:

```makefile
VERSION = 1.0
PROGRAM = myapp-$(VERSION)
```

---

## Порядок виконання

Якщо запустити `make` у проекті:

```
1. Читається Makefile
2. Встановлюються змінні
3. Перевіряється, які цілі потрібно побудувати
4. Перевіряються залежності кожної цілі
5. Якщо залежність старіша - перебудовується
6. Виконуються команди для кожної цілі в порядку залежностей
```

---

## Отладка Makefile

### Перевірка синтаксису:

```bash
make -n  # Виводить команди без виконання
make -d  # Повне отладкова інформація
```

### Вивід значень змінних:

```makefile
debug-vars:
	@echo "CC = $(CC)"
	@echo "CFLAGS = $(CFLAGS)"
	@echo "OBJECTS = $(OBJECTS)"
```

### Перевірка залежностей:

```bash
gcc -MM *.c  # Виводить залежності для Make
```

---

## Приклади реальних проектів

### Проста програма (наш проект):

```makefile
CC = gcc
CFLAGS = -Wall -Wextra
LIBS = -lm

program: main.o utils.o math_utils.o
	$(CC) $(CFLAGS) -o program $^ $(LIBS)

%.o: %.c
	$(CC) $(CFLAGS) -c $<

clean:
	rm -f *.o program
```

### Бібліотека:

```makefile
LIBRARY = libutils.a
OBJECTS = utils.o helpers.o

$(LIBRARY): $(OBJECTS)
	ar rcs $@ $^

%.o: %.c
	gcc -c -fPIC $<

clean:
	rm -f *.o $(LIBRARY)
```

### Документація:

```makefile
DOCS = $(wildcard *.md)
HTML = $(patsubst %.md,%.html,$(DOCS))

all: $(HTML)

%.html: %.md
	markdown $< > $@

clean:
	rm -f $(HTML)
```

---

## Лишній синтаксис

### Коментарі:

```makefile
# Це коментар
TARGET = program  # Це також коментар
```

### Продовження лінії:

```makefile
CFLAGS = -Wall \
         -Wextra \
         -O2

# Еквівалентно:
CFLAGS = -Wall -Wextra -O2
```

### Макроси (через define):

```makefile
define compile_c
	@echo "Compiling $<..."
	$(CC) $(CFLAGS) -c $<
endef

%.o: %.c
	$(compile_c)
```

---

## Корисні посилання

- GNU Make Manual: https://www.gnu.org/software/make/manual/
- Makefile Best Practices: https://make.mad-scientist.net/
- Advanced Make Techniques: https://www.gnu.org/software/make/

---

**Версія:** 1.0  
**Обновлено:** 2026
