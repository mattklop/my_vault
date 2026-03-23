---
tags: Git
---

# Встраивание Git: JGit для Java

Если вам нужно использовать Git внутри программы на **Java**, лучшим выбором будет полнофункциональная библиотека **JGit**. Это реализация Git на чистой Java, поддерживаемая фондом Eclipse.

---

## 🛠️ Архитектура JGit

JGit делит свое API на два основных уровня, повторяющих терминологию Git:

### 1. Plumbing API (Низкоуровневый интерфейс)
Интерфейс для прямого взаимодействия с низкоуровневыми объектами (Refs, Tree, Blob, Commit).

*   **`FileRepositoryBuilder`**: Используется для открытия существующего или создания нового репозитория.
*   **`Repository`**: Центральный класс. Через него можно получать ссылки (`getRef("master")`), читать объекты и конфиги.
*   **`ObjectId`**: Представление SHA-1 хеша объекта.
*   **`ObjectLoader`**: Физическое чтение данных из репозитория (можно просто перенаправить поток в `stdout`).
*   **`RefUpdate`**: Используется для создания или удаления веток.

> *Пример использования Plumbing API:*
> ```java
> Repository repo = new FileRepositoryBuilder()
>     .setGitDir(new File("my_repo/.git"))
>     .build();
> Ref master = repo.getRef("master");
> ObjectId masterTip = master.getObjectId();
> ```

---

### 2. Porcelain API (Высокоуровневый интерфейс)
Надстройка над plumbing-инструментами для выполнения частых пользовательских команд (`add`, `commit`, `push`).

*   Точкой входа является класс **`Git`**.
*   Использует **накапливающий паттерн (Builder)** для конфигурации и выполнения команд через `.call()`.

> *Пример (`git ls-remote`):*
> ```java
> CredentialsProvider cp = new UsernamePasswordCredentialsProvider("user", "pass");
> Collection<Ref> refs = git.lsRemote()
>     .setCredentialsProvider(cp)
>     .setRemote("origin")
>     .call();
> ```

---

## 🔒 Аутентификация

JGit умеет работать с учетными данными. С помощью класса `CredentialsProvider` можно передавать авторизацию по SSH (через SSH Agent), логину/паролю (HTTP) и т.д.

> [!TIP]  
> Библиотека JGit активно применяется в таких крупных проектах, как Gerrit (система код-ревью) и плагин EGit для Eclipse IDE.

---

**Подключение (Maven):**
```xml
<dependency>
    <groupId>org.eclipse.jgit</groupId>
    <artifactId>org.eclipse.jgit</artifactId>
    <version>3.5.0</version>
</dependency>
```
*Версию рекомендуется актуализировать на момент использования.*
