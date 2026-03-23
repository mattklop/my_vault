---
tags: Git
---

# Интеграция Git с командными оболочками (Bash, Zsh, PowerShell)

Полноценная работа с Git в терминале становится значительно комфортнее, если настроить автодополнение команд (tab-completion) и отображение статуса ветки прямо в окне командной строки (Prompt).

---

## 🐧 Git в Bash

Для настройки Bash вам потребуются два файла скриптов, которые поставляются вместе с исходным кодом Git.

### 1. Автодополнение (Tab-Completion)
Позволяет нажимать `<Tab>` для завершения команд, имен веток и параметров.
1. Скачайте файл `git-completion.bash` (соответствующий вашей версии Git).
2. Подключите его в `.bashrc`:
   ```bash
   source ~/git-completion.bash
   ```
*Пример:* `git chec<Tab>` автоматически превратится в `git checkout`.

### 2. Подсветка ветки в `Prompt`
Скрипт `git-prompt.sh` позволяет добавить в строку ввода имя текущей ветки и ее состояние.
1. Скачайте `git-prompt.sh`.
2. Добавьте в `.bashrc`:
   ```bash
   source ~/git-prompt.sh
   export GIT_PS1_SHOWDIRTYSTATE=1
   export PS1='\w$(__git_ps1 " (%s)")\$ '
   ```
*Результат:* Ваша строка ввода будет выглядеть как `~/my-repo (main)$ `.

---

## 🐚 Git в Zsh

Оболочка **Zsh** содержит более продвинутые библиотеки автодополнения.

### 1. Встроенное автодополнение
Достаточно включить поддержку автодополнения в `.zshrc`:
```bash
autoload -Uz compinit && compinit
```
*Плюс Zsh:* Оболочка не просто дополняет имена, но и показывает списки с кратким описанием параметров команд при повторном нажатии `<Tab>`.

### 2. Промпты и vcs_info
Zsh имеет встроенный фреймворк `vcs_info` для получения данных от систем контроля версий.
Настройка в `.zshrc`:
```bash
autoload -Uz vcs_info
precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst
RPROMPT='${vcs_info_msg_0_}'  # выводит ветку справа
zstyle ':vcs_info:git:*' formats '%b'
```

> [!TIP]  
> Популярный фреймворк **Oh-My-Zsh** содержит плагин `git` "из коробки" — с тысячами алиасов и готовыми темами, отображающими статус индекса прямо строке ввода.

---

## 💻 Git в PowerShell

Для Windows PowerShell (или PowerShell Core на Linux/Mac) существует мощный модуль **posh-git**.

*   **Posh-Git** обеспечивает:
    *   Автодополнение по нажатию `<Tab>`.
    *   Информативный prompt: показывает имя ветки и количество измененных/добавленных файлов в скобках (например, `[+1 ~0 -0]`).

### Установка (PowerShell Gallery)
1. Разрешите выполнение скриптов (если не сделано):
   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
   ```
2. Установите модуль:
   ```powershell
   Install-Module posh-git -Scope CurrentUser -Force
   ```
3. Добавьте в профиль (чтобы загружался всегда):
   ```powershell
   Add-PoshGitToProfile -AllHosts
   ```

---

> [!CAUTION]  
> Скрипты автодополнения должны соответствовать установленной версии Git. При обновлении Git рекомендуется обновлять и файлы дополнений (`git-completion.bash`, `git-prompt.sh`).
