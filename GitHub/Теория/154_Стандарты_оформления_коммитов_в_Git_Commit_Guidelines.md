---
tags: Git
---

# Стандарты оформления коммитов в Git (Commit Guidelines)

Качество создаваемых коммитов напрямую влияет на то, насколько легко вашей команде будет сотрудничать, проводить код-ревью и поддерживать историю проекта. Разработчики ядра Git предоставляют руководство (находящееся в файле `Documentation/SubmittingPatches`), которое содержит лучшие практики оформления коммитов.

## 1. Отсутствие ошибок с пробелами (Whitespace errors)
Перед фиксацией изменений проект не должен содержать некорректных пробелов (например, пробелов в конце строки). 
Чтобы проверить индексированные изменения на наличие таких ошибок перед коммитом, используйте:
```bash
git diff --check
```
Эта команда выведет список возможных ошибок с пробелами, помогая избежать недовольства коллег, когда они увидят лишние красные маркеры в `diff`.

## 2. Логически изолированные изменения (Logical Changesets)
Каждый коммит должен решать **одну конкретную задачу**. 
Не стоит писать код целые выходные, решая 5 разных проблем, а в понедельник делать один гигантский коммит.
Используйте зону подготовки (Staging Area) и такие инструменты, как `git add --patch` (или `git add -p`), чтобы разделить изменения в файлах на несколько логических коммитов, каждый с понятным описанием.

## 3. Форматирование сообщения коммита
Качественное сообщение коммита упрощает жизнь всем участникам проекта. Базовые правила (часто называемые стилем Тима Поупа / Tim Pope):

1. **Заголовок:** Краткое описание (не более 50 символов).
2. **Пустая строка:** Обязательная пустая строка, отделяющая заголовок от тела. Инструменты вроде `git rebase` или `format-patch` могут сломаться, если пустой строки не будет.
3. **Описание (Body):** Более детальное обоснование изменений, если требуется. Текст должен быть отформатирован с переносом строк (около 72 символов в ширину).
4. **Повелительное наклонение:** Пишите команды: «Add feature», а не «Added feature» или «Adding feature». Это совпадает с тем, как Git автоматически генерирует сообщения для `git merge` или `git revert`.

### Пример идеального сообщения коммита:

```text
Capitalized, short (50 chars or less) summary

More detailed explanatory text, if necessary. Wrap it to about 72
characters or so. In some contexts, the first line is treated as the
subject of an email and the rest of the text as the body. The blank
line separating the summary from the body is critical (unless you omit
the body entirely); tools like rebase will confuse you if you run the
two together.

Write your commit message in the imperative: "Fix bug" and not "Fixed bug"
or "Fixes bug." This convention matches up with commit messages generated
by commands like git merge and git revert.

Further paragraphs come after blank lines.

- Bullet points are okay, too
- Typically a hyphen or asterisk is used for the bullet, followed by a
  single space, with blank lines in between, but conventions vary here
```

> **Совет:** Вы можете изучить красиво оформленную историю проекта, посмотрев журнал в репозитории самого Git командой `git log --no-merges`.

---

## 4. Развитие стандартов: Conventional Commits

В современной командной разработке (особенно в Agile и DevOps) часто используют расширенный стандарт под названием **Conventional Commits** (соглашения о коммитах). К заголовку добавляется **префикс**, определяющий тип изменений.

**Шаблон**: `<тип>(<область>): <краткое описание>`

| Тип | Что означает? | Пример сообщения |
| :--- | :--- | :--- |
| **`feat:`** | **Feature** (Новый функционал для пользователя). | `feat(auth): add login button` |
| **`fix:`** | **Fix** (Исправление багов/ошибок). | `fix(db): resolve memory leak` |
| **`docs:`** | **Documentation** (Только правки текста, README). | `docs: fix typo in install guide` |
| **`style:`** | Форматирование кода (отступы, точки с запятой). | `style: run Prettier formatter` |
| **`refactor:`** | Код изменен, но поведение то же (улучшение читаемости). | `refactor(utils): simplify string parser` |
| **`chore:`** | Рутина, обновление пакетов, сборка. | `chore: update npm version` |

Это соглашение позволяет автоматизировать генерацию списков изменений (Changelog) и упрощает автотесты!
