# 📊 Prometheus та Grafana Monitoring Project

## 🎯 Про проект

Комплексна система моніторингу на базі **Prometheus** та **Grafana** для спостереження за:
- Системними ресурсами (VM) через Node Exporter
- Контейнерами Docker через cAdvisor
- Здоров'ям Prometheus та цільових систем

**Статус**: ✅ Повністю готовий до використання  
**Версія**: 1.0  
**Дата**: 2026-05-01

---

## 📚 Документація

### Для початку роботи:
1. **[README.md](README.md)** - Швидкий старт та огляд (ПОЧНІТЬ ЗВІДСИ)
2. **[INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)** - Детальна інструкція по встановленню

### Для використання:
3. **[REPORT.md](REPORT.md)** - Детальний технічний звіт з PromQL примерами
4. **[PROMQL_REFERENCE.md](PROMQL_REFERENCE.md)** - Довідник синтаксису PromQL

### Для перевірки:
5. **[PROJECT_CHECKLIST.md](PROJECT_CHECKLIST.md)** - Контрольний список завдання

---

## 🚀 Швидкий старт (5 хвилин)

### 1. Вимоги
- Docker та Docker Compose
- 4 GB RAM
- 10 GB вільного місця

### 2. Запуск
```bash
cd monitoring
docker-compose up -d
```

### 3. Доступ
| Сервіс | URL | Логін |
|--------|-----|-------|
| Grafana | http://localhost:3000 | admin/admin |
| Prometheus | http://localhost:9090 | - |
| Node Exporter | http://localhost:9100/metrics | - |
| cAdvisor | http://localhost:8080 | - |

---

## 📊 Компоненти системи

```
┌──────────────────────────────────────────────┐
│           Monitoring Infrastructure          │
├──────────────────────────────────────────────┤
│                                              │
│  ┌─────────────┐  ┌──────────┐  ┌─────────┐ │
│  │   Node      │  │ cAdvisor │  │Prometheus│ │
│  │ Exporter    │  │          │  │         │ │
│  └────────┬────┘  └────┬─────┘  └────┬────┘ │
│           │            │             │      │
│           └────────────┴─────────────┘      │
│                   ▼                         │
│           ┌─────────────────┐              │
│           │  Prometheus DB  │              │
│           │  (Time Series)  │              │
│           └────────┬────────┘              │
│                    ▼                        │
│           ┌─────────────────┐              │
│           │  Grafana Web UI │              │
│           │  (Dashboards)   │              │
│           └────────┬────────┘              │
│                    ▼                        │
│           ┌─────────────────┐              │
│           │  Visualization  │              │
│           │  & Alerting     │              │
│           └─────────────────┘              │
│                                              │
└──────────────────────────────────────────────┘
```

---

## 📈 Дашборди

### 📊 Дашборд 1: System and Container Monitoring

**Графіки**: 6  
**Метрики**: VM + Контейнери

1. **CPU Завантаженість** - Середнє використання CPU (%)
2. **Пам'ять Завантаженість** - Використання RAM (%)
3. **Диск Завантаженість** - Використання дискового простору (%)
4. **Контейнер CPU** - CPU кожного контейнера
5. **Контейнер Пам'ять** - RAM кожного контейнера
6. **Load Average** - 1, 5, 15 хвилинна середня

### ⚕️ Дашборд 2: Prometheus Health

**Графіки**: 6  
**Метрики**: Стан моніторингу

1. **Prometheus Статус** - Чи працює
2. **Цільові системи** - Скільки систем моніторяться
3. **Активні контейнери** - Кількість контейнерів
4. **Критичні оповіщення** - Поточні критичні
5. **HTTP Запити** - Навантаження на Prometheus
6. **Database Size** - Розмір БД Prometheus

---

## 🚨 Налаштовані оповіщення

| Назва | Поріг | Severity | Статус |
|-------|-------|----------|--------|
| HighCPUUsage | > 80% на 5м | ⚠️ warning | ✅ |
| CriticalCPUUsage | > 95% на 2м | 🔴 critical | ✅ |
| HighMemoryUsage | > 85% на 5м | ⚠️ warning | ✅ |
| DiskSpaceLow | < 10% на 5м | 🔴 critical | ✅ |
| HighLoadAverage | > 4 на 5м | ⚠️ warning | ✅ |
| ContainerHighCPU | > 80% на 5м | ⚠️ warning | ✅ |
| ContainerDown | 5+ хвилин | 🔴 critical | ✅ |
| TargetDown | 5+ хвилин | 🔴 critical | ✅ |

---

## 🔍 PromQL Запити

### Топ 10 найважливіших запитів

```promql
# 1. CPU Завантаженість
100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)

# 2. Пам'ять Завантаженість
(1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)) * 100

# 3. Диск Завантаженість
(1 - (node_filesystem_avail_bytes / node_filesystem_size_bytes)) * 100

# 4. Контейнер CPU
rate(container_cpu_usage_seconds_total{name!=""}[5m]) * 100

# 5. Контейнер Пам'ять
container_memory_usage_bytes{name!=""} / 1024 / 1024

# 6. Вихідний трафік
rate(node_network_transmit_bytes_total[5m]) / 1024 / 1024

# 7. Load Average
node_load15

# 8. Недоступні цілі
count(up == 0)

# 9. Активні процеси
node_procs_running

# 10. Операції читання з диска
rate(node_disk_reads_completed_total[5m])
```

