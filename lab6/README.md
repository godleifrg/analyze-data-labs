# Лабораторная работа 6

Чётный вариант: R и dplyr. Основной файл — `6401_Poprotskiy_GG_LR6.ipynb`, дополнительный — `6401_Poprotskiy_GG_LR6_R.R`.

Нужны Python 3.12, Java 17, R и пакет dplyr. В R выполнить `install.packages("dplyr")`. Добавить Rscript в PATH либо задать переменную окружения RSCRIPT с полным путём к Rscript.exe. JAVA_HOME должен указывать на JDK 17.

Установить зависимости из корневого requirements.txt, открыть notebook с рабочей папкой `lab6` и выполнить все ячейки. Общий CSV, набор из 1 000 000 строк и результаты R создаются автоматически. Для отдельного запуска из этой папки:

```powershell
Rscript 6401_Poprotskiy_GG_LR6_R.R
```

Spark UI доступен по напечатанному в notebook адресу до выполнения последней ячейки с `spark.stop()`. Сохранённый снимок находится в `results/spark_ui.png`. Времена выполнения зависят от компьютера; описание методики и выводы находятся в отчёте.

Источник исходного набора: [UCI Bike Sharing](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset). Используется очищенная версия из ЛР2.
