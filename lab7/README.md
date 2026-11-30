# Лабораторная работа 7

Student Performance — португальский язык, 649 учащихся и 33 исходных столбца. Источник: [UCI](https://archive.ics.uci.edu/dataset/320/student+performance), авторы Paulo Cortez и Alice Silva, лицензия CC BY 4.0.

Аналитические вопросы: как итоговая оценка связана со временем самостоятельной учёбы; как доля оценок не ниже 10 связана с предыдущими учебными неудачами. Используются Pandas, SQLite, Matplotlib и Seaborn. Результаты и выводы находятся в отчёте.

Git хранит код и небольшой файл `raw_dataset.csv.dvc`, содержащий хеш, размер и путь к данным. Сам CSV хранится в DVC, чтобы изменение данных не раздувало историю Git и чтобы версия набора однозначно связывалась с версией кода. Для общедоступного восстановления опубликован архив локального DVC-хранилища в GitHub Release `data-v1`.

Из корня репозитория:

```powershell
python -m pip install -r requirements.txt
python lab7/fetch_data.py
python -m dvc pull
python -m jupyter lab
```

Открыть `lab7/notebooks/analysis.ipynb` и выполнить Restart Kernel and Run All. Рабочая папка kernel — `lab7/notebooks`. Файл `data/clean.csv` и графики создаются из исходного CSV. Загрузка архива выполняется один раз; после неё используется обычный `dvc pull` из настроенного локального remote `.dvc-store`.

```powershell
python -m dvc status
git log --oneline
```
