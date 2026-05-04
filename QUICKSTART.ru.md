Быстрый старт

1) Установите GCC
- Установите MinGW-w64 и добавьте его папку bin в PATH (например, C:\mingw64\bin).

2) Сборка
- PowerShell:
  pwsh -NoLogo -File .\build.ps1

- Или через make:
  make

3) Использование
- Хеширование строки:
  .\rmd160.exe -sabc
  .\rmd128.exe -sabc

- Хеширование файла:
  .\rmd160.exe path\to\file.bin
  .\rmd128.exe path\to\file.bin

- Встроенные тесты:
  .\rmd160.exe -x
  .\rmd128.exe -x

4) Запуск быстрых тестов
  pwsh -NoLogo -File .\test.ps1

Устранение неполадок
- "gcc not found": убедитесь, что MinGW-w64 установлен и gcc находится в PATH.
- Если политика выполнения блокирует скрипты: запустите PowerShell от имени администратора и выполните:
  Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
