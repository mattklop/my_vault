---
tags: Git
---

# Настройка Smart HTTP доступа через CGI и Apache

Настройка протокола **Smart HTTP** позволяет иметь один URL-адрес и для чтения (возможно, анонимного), и для push-запросов (с обязательной аутентификацией). Под капотом Smart HTTP работает благодаря CGI-скрипту `git-http-backend`, который поставляется вместе с Git. Этот скрипт сам определяет, умеет ли клиент отправлять "умные" запросы (с версии 1.6.6 все умеют) и возвращает соответствующий ответ.

## Настройка веб-сервера (на примере Apache)

### Шаг 1: Подготовка прав доступа
CGI-скрипт будет исполняться под учетной записью вашего веб-сервера (например, `www-data` на Linux). Следовательно, веб-сервер должен иметь права на запись в директории `bare`-репозиториев (по умолчанию они лежат в `/srv/git`):
```bash
sudo chgrp -R www-data /srv/git
```

### Шаг 2: Настройка обработчика CGI в Apache
В конфигурационном файле Apache (или VirtualHost) необходимо указать, где лежат репозитории, и делегировать обработку путей скрипту `git-http-backend`:

```apache
SetEnv GIT_PROJECT_ROOT /srv/git
SetEnv GIT_HTTP_EXPORT_ALL
ScriptAlias /git/ /usr/lib/git-core/git-http-backend/
```
*Примечание: Если убрать `SetEnv GIT_HTTP_EXPORT_ALL`, то веб-сервер будет отдавать анонимным клиентам только те репозитории, внутри которых есть файл `git-daemon-export-ok` (как в Git Daemon).*

### Шаг 3: Настройка аутентификации
Чтобы пользователи могли делать пуш (`git push`), настройте базовую HTTP-аутентификацию, например, с помощью файла `.htpasswd` (созданного командой `htpasswd -c /srv/git/.htpasswd username`).

Затем в конфигурации Apache добавьте проверку для скрипта `git-http-backend`:
```apache
<Files "git-http-backend">
    AuthType Basic
    AuthName "Git Access"
    AuthUserFile /srv/git/.htpasswd
    
    # Требовать авторизацию при попытке изменения (push)
    Require expr !(%{QUERY_STRING} -strmatch '*service=git-receive-pack*' || %{REQUEST_URI} =~ m#/git-receive-pack$#)
    Require valid-user
</Files>
```
На рабочих серверах настоятельно рекомендуется оборачивать всю эту схему в HTTPS/SSL, чтобы реквизиты доступа передавались в зашифрованном виде. Сам по себе скрипт `git-http-backend` только пересылает Git-пакеты, а аутентификация полностью возлагается на веб-сервер (в данном случае Apache).
