# Prometheus і Grafana Monitoring Setup

## 📋 Огляд проекту

Цей проект пропонує повне рішення для моніторингу систем та контейнерів з використанням:
- **Prometheus** - для збору та зберігання часових рядів метрик
- **Grafana** - для візуалізації даних та створення дашбордів
- **Node Exporter** - для збору метрик з хосту (VM)
- **cAdvisor** - для збору метрик контейнерів Docker

## 🚀 Швидкий старт

### Вимоги

- **Docker** та **Docker Compose**
- 4GB оперативної пам'яті
- Близько 1GB вільного місця на диску

### Встановлення та запуск

```bash
# Перейти до папки моніторингу
cd monitoring

# Запустити всі контейнери
docker-compose up -d

# Перевірити статус контейнерів
docker-compose ps

# Переглянути логи
docker-compose logs -f
```

## 🌐 Доступ до сервісів

| Сервіс | URL | Логін/Пароль |
|--------|-----|--------------|
| Prometheus | http://localhost:9090 | - |
| Grafana | http://localhost:3000 | admin/admin |
| Node Exporter | http://localhost:9100/metrics | - |
| cAdvisor | http://localhost:8080 | - |

## 📊 Дашборди

### 1. System and Container Monitoring Dashboard
- **CPU Завантаженість (%)** - середній відсоток використання CPU
- **Пам'ять Завантаженість (%)** - відсоток використання пам'яті
- **Диск Завантаженість (%)** - використання дискового простору
- **Контейнер CPU Використання (%)** - CPU кожного контейнера
- **Контейнер Пам'ять Використання** - оперативна пам'ять контейнерів
- **System Load Average** - завантаженість системи (1, 5, 15 хвилин)

### 2. Prometheus Health Dashboard
- **Prometheus Статус** - чи працює Prometheus
- **Кількість цільових систем** - скільки систем моніторяться
- **Активні контейнери** - кількість контейнерів
- **Критичні оповіщення** - поточні критичні оповіщення
- **Prometheus HTTP Запити** - навантаження на Prometheus
- **Prometheus Database Size** - розмір бази даних

## 🚨 Налаштовані оповіщення

### High CPU Usage (HighCPUUsage)
- **Поріг**: > 80% на 5 хвилин
- **Severity**: warning

### Critical CPU Usage (CriticalCPUUsage)
- **Поріг**: > 95% на 2 хвилини
- **Severity**: critical

### High Memory Usage (HighMemoryUsage)
- **Поріг**: > 85% на 5 хвилин
- **Severity**: warning

### Disk Space Low (DiskSpaceLow)
- **Поріг**: < 10% вільного місця на 5 хвилин
- **Severity**: critical

### High Load Average (HighLoadAverage)
- **Поріг**: > 4 на 5 хвилин
- **Severity**: warning

### Container High CPU (ContainerHighCPU)
- **Поріг**: > 80% на 5 хвилин
- **Severity**: warning

### Container Down (ContainerDown)
- **Поріг**: 5+ хвилин без активності
- **Severity**: critical

## 📝 Приклади PromQL запитів

### CPU Метрики

**1. Поточне завантаження CPU (%)**
```promql
100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)
```
Показує середній відсоток використання CPU за останні 5 хвилин.

**2. CPU для кожного ядра**
```promql
rate(node_cpu_seconds_total{mode!="idle"}[5m]) * 100
```
Показує використання CPU для кожного окремого ядра.

**3. Користувацький час CPU**
```promql
rate(node_cpu_seconds_total{mode="user"}[5m]) * 100
```
Час, проведений на виконання користувацьких програм.

### Memory Метрики

**4. Поточне використання пам'яті (%)**
```promql
(1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)) * 100
```
Показує відсоток використаної пам'яті.

**5. Вільна пам'ять (байти)**
```promql
node_memory_MemAvailable_bytes
```
Показує кількість доступної пам'яті в байтах.

**6. Используемая пам'ять (байти)**
```promql
node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes
```
Показує кількість використаної пам'яті.

### Disk Метрики

**7. Використання диска (%)**
```promql
(1 - (node_filesystem_avail_bytes{fstype=~"ext4|xfs"} / node_filesystem_size_bytes)) * 100
```
Показує відсоток використаного дискового простору.

**8. Вільний простір на диску (GB)**
```promql
node_filesystem_avail_bytes{fstype=~"ext4|xfs"} / 1024 / 1024 / 1024
```
Показує вільний простір в гігабайтах.

**9. Читання з диска (операцій/сек)**
```promql
rate(node_disk_reads_completed_total[5m])
```
Показує кількість операцій читання з диска.

### Мережа Метрики

**10. Вхідний трафік (байти/сек)**
```promql
rate(node_network_receive_bytes_total[5m])
```
Показує швидкість вхідного трафіку.

**11. Вихідний трафік (байти/сек)**
```promql
rate(node_network_transmit_bytes_total[5m])
```
Показує швидкість вихідного трафіку.

### Container Метрики

