# Посібник встановлення та налаштування Prometheus та Grafana

## 📋 Вимоги до системи

### Апаратне забезпечення
- **CPU**: Мінімум 2 ядра
- **RAM**: Мінімум 4 GB (рекомендовано 8 GB)
- **Диск**: Мінімум 10 GB вільного місця (для метрик)
- **ОС**: Linux, macOS або Windows з Docker

### Програмне забезпечення
- **Docker**: версія 20.10+
- **Docker Compose**: версія 1.29+
- **Git**: для клонування репозиторія (опціонально)

## 🔧 Установка Docker та Docker Compose

### Windows

#### 1. Встановлення Docker Desktop

```bash
# Завантажити та встановити Docker Desktop з:
# https://www.docker.com/products/docker-desktop

# Перевірити установку
docker --version
docker-compose --version
```

#### 2. Включення WSL 2 (рекомендовано)

```bash
# Відкрити PowerShell як администратор
wsl --install
wsl --update
```

### macOS

```bash
# Встановити через Homebrew
brew install docker docker-compose

# Або завантажити Docker Desktop з:
# https://www.docker.com/products/docker-desktop
```

### Linux (Ubuntu/Debian)

```bash
# Встановити Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Додати користувача до групи docker
sudo usermod -aG docker $USER
newgrp docker

# Встановити Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Перевірити
docker --version
docker-compose --version
```

## 📁 Структура проекту

Переконайтесь, що у вас є така структура:

```
monitoring/
├── docker-compose.yml              # Основна конфігурація контейнерів
├── prometheus.yml                  # Конфігурація Prometheus
├── alerts.yml                      # Правила оповіщень
├── grafana/
│   ├── provisioning/
│   │   ├── datasources/
│   │   │   └── prometheus.yml      # Datasource для Prometheus
│   │   └── dashboards/
│   │       └── dashboards.yml      # Конфігурація дашбордів
│   └── dashboards/
│       ├── system-monitoring.json  # Основний дашборд
│       └── prometheus-health.json  # Дашборд здоров'я
├── README.md                       # Посібник користувача
├── REPORT.md                       # Детальний звіт
└── PROMQL_REFERENCE.md            # Довідник PromQL
```

## 🚀 Запуск системи моніторингу

### Крок 1: Перейти до папки моніторингу

```bash
cd monitoring
```

### Крок 2: Запустити контейнери

```bash
# Запустити контейнери у фоновому режимі
docker-compose up -d

# Переглянути логи
docker-compose logs -f

# Перевірити статус контейнерів
docker-compose ps
```

### Крок 3: Очікування запуску

Системі потрібно близько 30 секунд для повного запуску:

```
Контейнер                 Статус
node-exporter            Up (healthy)
prometheus               Up (healthy)
cadvisor                 Up (healthy)
grafana                  Up (healthy)
```

## 🌐 Перевірка установки

### 1. Prometheus

```bash
# Відкрити у браузері:
# http://localhost:9090

# Перевірити статус цільових систем:
# http://localhost:9090/targets

# Виконати простий запит:
# http://localhost:9090/graph?expr=up
```

### 2. Node Exporter

```bash
# Переглянути метрики хосту:
# http://localhost:9100/metrics
```

### 3. cAdvisor

```bash
# Переглянути інформацію контейнерів:
# http://localhost:8080
```

### 4. Grafana

```bash
# Відкрити дашборд:
# http://localhost:3000

# Логін: admin
# Пароль: admin

# Першим кроком змініть пароль!
```

## ⚙️ Налаштування Prometheus

### Додавання нової цілі для моніторингу

Відредагуйте файл `prometheus.yml`:

```yaml
scrape_configs:
  - job_name: 'my-service'
    static_configs:
      - targets: ['192.168.1.100:9100']
        labels:
          instance: 'production-server'
          environment: 'prod'
```

### Перезавантажити Prometheus

```bash
# Після редагування prometheus.yml
docker-compose restart prometheus

# Або перезавантажити конфіг через HTTP API
curl -X POST http://localhost:9090/-/reload
```

### Перевірка синтаксису

```bash
# Перевірити файл конфігурації
docker exec prometheus promtool check config /etc/prometheus/prometheus.yml
```

## 📊 Налаштування Grafana

### Крок 1: Вхід у Grafana

```
URL: http://localhost:3000
User: admin
Password: admin
```

### Крок 2: Змінити пароль адміністратора

1. Клікнути на аватар (верхній правий кут)
2. Вибрати "Change Password"
3. Ввести новий пароль

### Крок 3: Перевірити Prometheus datasource

1. Перейти до Configuration → Data Sources
2. Перевірити, чи присутній "Prometheus"
3. Клікнути на ньому та натиснути "Save & Test"

### Крок 4: Імпорт дашбордів

Дашборди автоматично завантажуються з:
- `System and Container Monitoring Dashboard`
- `Prometheus Health Dashboard`

Для ручного імпорту:
1. Перейти до Dashboards → Import
2. Загрузити JSON файл з папки `grafana/dashboards/`

