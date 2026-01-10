# Minimal GitHub Blog

Минималистичный блог на Jekyll для GitHub Pages с поддержкой тёмной/светлой темы.

## 🚀 Быстрый старт

### Локальная разработка

1. **Установите Ruby и Bundler** (если ещё не установлены):
   ```bash
   # Windows (с RubyInstaller)
   # macOS (с Homebrew)
   brew install ruby
   
   # Linux
   sudo apt-get install ruby-full build-essential
   ```

2. **Установите зависимости**:
   ```bash
   bundle install
   ```

3. **Запустите локальный сервер**:
   ```bash
   bundle exec jekyll serve
   ```

4. **Откройте в браузере**: `http://localhost:4000`

### Использование Makefile

```bash
# Установка зависимостей
make install

# Запуск локального сервера
make serve

# Сборка сайта
make build

# Очистка временных файлов
make clean
```

## 📁 Структура проекта

```
.
├── _config.yml          # Конфигурация Jekyll
├── _layouts/            # Шаблоны страниц
│   ├── default.html     # Основной шаблон
│   ├── post.html        # Шаблон поста
│   └── page.html        # Шаблон страницы
├── _includes/           # Переиспользуемые компоненты
│   ├── header.html      # Шапка сайта
│   ├── footer.html      # Подвал
│   └── nav.html         # Навигация
├── _posts/              # Посты блога
│   └── YYYY-MM-DD-title.md
├── assets/              # Статические ресурсы
│   ├── css/
│   │   └── main.scss    # Основные стили
│   └── js/
│       └── theme-toggle.js  # Переключение темы
├── index.html           # Главная страница
├── about.md             # Страница "О блоге"
├── notes.md             # Страница заметок
├── archive.md           # Архив постов
├── tags.md              # Страница тегов
├── 404.html             # Страница 404
├── Gemfile              # Зависимости Ruby
├── Makefile             # Команды для удобства
└── README.md            # Этот файл
```

## ✍️ Создание поста

1. Создайте файл в папке `_posts/` с именем в формате:
   ```
   YYYY-MM-DD-название-поста.md
   ```

2. Добавьте front matter в начало файла:
   ```yaml
   ---
   layout: post
   title: "Название поста"
   date: 2025-01-15
   tags: [tag1, tag2]
   categories: [категория]
   description: "Краткое описание для SEO"
   draft: false
   ---
   ```

3. Напишите контент в Markdown ниже front matter.

4. Сохраните файл. Jekyll автоматически обработает его при следующей сборке.

### Пример поста

```markdown
---
layout: post
title: "Мой первый пост"
date: 2025-01-15
tags: [блог, первый-пост]
categories: [разное]
description: "Приветственный пост в блоге"
---

Привет! Это мой первый пост в блоге.

## Подзаголовок

Текст поста пишется здесь в формате Markdown.
```

## 🎨 Кастомизация

### Изменение цветов темы

Отредактируйте CSS-переменные в `assets/css/main.scss`:

```scss
:root[data-theme="light"] {
  --bg-color: #ffffff;
  --text-color: #333333;
  --link-color: #0066cc;
  // ...
}
```

### Изменение информации о сайте

Отредактируйте `_config.yml`:

```yaml
title: "Название блога"
author: "Ваше имя"
description: "Описание блога"
url: "https://yourusername.github.io"
baseurl: "/your-repo-name"
```

### Добавление страниц

Создайте файл `.md` в корне проекта с front matter:

```yaml
---
layout: page
title: "Название страницы"
permalink: /page-url/
---
```

## 📦 Деплой на GitHub Pages

### Способ 1: Автоматический (рекомендуется)

1. Создайте репозиторий на GitHub с именем `username.github.io` (для пользовательского сайта) или любым другим именем (для сайта проекта).

2. Загрузите код в репозиторий:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/username/repo-name.git
   git push -u origin main
   ```

3. В настройках репозитория (`Settings` → `Pages`):
   - Выберите источник: `Deploy from a branch`
   - Выберите ветку: `main`
   - Выберите папку: `/ (root)`
   - Нажмите `Save`

4. GitHub автоматически соберёт и задеплоит сайт. Обычно это занимает 1-2 минуты.

5. Сайт будет доступен по адресу:
   - `https://username.github.io` (если репозиторий называется `username.github.io`)
   - `https://username.github.io/repo-name` (для других репозиториев)

### Способ 2: GitHub Actions (для кастомных плагинов)

Если нужны плагины, не поддерживаемые GitHub Pages, используйте GitHub Actions:

1. Создайте файл `.github/workflows/jekyll.yml`:
   ```yaml
   name: Jekyll site CI
   
   on:
     push:
       branches: [ main ]
   
   jobs:
     build:
       runs-on: ubuntu-latest
       steps:
       - uses: actions/checkout@v3
       - uses: ruby/setup-ruby@v1
         with:
           ruby-version: '3.1'
           bundler-cache: true
       - name: Jekyll build
         run: bundle exec jekyll build
       - name: Deploy
         uses: peaceiris/actions-gh-pages@v3
         with:
           github_token: ${{ secrets.GITHUB_TOKEN }}
           publish_dir: ./_site
   ```

2. Загрузите изменения в репозиторий.

## 🔍 Функции

- ✅ Минималистичный дизайн
- ✅ Тёмная/светлая тема с переключателем
- ✅ RSS-лента (`/feed.xml`)
- ✅ Карта сайта (`/sitemap.xml`)
- ✅ SEO-оптимизация (через jekyll-seo-tag)
- ✅ Подсветка синтаксиса кода
- ✅ Адаптивный дизайн
- ✅ Навигация: Home, About, Notes, Archive, Tags
- ✅ Архив постов по годам
- ✅ Страница тегов

## 📝 Лицензия

MIT License. См. файл LICENSE (если создан).

## 🤝 Вклад

Если вы хотите улучшить этот блог, создайте issue или pull request.

## 📚 Полезные ссылки

- [Документация Jekyll](https://jekyllrb.com/docs/)
- [GitHub Pages](https://pages.github.com/)
- [Markdown Guide](https://www.markdownguide.org/)
- [Liquid Template Language](https://shopify.github.io/liquid/)

---

**Приятного блогинга!** 🎉
