# PromQL Quick Reference Guide

## Вступ до PromQL

PromQL (Prometheus Query Language) — це мова для запитування часових рядів у Prometheus. 

## 📌 Базовий синтаксис

### Типи запитів

**1. Миттєве значення (Instant Query)**
```promql
node_cpu_seconds_total
```
Повертає найновіше значення метрики.

**2. Діапазон значень (Range Query)**
```promql
node_cpu_seconds_total[5m]
```
Повертає всі значення за останні 5 хвилин.

**3. Агрегація**
```promql
sum(node_cpu_seconds_total)
avg(node_memory_MemTotal_bytes)
max(node_filesystem_avail_bytes)
```

## 🔍 Фільтрація метрик

### Точна відповідність
```promql
node_cpu_seconds_total{mode="idle"}
```
Вибирає лише метрики де mode дорівнює "idle".

### Не дорівнює
```promql
node_cpu_seconds_total{mode!="idle"}
```
Вибирає всі, крім mode="idle".

### Регулярні вирази
```promql
node_filesystem_avail_bytes{fstype=~"ext4|xfs"}
```
Вибирає файлові системи, що відповідають шаблону.

### Заперечення регулярного виразу
```promql
node_network_receive_bytes_total{device!~"lo"}
```
Вибирає пристрої, крім loopback.

## 📊 Функції агрегації

| Функція | Опис |
|---------|------|
| `sum()` | Сума значень |
| `min()` | Мінімальне значення |
| `max()` | Максимальне значення |
| `avg()` | Середнє значення |
| `count()` | Кількість елементів |
| `stddev()` | Стандартне відхилення |
| `stdvar()` | Дисперсія |
| `topk(k)` | K найбільших значень |
| `bottomk(k)` | K найменших значень |

### Приклади

```promql
# Максимальне використання CPU
max(rate(node_cpu_seconds_total[5m]))

# Середня пам'ять по всім системам
avg(node_memory_MemTotal_bytes)

# Топ 3 контейнери по CPU
topk(3, rate(container_cpu_usage_seconds_total[5m]))
```

## ⏱️ Операції з часом

### Час діапазону

| Значення | Опис |
|----------|------|
| `5s` | 5 секунд |
| `1m` | 1 хвилина |
| `1h` | 1 година |
| `1d` | 1 день |
| `1w` | 1 тиждень |
| `1y` | 1 рік |

### Приклади

```promql
# Середня за останні 5 хвилин
rate(node_cpu_seconds_total[5m])

# Максимум за останню годину
max_over_time(node_memory_MemAvailable_bytes[1h])

# Мінімум за останній день
min_over_time(node_filesystem_avail_bytes[1d])
```

## 🔢 Математичні операції

### Базові оператори

```promql
# Додавання
node_memory_MemTotal_bytes + 1000

# Віднімання
node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes

# Множення
node_memory_MemTotal_bytes * 2

# Ділення
node_network_receive_bytes_total / 1024

# Модуль (остача)
5 % 2
```

### Порівняння

```promql
# Більше
node_memory_MemAvailable_bytes > 1000000

# Менше
node_cpu_seconds_total < 100

# Дорівнює
up == 1

# Не дорівнює
up != 0
```

## 🔗 Функції трансформації

### rate() - Швидкість змін

```promql
rate(node_cpu_seconds_total[5m])
```
Обчислює середню швидкість змін за 5 хвилин. Використовується для лічильників.

### increase() - Зростання

```promql
increase(node_disk_reads_completed_total[1h])
```
Показує загальне зростання лічильника за період.

### delta() - Різниця

```promql
delta(node_memory_MemAvailable_bytes[5m])
```
Показує різницю між першим і останнім значенням за період.

### rate_over_time()

```promql
rate_over_time(node_cpu_seconds_total[5m:1m])
```
Обчислює rate для кожного часового вікна.

## 🎯 Вінтовані функції

### Групування (by)

```promql
sum by (instance) (node_memory_MemTotal_bytes)
```
Сумує пам'ять по кожній системі окремо.

```promql
avg by (device) (node_disk_io_time_seconds_total)
```
Середня I/O час по кожному пристрою.

### Без групування (without)

```promql
sum without (cpu) (rate(node_cpu_seconds_total[5m]))
```
Сумує, але не групує по cpu.

## 🔍 Приклади складних запитів

### Приклад 1: CPU на одну 100% випадків
```promql
(1 - avg(rate(node_cpu_seconds_total{mode="idle"}[5m]))) * 100
```

### Приклад 2: Пам'ять в гігабайтах
```promql
node_memory_MemTotal_bytes / 1024 / 1024 / 1024
```

### Приклад 3: Трафік в мегабітах/сек
```promql
rate(node_network_receive_bytes_total[5m]) * 8 / 1000 / 1000
```

### Приклад 4: Використовуюча пам'ять (%)
```promql
(1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)) * 100
```

### Приклад 5: Системи зі значним CPU використанням
```promql
(100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)) > 80
```

### Приклад 6: Контейнери з альних лімітів пам'яті
```promql
(container_memory_usage_bytes / container_memory_limit_bytes) > 0.8
```

## 🚨 Логічні операції

### and (та)

```promql
(node_memory_MemAvailable_bytes < 1000000000) and (up == 1)
```
Обидва умови повинні бути істинні.

### or (або)

```promql
(cpu > 80) or (memory > 90)
```
Щонайменше одна умова повинна бути істинна.

### unless (крім)

```promql
up unless on(instance) count by (instance) (node_cpu_seconds_total) < 8
```
Системи, у яких менше 8 ядер.

## 📈 Функції гладження

### predict_linear() - Лінійна екстраполяція

```promql
predict_linear(node_memory_MemAvailable_bytes[1h], 3600)
```
Передбачає значення на 1 годину вперед.

### avg_over_time() - Середня за час

```promql
avg_over_time(rate(node_cpu_seconds_total[5m])[1h:5m])
```
Обчислює середню за 1 годину з інтервалом 5 хвилин.

## 🎛️ Операції з мітками

### on() - Узгодження по мітках

```promql
rate(container_cpu_usage_seconds_total[5m]) on(name) group_left() container_memory_usage_bytes
```

### ignoring() - Ігнорування міток

```promql
node_cpu_seconds_total ignoring(cpu) > 100
```

## 📝 Поради та трюки

### Перетворення одиниць

```promql
# Байти в Гігабайти
value / 1024 / 1024 / 1024

# Мегабайти в Гігабайти
value / 1024

# Операції в одиниці часу
rate(counter[5m])

# Послідовність в секунди
duration_seconds
```

### Обробка відсутніх даних

```promql
# Заповнення нулями
rate(node_cpu_seconds_total[5m]) or on() vector(0)
```

### Порівняння з порогом

```promql
# Оповіщення якщо CPU > 80%
(100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)) > 80
```

## 🔗 Корисні посилання

- [Prometheus Documentation](https://prometheus.io/docs/)
- [PromQL Examples](https://prometheus.io/docs/prometheus/latest/querying/examples/)
- [Best Practices](https://prometheus.io/docs/practices/naming/)

---

**Версія**: 1.0  
**Посилення обновлено**: 2026