## 🚨 Налаштування оповіщень

### Крок 1: Переглянути правила оповіщень

```bash
# У Prometheus UI перейти на:
# http://localhost:9090/alerts
```

### Крок 2: Перевірити оповіщення

```bash
# Виконати запит для перевірки оповіщень
# http://localhost:9090/graph?expr=ALERTS
```

### Крок 3: Налаштування Alertmanager (опціонально)

Для відправки сповіщень електронною поштою:
1. Встановити Alertmanager
2. Налаштувати SMTP параметри
3. Налаштувати маршрутизацію оповіщень

## 🔍 Тестування оповіщень

### Генерування високого CPU

```bash
# Створити нове перевантаження CPU
# На Linux:
stress --cpu 2 --timeout 300s

# На macOS:
yes > /dev/null &

# На Windows:
# Запустити CPU intensive програму
```

### Спостереження за дашбордом

1. Перейти на "System and Container Monitoring Dashboard"
2. Спостерігати за зростанням CPU
3. Коли перевищить 80%, повинна спрацювати HighCPUUsage alert
4. Коли перевищить 95%, спрацює CriticalCPUUsage alert

## 📈 Створення кастомного дашборду

### Крок 1: Створити новий дашборд

1. Перейти до Dashboards → New Dashboard
2. Додати нову панель (Add Panel)

### Крок 2: Налаштування панелі

1. Виконати PromQL запит
2. Вибрати тип візуалізації
3. Налаштувати дизайн
4. Зберегти

### Крок 3: Приклади панелей

**Панель 1: CPU Gauge**
```
Query: (100 - (avg(rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)))
Type: Gauge
Thresholds: Green: 0-50, Yellow: 50-80, Red: 80-100
```

**Панель 2: Memory Line Graph**
```
Query: (node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes) / 1024 / 1024 / 1024
Type: Time Series
Unit: GB
```

## 🛠️ Управління контейнерами

### Вилучення логів

```bash
# Логи всіх контейнерів
docker-compose logs

# Логи специфічного контейнера
docker-compose logs prometheus
docker-compose logs grafana

# Слідкування в реальному часі
docker-compose logs -f
```

### Перезавантаження контейнерів

```bash
# Перезавантажити всі контейнери
docker-compose restart

# Перезавантажити специфічний контейнер
docker-compose restart prometheus

# Перезавантажити з пересбіркою
docker-compose up -d --build
```

### Зупинка контейнерів

```bash
# Зупинити контейнери (збережете дані)
docker-compose stop

# Видалити контейнери (видалите дані томів)
docker-compose down

# Видалити все включно з томами
docker-compose down -v
```

## 🔒 Безпека

### Змінити пароль Grafana

```bash
# Встановити новий пароль для admin користувача
docker exec grafana grafana-cli admin reset-admin-password newpassword
```

### Увімкнути HTTPS (опціонально)

Для виробництва налаштуйте Nginx або Traefik зворотної передачі.

## 📊 Резервне копіювання даних

### Резервне копіювання томів

```bash
# Перевірити томи
docker volume ls

# Резервне копіювання prometheus_data
docker run --rm -v prometheus_data:/data -v $(pwd):/backup alpine tar czf /backup/prometheus_backup.tar.gz -C /data .

# Резервне копіювання grafana_data
docker run --rm -v grafana_data:/data -v $(pwd):/backup alpine tar czf /backup/grafana_backup.tar.gz -C /data .
```

### Відновлення з резервної копії

```bash
# Видалити томи
docker volume rm prometheus_data grafana_data

# Criar volume заново
docker volume create prometheus_data
docker volume create grafana_data

# Відновити дані
docker run --rm -v prometheus_data:/data -v $(pwd):/backup alpine tar xzf /backup/prometheus_backup.tar.gz -C /data
docker run --rm -v grafana_data:/data -v $(pwd):/backup alpine tar xzf /backup/grafana_backup.tar.gz -C /data
```

## 🐛 Усунення неполадок

### Контейнер Prometheus не запускається

```bash
# Перевірити логи
docker-compose logs prometheus

# Перевірити синтаксис конфігурації
docker exec prometheus promtool check config /etc/prometheus/prometheus.yml
```

### Grafana не показує дані

1. Перейти до Data Sources
2. Тестувати Prometheus connection
3. Виконати простий запит в Explore

### Цілі недоступні

```bash
# Перевірити цілі
curl http://localhost:9090/api/v1/targets

# Перевірити логи цільового контейнера
docker-compose logs node-exporter
docker-compose logs cadvisor
```

## 📚 Додаткові ресурси

- [Docker Documentation](https://docs.docker.com/)
- [Prometheus Installation](https://prometheus.io/docs/prometheus/latest/installation/)
- [Grafana Installation](https://grafana.com/grafana/download)
- [Node Exporter Documentation](https://github.com/prometheus/node_exporter)

---

**Версія посібника**: 1.0  
**Дата**: 2026  
**Статус**: Готово до використання
