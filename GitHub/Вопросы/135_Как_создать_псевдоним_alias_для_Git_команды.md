---
tags: Git
---

# 135. Как создать собственный сокращенный псевдоним (alias) для длинной Git команды?

Алиасы создаются через глобальную конфигурацию `git config`. Синтаксис следующий:

```bash
git config --global alias.<короткое_имя> "<команда_без_git>"
```

Например:
`git config --global alias.ci commit`
`git config --global alias.unstage 'reset HEAD --'`

Теперь `git ci` будет вызывать `git commit`, а `git unstage` будет сбрасывать индекс. Алиасы, начинающиеся с `!`, позволяют запускать внешние консольные утилиты через интерфейс Git.