**12. CPU контейнера (%)**
```promql
rate(container_cpu_usage_seconds_total{name!=""}[5m]) * 100
```
Показує використання CPU кожним контейнером.

**13. Пам'ять контейнера (MB)**
```promql
container_memory_usage_bytes{name!=""} / 1024 / 1024
```
Показує використання пам'яті контейнерами в мегабайтах.

**14. Процент пам'яті від ліміту**
```promql
(container_memory_usage_bytes{name!=""} / container_memory_limit_bytes{name!=""}) * 100
```
Показує відсоток пам'яті від встановленого лімітацію.

### System Метрики

**15. System Load Average (1 хвилина)**
```promql
node_load1
```
Показує середню завантаженість системи за останню хвилину.

**16. System Load Average (15 хвилин)**
```promql
node_load15
```
Показує середню завантаженість системи за останні 15 хвилин.

**17. Активні процеси**
```promql
node_procs_running
```
Показує кількість активних процесів.

**18. Кількість потоків**
```promql
node_procs_threads
```
Показує загальну кількість потоків у системі.

### Prometheus Системні Метрики

**19. Кількість монітованих цілей**
```promql
count(up)
```
Показує скільки систем активно моніторяться.

**20. Цілі, що недоступні**
```promql
count(up == 0)
```
Показує скільки систем у даний момент недоступні.

## 📂 Структура файлів

```
monitoring/
├── docker-compose.yml              # Основний файл Docker Compose
├── prometheus.yml                   # Конфігурація Prometheus
├── alerts.yml                       # Правила оповіщень
└── grafana/
    ├── provisioning/
    │   ├── datasources/
    │   │   └── prometheus.yml       # Datasource Prometheus
    │   └── dashboards/
    │       └── dashboards.yml       # Провайдер дашбордів
    └── dashboards/
        ├── system-monitoring.json   # Основний дашборд
        └── prometheus-health.json   # Дашборд здоров'я Prometheus
```

## 🔧 Конфігурація

### Додавання нової цілі для моніторингу

Відредагуйте `prometheus.yml` і додайте новий `scrape_config`:

```yaml
- job_name: 'my-service'
  static_configs:
    - targets: ['192.168.1.100:9100']
      labels:
        instance: 'service-name'
```

### Зміна інтервалу скрейпінгу

Для всього Prometheus (глобальне налаштування):
```yaml
global:
  scrape_interval: 10s  # Змініти з 15s на 10s
```

Для конкретної роботи:
```yaml
- job_name: 'my-job'
  scrape_interval: 5s
```

### Додавання нового оповіщення

Відредагуйте `alerts.yml` в групі оповіщень:

```yaml
- alert: MyAlert
  expr: your_metric > 100
  for: 5m
  labels:
    severity: warning
  annotations:
    summary: "Description"
```

## 📊 Об'єднання вимірів

### Вимірювання метрик від декількох цілей

```promql
# Максимальне використання CPU серед всіх систем
max(100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100))

# Сумарна пам'ять усіх систем
sum(node_memory_MemTotal_bytes)

# Середнє використання CPU
avg(100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100))
```

## 🛑 Зупинка та видалення

```bash
# Зупинити всі контейнери
docker-compose down

# Видалити все включно з томами
docker-compose down -v
```

## 📈 Моніторинг моніторингу

### Перевірка здоров'я Prometheus

Відвідайте http://localhost:9090/graph і виконайте:
```promql
up{job="prometheus"}
```
Повинна повертати `1` (означає, що Prometheus активний).

### Перевірка активних цілей

http://localhost:9090/targets

Тут ви можете бачити:
- Усі конфіговані цілі
- Їх статус (UP/DOWN)
- Останній час скрейпінгу
- Тривалість скрейпінгу

## 🐛 Усунення неполадок

### Контейнер не стартує

```bash
# Переглянути помилки
docker-compose logs prometheus

# Перевірити конфігурацію
docker exec prometheus promtool check config /etc/prometheus/prometheus.yml
```

### Prometheus не збирає метрики

1. Перевірьте налаштування `prometheus.yml`
2. Переходьте на http://localhost:9090/targets
3. Переконайтесь, що всі цілі показують UP
4. Перевірте, чи доступні порти на мережі

### Grafana не показує дані

1. Перевірьте, чи правильно налаштований Prometheus datasource
2. Перейдіть до http://localhost:3000/explore
3. Спробуйте виконати простий запит (наприклад, `up`)

## 📚 Додаткові ресурси

- [Prometheus Documentation](https://prometheus.io/docs/)
- [Grafana Documentation](https://grafana.com/docs/)
- [PromQL Reference](https://prometheus.io/docs/prometheus/latest/querying/basics/)
- [Node Exporter Metrics](https://github.com/prometheus/node_exporter)

## 📞 Підтримка

Якщо виникнуть проблеми:
1. Перевірьте логи: `docker-compose logs`
2. Перевірьте конфігурацію
3. Переконайтесь, що всі сервіси запущені: `docker-compose ps`

---

**Версія:** 1.0  
**Дата:** 2026  
**Статус:** Production Ready
