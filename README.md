# Домашнее задание к занятию «Безопасность в облачных провайдерах»
---

## Файлы проекта

- [`main.tf`](yc-kms-encrypt/main.tf) - основные ресурсы инфраструктуры
- [`providers.tf`](yc-kms-encrypt/providers.tf) - настройка провайдеров (Yandex Cloud, Time)
- [`variables.tf`](yc-kms-encrypt/variables.tf) - объявление переменных
- [`outputs.tf`](yc-kms-encrypt/outputs.tf) - выходные значения (IP-адреса)

`terraform.tfvars` - значения переменных


## Документация

### Проверка шифрования существующего объекта

![Скриншот 1:](screnshot/1.png)

### Настройка KMS-шифрования в настройках бакета

![Скриншот 2:](screnshot/2.png)

### Список симметричных ключей KMS

![Скриншот 3:](screnshot/3.png)

### Проверка шифрования нового объекта

![Скриншот 4:](screnshot/4.png)