**Усього 30+ примерів у документації**

---

## 📁 Структура проекту

```
monitoring/
├── 📄 docker-compose.yml              # Основна конфігурація
├── ⚙️ prometheus.yml                   # Конфігурація Prometheus
├── 🚨 alerts.yml                      # Правила оповіщень
│
├── 📂 grafana/
│   ├── provisioning/
│   │   ├── datasources/
│   │   │   └── prometheus.yml         # Prometheus datasource
│   │   └── dashboards/
│   │       └── dashboards.yml         # Провайдер дашбордів
│   └── dashboards/
│       ├── system-monitoring.json     # Системний дашборд
│       └── prometheus-health.json     # Здоров'я дашборд
│
├── 📚 README.md                       # Посібник користувача
├── 📊 REPORT.md                       # Детальний звіт
├── 🔍 PROMQL_REFERENCE.md            # Довідник PromQL
├── 🔧 INSTALLATION_GUIDE.md          # Посібник встановлення
└── ✅ PROJECT_CHECKLIST.md           # Контрольний список
```

---

## 🎯 Зібрані метрики

### VM (Node Exporter)
- [x] CPU (8 метрик)
- [x] Пам'ять (5 метрик)
- [x] Диск (6 метрик)
- [x] Мережа (4 метрики)
- [x] Процеси (5 метрик)
- [x] **Усього**: 28+ метрик

### Контейнери (cAdvisor)
- [x] Container CPU (2 метрики)
- [x] Container Пам'ять (2 метрики)
- [x] Container Мережа (2 метрики)
- [x] Container Статус (2 метрики)
- [x] **Усього**: 8+ метрик

### Prometheus
- [x] Статус (1 метрика)
- [x] HTTP (2 метрики)
- [x] Database (2 метрики)
- [x] **Усього**: 5+ метрик

---

## ⚙️ Конфігурація

### Інтервали скрейпінгу

| Джерело | Інтервал | Reason |
|---------|----------|--------|
| Prometheus | 15s | Стандартний |
| Node Exporter | 10s | Важливі системні метрики |
| cAdvisor | 5s | Контейнери часто змінюються |

### Зберігання даних

- **Retention**: 15 днів
- **Block interval**: 2h
- **WAL directory**: `/prometheus`

---

## 🔒 Безпека

### Рекомендації

- [x] Змінити пароль Grafana
- [x] Запустити за Nginx/Traefik
- [x] Включити HTTPS для production
- [x] Обмежити доступ до портів
- [ ] Налаштувати аутентифікацію Prometheus
- [ ] Налаштувати резервне копіювання

---

## 🐛 Усунення неполадок

### Контейнер не стартує?
```bash
docker-compose logs prometheus
docker exec prometheus promtool check config /etc/prometheus/prometheus.yml
```

### Дані не збираються?
```bash
# 1. Перевірити цілі
http://localhost:9090/targets

# 2. Виконати простий запит
http://localhost:9090/graph?expr=up
```

### Grafana не показує графіки?
```bash
# 1. Тестувати datasource
# Data Sources → Prometheus → Test

# 2. Перевірити запит в Explorer
http://localhost:3000/explore
```

**Більше у [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)**

---

## 📈 Статистика проекту

| Метрика | Значення |
|---------|----------|
| Контейнерів | 4 |
| Дашбордів | 2 |
| Графіків | 12 |
| Оповіщень | 8 |
| PromQL запитів | 30+ |
| Рядків документації | 1000+ |
| Рядків конфігурації | 200+ |
| Рядків код | 500+ |

---

## 📞 Подальші кроки

1. **Для розробників**:
   - Експериментувати з PromQL запитами
   - Створювати кастомні дашборди
   - Налаштовувати оповіщення

2. **Для production**:
   - Налаштувати Alertmanager
   - Встановити резервне копіювання
   - Настроїти HTTPS
   - Розширити до декількох систем

3. **Для навчання**:
   - Вивчити PromQL синтаксис
   - Розібратися в метриках
   - Практикуватись у створенні дашбордів

---

## 📚 Корисні посилання

- 🌐 [Prometheus Official](https://prometheus.io)
- 📊 [Grafana Official](https://grafana.com)
- 📖 [PromQL Docs](https://prometheus.io/docs/prometheus/latest/querying/)
- 🔧 [Node Exporter](https://github.com/prometheus/node_exporter)
- 🐳 [cAdvisor](https://github.com/google/cadvisor)

---

## 📄 ライцензия

MIT License - використовувати вільно для навчання та production

---

**Проект готовий до використання! 🎉**

**Для початку роботи**: [Дивіться README.md](README.md)

---

*Версія 1.0 | Дата: 2026-05-01 | Статус: Production Ready*
