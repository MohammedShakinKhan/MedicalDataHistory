use project_medical_data_history;
SHOW TABLES;

DESCRIBE patients;
DESCRIBE admissions;
DESCRIBE doctors;
DESCRIBE province_names;


-- 1. Patients with gender 'M'
select first_name, last_name, gender
from patients
where gender = 'M';

-- 2. Patients with no allergies
select first_name, last_name
from patients
where allergies IS NULL;

-- 3. Patients whose first name starts with 'C'
select first_name
from patients
where first_name like 'C%';

-- 4. Patients with weight between 100 and 120 (inclusive)
select first_name, last_name
from patients
where weight between 100 and 120;

-- 5. Replace NULL allergies with 'NKA'
select 
  patient_id,
  first_name,
  last_name,
  IFNULL(allergies, 'NKA') as allergies
from patients;

-- 6. Full name as one column
select CONCAT(first_name, ' ', last_name) as full_name
from patients;

-- 7. First name, last name, and full province name
select p.first_name, p.last_name, pn.province_name
from patients p
join province_names pn on p.province_id = pn.province_id;

-- 8. Number of patients born in 2010
select COUNT(*) as total_patients
from patients
where year(birth_date) = 2010;

-- 9. Patient with the greatest height
select first_name, last_name, height
from patients
where height = (select MAX(height) from patients);

-- 10. Patients with specific patient_ids
select * from patients
where patient_id in (1, 45, 534, 879, 1000);

-- 11. Total number of admissions
select count(*) as total_admissions
from admissions;

-- 12. Admissions where admitted and discharged on the same day
select * from admissions
where admission_date = discharge_date;

-- 13. Total admissions for patient_id 579
select COUNT(*) as total_admissions
from admissions
where patient_id = 579;

-- 14. Unique cities in province 'NS'
select distinct city from patients
where province_id = 'NS';

-- 15. Patients with height > 160 and weight > 70
select first_name, last_name, birth_date from patients
where height > 160 and weight > 70;

-- 16. Unique birth years ordered ascending
select distinct year(birth_date) as birth_year from patients
order by birth_year ASC;

-- 17. First names that appear only once
select first_name from patients
group by first_name having count(first_name) = 1;

-- 18. patient_id and first_name starting and ending with 's', min 6 chars
select patient_id, first_name from patients
where first_name like 's%s' and length(first_name) >= 6;

-- 19. patient_id, first_name, last_name with diagnosis 'Dementia'
select p.patient_id, p.first_name, p.last_name from patients p
join admissions a on p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';

-- 20. All patients' first names ordered by name length, then alphabetically
select first_name
from patients
order by length(first_name), first_name ASC;

-- 21 & 22. Total male and female patients in same row
select
  sum(CASE WHEN gender = 'M' THEN 1 ELSE 0 END) AS male_count,
  sum(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) AS female_count
from patients;

-- 23. Patients admitted multiple times for the same diagnosis
select patient_id, diagnosis from admissions
group by patient_id, diagnosis
having count(*) > 1;

-- 24. City and total patients, ordered by most patients then city name
select city, COUNT(*) as total_patients from patients
group by city
order by total_patients DESC, city ASC;

-- 25. First name, last name, and role (Patient or Doctor)
select first_name, last_name, 'Patient' as role from patients
UNION ALL
select first_name, last_name, 'Doctor' as role from doctors;

-- 26. All allergies ordered by popularity (no NULLs)
select allergies, COUNT(*) AS total from patients
where allergies IS NOT NULL
GROUP BY allergies
ORDER BY total DESC;

-- 27. Patients born in the 1970s, sorted by earliest birth_date
select first_name, last_name, birth_date from patients
where year(birth_date) between 1970 and 1979
order by birth_date ASC;

-- 28. LASTNAME,firstname format, ordered by first_name descending
select CONCAT(UPPER(last_name), ',', LOWER(first_name)) as full_name from patients
ORDER BY first_name DESC;

-- 29. province_id and sum of height >= 7000
select province_id, SUM(height) as total_height from patients
GROUP BY province_id
having SUM(height) >= 7000;

-- 30. Difference between max and min weight for last name 'Maroni'
select MAX(weight) - MIN(weight) as weight_difference from patients
WHERE last_name = 'Maroni';

-- 31. Days of month and admission counts, sorted by most admissions
select DAY(admission_date) as day_of_month, COUNT(*) as total_admissions
from admissions
GROUP BY DAY(admission_date)
ORDER BY total_admissions DESC;

-- 32. Patients grouped into weight groups, ordered descending
select
  FLOOR(weight / 10) * 10 AS weight_group,
  COUNT(*) AS total_patients
from patients
GROUP BY weight_group
ORDER BY weight_group DESC;

-- 33. patient_id, weight, height, isObese (BMI >= 30)
select
  patient_id,
  weight,
  height,
  CASE
    WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1
    ELSE 0
  END AS isObese
from patients;

-- 34. Patients with 'Epilepsy' diagnosed by doctor named 'Lisa'
select p.patient_id, p.first_name, p.last_name, d.specialty
from patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON a.attending_doctor_id = d.doctor_id
where a.diagnosis = 'Epilepsy'
  and d.first_name = 'Lisa';


