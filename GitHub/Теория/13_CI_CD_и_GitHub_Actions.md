# 13. CI/CD и GitHub Actions

- **Merge Strategies:**
    - _Merge commit_ — сохраняет историю веток.
    - _Squash_ — объединяет коммиты ветки в один (лучший выбор для чистой истории).
    - _Rebase_ — выстраивает историю в одну линию.
- **Git Workflows:** Отказ от сложных ветвлений (Gitflow) в пользу Trunk-Based Development (частые мелкие коммиты в главную ветку с опорой на жесткие автотесты).
- **CI/CD:**
    - _CI (Continuous Integration)_ — автоматическая сборка и тестирование кода при каждом пуше.
    - _CD (Continuous Deployment)_ — автоматическая раскатка проверенного кода на серверы.
- **GitHub Actions:** Встроенная CI/CD система. Настраивается через YAML-файлы в директории `.github/workflows/`. Поддерживает триггеры на любые события (push, pull_request, release) и позволяет переиспользовать готовые шаги из Marketplace.

#Git
