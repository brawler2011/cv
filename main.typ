#set page(
  paper: "a4",
  margin: (x: 1.3cm, top: 0.9cm, bottom: 0.9cm),
)

#set text(
  font: ("Liberation Sans", "Noto Sans"),
  size: 9pt,
  fill: rgb("#1f2937"),
  lang: "ru",
)

#set par(justify: false, leading: 0.5em)
#show link: set text(fill: rgb("#1d4ed8"))
#set list(marker: text(fill: rgb("#4b5563"), [•]), spacing: 3.5pt, body-indent: 5pt)

#let icon(path) = box(baseline: 15%, height: 0.82em, image(path))
#let contact(ic, body, url: none) = {
  box[
    #icon(ic)
    #h(2pt)
    #if url != none {
      link(url, body)
    } else {
      body
    }
  ]
}

#let dot = h(4pt) + text(fill: rgb("#9ca3af"), [|]) + h(4pt)

#let section(title) = {
  v(7pt)
  text(10.2pt, weight: "bold", fill: rgb("#111827"), upper(title))
  v(-4.5pt)
  line(length: 100%, stroke: 0.65pt + rgb("#cbd5e1"))
  v(2.5pt)
}

#let exp-header(company, location, role, date) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    [ *#company* #if location != "" [ — #text(fill: rgb("#4b5563"), location)] ],
    text(fill: rgb("#4b5563"), weight: "medium", date),
  )
  if role != "" {
    v(-2.5pt)
    text(style: "italic", fill: rgb("#374151"), role)
    v(1.5pt)
  }
}

// ---------- HEADER ----------
#align(center)[
  #text(20pt, weight: "bold", fill: rgb("#111827"))[Вячеслав Бирин] \
  #v(1.5pt)
  #text(11.5pt, weight: "bold", fill: rgb("#2563eb"))[Backend-разработчик (Golang)] \
  #v(3pt)
  #text(8.3pt, fill: rgb("#374151"))[
    #contact("icons/phone.svg", "+7 950 445 84 90", url: "tel:+79504458490")
    #dot
    #contact("icons/mail.svg", "slavabirin1@yandex.ru", url: "mailto:slavabirin1@yandex.ru")
    #dot
    #contact("icons/telegram.svg", "@brawler2011", url: "https://t.me/brawler2011")
    #dot
    #contact("icons/github.svg", "github.com/brawler2011", url: "https://github.com/brawler2011")
  ] \
  #v(2.5pt)
  #text(8.3pt, fill: rgb("#4b5563"))[
    #contact("icons/map-pin.svg", "Санкт-Петербург") (удалённо / гибрид)
    #dot
    *Занятость:* Full-time (40 ч/нед)
    #dot
    *Английский:* C1 (Advanced)
  ]
  #v(3.5pt)
  #block(width: 98%)[
    #text(8.6pt, fill: rgb("#374151"))[
      Студент 2 курса ИТМО («Компьютерные технологии»), специализируюсь на бэкенд-разработке на Go. Проектирую веб-сервисы и REST/gRPC API, работаю с PostgreSQL, Redis, брокерами сообщений и Docker. Контрибьютор ядра Linux (mainline), финалист ВКОШП, призёр хакатонов Авито и Нонтон/SberTech.
    ]
  ]
]

// ---------- ОБРАЗОВАНИЕ ----------
#section("Образование")

#exp-header("Университет ИТМО", "Санкт-Петербург", "Бакалавриат, «Компьютерные технологии»", "Сен 2025 — 2029")
- Профильная подготовка: алгоритмы и структуры данных, C/C++, архитектура ЭВМ, базы данных, дискретная математика.

// ---------- ТЕХНИЧЕСКИЕ НАВЫКИ ----------
#section("Технические навыки")

#grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  row-gutter: 3.5pt,
  [*Go & Backend:*], [Go (concurrency, goroutines, channels, context), REST API, OpenAPI (ogen), gRPC, WebSockets, Fiber, pgx, sqlc, goose],
  [*БД & Брокеры:*], [PostgreSQL (SQL, миграции, индексы, транзакции), Redis / Valkey, S3 (SeaweedFS), RabbitMQ, NATS],
  [*Инфраструктура & Тесты:*], [Docker, Testcontainers, testify, golangci-lint, GoReleaser, Linux, Git, CI/CD (GitHub Actions), Taskfile],
  [*Другие языки:*], [Python (FastAPI, AsyncIO), C/C++ (Linux kernel, олимпиадное программирование), базовый TypeScript],
)

// ---------- ПРОЕКТЫ И ПРАКТИЧЕСКИЙ ОПЫТ ----------
#section("Проекты и практический опыт")

#grid(
  columns: (1fr, auto),
  align: (left, right),
  [
    *Gate* — тестирующая образовательная платформа |
    #link("https://steins.ru")[steins.ru] |
    #link("https://github.com/brawler2011/gate")[github.com/brawler2011/gate] \
    #text(style: "italic", fill: rgb("#374151"))[Backend-разработчик (Go)]
  ],
  text(fill: rgb("#4b5563"), weight: "medium", "2024 — н. в."),
)
#v(1.5pt)
- Разрабатываю платформу для проведения контестов и автопроверки решений (замена легаси-системы в вузе) с изолированным запуском кода через go-judge и реалтайм-обновлениями по WebSockets.
- Спроектировал бэкенд на Go по подходу Schema-First (OpenAPI + кодогенерация ogen), со слоистой архитектурой и многоуровневой ролевой моделью доступа (RBAC для организаций, команд и контестов).
- Реализовал слой данных на PostgreSQL (pgx, sqlc, миграции goose), кэширование в Valkey/Redis, хранение тестов и артефактов в S3 (SeaweedFS) и интеграционные тесты на Testcontainers.
- Настроил командную разработку (4 человека): golangci-lint, код-ревью, CI/CD; реализовал API-ключи, MCP-сервер и кроссплатформенный CLI (Cobra, GoReleaser).
- *Стек:* Go, OpenAPI (ogen), MCP, WebSockets, PostgreSQL, pgx, sqlc, goose, Valkey/Redis, S3 (SeaweedFS), Testcontainers, Docker.

#v(4pt)
#grid(
  columns: (1fr, auto),
  align: (left, right),
  [
    *Linux Kernel* — Open Source (mainline) |
    #link("https://github.com/torvalds/linux/commits?author=brawler2011")[github.com/torvalds/linux] \
    #text(style: "italic", fill: rgb("#374151"))[Контрибьютор (C, netdev, platform/x86)]
  ],
  text(fill: rgb("#4b5563"), weight: "medium", "Дек 2026 — н. в."),
)
#v(1.5pt)
- Исправил race condition (NULL pointer dereference, репорт syzbot) в сетевой подсистеме PPP при конкурентном отключении и переподключении канала (локи, RCU, `synchronize_net()` — принято в `netdev`).
- Внёс 5 патчей в драйвер `asus-wmi` (`platform/x86`): восстановление лимита заряда батареи и LED микрофона после гибернации S4, переключение профилей питания и рефакторинг PM-коллбэков.

#v(4pt)
#exp-header("RDTI", "Пермь", "Разработчик (Go)", "2023")
- Реализовал бэкенд Telegram-бота на Go для удалённого управления шлагбаумом: написал TCP-клиент для работы с микроконтроллером, очередь обработки команд и базовый мониторинг доступности.
- *Стек:* Go, TCP, Telegram Bot API, Docker.

// ---------- ДОСТИЖЕНИЯ И ОЛИМПИАДЫ ----------
#section("Достижения и олимпиады")
#list(
  [ *1 место* на хакатоне по ML от Нонтон / SberTech (2026) — командный зачёт ],
  [ *15 место из 500+* в индивидуальном зачёте на всероссийском хакатоне Авито (2026) — Go / Python ],
  [ *Победитель проектных конкурсов* ИТМО и Центрального Университета (2025) — проект Gate ],
  [ *Участник заключительного этапа* ВКОШП (2024) — C++ ],
  [ *Призёр регионального этапа* ВсОШ по информатике (2023) — C++, Python ],
)
