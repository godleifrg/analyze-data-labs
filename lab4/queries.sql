SELECT * FROM rentals LIMIT 10;

SELECT 'rentals' AS table_name,COUNT(*) AS rows FROM rentals UNION ALL SELECT 'calendar',COUNT(*) FROM calendar UNION ALL SELECT 'seasons',COUNT(*) FROM seasons UNION ALL SELECT 'weather',COUNT(*) FROM weather;

SELECT COUNT(*) AS days,SUM(cnt) AS rentals,AVG(cnt) AS mean_rentals,MIN(cnt) AS min_rentals,MAX(cnt) AS max_rentals FROM rentals;

SELECT s.season_name,COUNT(*) AS days,AVG(r.cnt) AS mean_rentals FROM rentals r JOIN seasons s USING(season_id) GROUP BY s.season_name ORDER BY mean_rentals DESC;

SELECT c.year,SUM(r.cnt) AS rentals,AVG(r.cnt) AS mean_rentals FROM rentals r JOIN calendar c USING(date_key) GROUP BY c.year ORDER BY rentals DESC;

SELECT w.weather_name,COUNT(*) AS days,AVG(r.cnt) AS mean_rentals FROM rentals r JOIN weather w USING(weather_id) GROUP BY w.weather_name ORDER BY mean_rentals DESC;

SELECT s.season_name,COUNT(*) AS days,AVG(cnt) AS mean_rentals FROM rentals JOIN seasons s USING(season_id) GROUP BY s.season_name HAVING COUNT(*)>=100 AND AVG(cnt)>4000 ORDER BY mean_rentals DESC;

SELECT date_key,cnt FROM rentals WHERE cnt>(SELECT AVG(cnt) FROM rentals) ORDER BY cnt DESC;

SELECT r.date_key,s.season_name,r.cnt FROM rentals r JOIN seasons s USING(season_id) WHERE r.cnt=(SELECT MAX(r2.cnt) FROM rentals r2 WHERE r2.season_id=r.season_id) ORDER BY r.cnt DESC;

WITH overall AS (SELECT AVG(cnt) AS mean_cnt FROM rentals) SELECT date_key,cnt FROM rentals CROSS JOIN overall WHERE cnt>mean_cnt ORDER BY cnt DESC;

WITH monthly AS (SELECT substr(date_key,1,7) AS month,SUM(cnt) AS rentals FROM rentals GROUP BY month), ranked AS (SELECT *,DENSE_RANK() OVER(ORDER BY rentals DESC) AS position FROM monthly) SELECT * FROM ranked WHERE position<=5 ORDER BY position;

SELECT date_key,season_id,cnt,ROW_NUMBER() OVER(PARTITION BY season_id ORDER BY date_key) AS sequence FROM rentals ORDER BY season_id,date_key;

SELECT date_key,season_id,cnt,DENSE_RANK() OVER(PARTITION BY season_id ORDER BY cnt DESC) AS demand_rank FROM rentals ORDER BY season_id,demand_rank;

SELECT date_key,season_id,cnt,SUM(cnt) OVER(PARTITION BY season_id) AS season_total,LAG(cnt) OVER(PARTITION BY season_id ORDER BY date_key) AS previous_observed_day,cnt-LAG(cnt) OVER(PARTITION BY season_id ORDER BY date_key) AS difference FROM rentals ORDER BY season_id,date_key;

CREATE VIEW fact_rentals AS SELECT r.instant,r.date_key,r.season_id,r.weather_id,r.cnt,r.casual,r.registered,r.temp,r.humidity,r.windspeed FROM rentals r JOIN calendar c USING(date_key) JOIN seasons s USING(season_id) JOIN weather w USING(weather_id);

WITH monthly AS (SELECT substr(date_key,1,7) AS month,SUM(cnt) AS rentals,COUNT(*) AS observed_days FROM fact_rentals GROUP BY month) SELECT *,rentals-LAG(rentals) OVER(ORDER BY month) AS change FROM monthly ORDER BY month;

SELECT s.season_name,SUM(f.cnt) AS rentals,ROUND(100.0*SUM(f.cnt)/SUM(SUM(f.cnt)) OVER(),2) AS share_pct FROM fact_rentals f JOIN seasons s USING(season_id) GROUP BY s.season_name ORDER BY rentals DESC;

SELECT c.workingday,COUNT(*) AS days,AVG(f.casual) AS casual_mean,AVG(f.registered) AS registered_mean,AVG(1.0*f.casual/f.cnt) AS casual_share FROM fact_rentals f JOIN calendar c USING(date_key) GROUP BY c.workingday;
