# Домашнее задание к занятию «Вычислительные мощности. Балансировщики нагрузки» - Лукинов Андрей

<details>
<summary><b>Задание 1. Yandex Cloud</b></summary>

**Что нужно сделать**

1. Создать бакет Object Storage и разместить в нём файл с картинкой:

 - Создать бакет в Object Storage с произвольным именем (например, _имя_студента_дата_).
 - Положить в бакет файл с картинкой.
 - Сделать файл доступным из интернета.
 
2. Создать группу ВМ в public подсети фиксированного размера с шаблоном LAMP и веб-страницей, содержащей ссылку на картинку из бакета:

 - Создать Instance Group с тремя ВМ и шаблоном LAMP. Для LAMP рекомендуется использовать `image_id = fd827b91d99psvq5fjit`.
 - Для создания стартовой веб-страницы рекомендуется использовать раздел `user_data` в [meta_data](https://cloud.yandex.ru/docs/compute/concepts/vm-metadata).
 - Разместить в стартовой веб-странице шаблонной ВМ ссылку на картинку из бакета.
 - Настроить проверку состояния ВМ.
 
3. Подключить группу к сетевому балансировщику:

 - Создать сетевой балансировщик.
 - Проверить работоспособность, удалив одну или несколько ВМ.
  
4. (дополнительно)* Создать Application Load Balancer с использованием Instance group и проверкой состояния.

<details>
<summary><b>Ответы</b></summary>

- Инфраструктура создана через Terraform: добавлено 10 ресурсов, получены lb_ip и image_url.

    ![1.1](./img/img1.1.png)

- Бакет andrew-06122026 создан, в нём лежит picture.jpg.

    ![1.2](./img/img1.2.png)

- Instance Group в статусе Active, три ВМ в зоне ru-central1-a.

    ![1.3](./img/img1.3.png)

- Все три ВМ прошли проверку и принимают трафик.

    ![1.4a](./img/img1.4a.png)

- Удаление одной ВМ.

    ![1.4b](./img/img1.4b.png)

- После удаления одной ВМ в целевой группе остались две здоровые машины.

    ![1.4c](./img/img1.4c.png)

- Группа пересоздала удалённую ВМ, она проходит первую проверку.

    ![1.4d](./img/img1.4d.png)

- Страница по IP балансировщика открывается с картинкой, curl возвращает HTML со ссылкой на бакет.

    ![1.5](./img/img1.5.png)

- Одна ВМ удалена командой yc compute instance delete, сайт продолжает отвечать.

    ![1.6](./img/img1.6.png)

- Инфраструктура описана в Terraform: [манифесты](./files/task_1/).

</details>

</details>

---

<details>
<summary><b>Задание 2*. AWS (задание со звёздочкой)</b></summary>

Это необязательное задание. Его выполнение не влияет на получение зачёта по домашней работе.

**Что нужно сделать**

Используя конфигурации, выполненные в домашнем задании из предыдущего занятия, добавить к Production like сети Autoscaling group из трёх EC2-инстансов с  автоматической установкой веб-сервера в private домен.

1. Создать бакет S3 и разместить в нём файл с картинкой:

 - Создать бакет в S3 с произвольным именем (например, _имя_студента_дата_).
 - Положить в бакет файл с картинкой.
 - Сделать доступным из интернета.

2. Сделать Launch configurations с использованием bootstrap-скрипта с созданием веб-страницы, на которой будет ссылка на картинку в S3. 
3. Загрузить три ЕС2-инстанса и настроить LB с помощью Autoscaling Group.

Resource Terraform:

- [S3 bucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket)
- [Launch Template](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/launch_template).
- [Autoscaling group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/autoscaling_group).
- [Launch configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/launch_configuration).

Пример bootstrap-скрипта:

```
#!/bin/bash
yum install httpd -y
service httpd start
chkconfig httpd on
cd /var/www/html
echo "<html><h1>My cool web-server</h1></html>" > index.html
```

</details>