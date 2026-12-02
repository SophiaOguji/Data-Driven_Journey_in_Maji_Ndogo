# A) Aggregate Functions 
#Count the total number of employees.
SELECT
	count(assigned_employee_id) AS total_employee_number
FROM employee;
SELECT
	count(*) AS total_employee_number
FROM employee;
#Find the maximum time_in_queue from the visits table.
SELECT
	max(time_in_queue) AS maximum_queue_time
FROM visits;
#Get the minimum pollutant_ppm in the well_pollution table.
  SELECT	
    min(pollutant_ppm) AS minimum_pollutant_ppm
FROM well_pollution;
#Calculate the average number_of_people_served in the water_source table.
SELECT
	avg(type_of_water_source) AS average_number_of_people_served
FROM water_source;
#Find the total number of visits recorded.
SELECT
	sum(visit_count) AS total_number_of_visits 
FROM visits;
SELECT
	sum(visit_count) AS total_number_of_visits,
    max(time_in_queue) AS maximum_queue_time,
    count(record_id) AS total_data_recorded
FROM visits;
#Get the highest subjective_quality_score in the water_quality table.
SELECT
	max(subjective_quality_score) AS maximum_visit_count
FROM water_quality;

#Count how many water sources are of type 'well'.
SELECT
	count(type_of_water_source) AS number_of_people_served
FROM water_source;
#Find the average pollutant_ppm for all wells.

#Get the total number_of_people_served by all water sources combined.

#Find the minimum subjective_quality_score per visit.

# B) Scalar Functions – Text (5)

#Display all employee names in uppercase.
SELECT
	employee_name,
    upper(employee_name) AS capitalised_employee_name,
    province_name
FROM employee;
#Show employee positions in lowercase.
SELECT
	employee_name,
    lower(employee_name)
    province_name
FROM employee;

#Combine employee_name and position into one column.
SELECT
	concat(employee_name, " - ", position) AS combined
FROM employee;

#Extract the first 5 characters of each town_name.
SELECT
	town_name,
    left(town_name, 5) AS five_characters
FROM employee;

#Replace 'well' with 'borehole' in the type_of_water_source column.
SELECT
	type_of_water_source,
    replace(type_of_water_source, "well", "borehole") AS replace_with_borehole
FROM water_source;

# C) Scalar Functions – Numeric (5)

#Round the average time_in_queue to 2 decimal places.
SELECT
	avg(time_in_queue) AS avg_time_in_queue,
    round(avg(time_in_queue), 2) AS rounded_avg_time_in_queue
FROM visits;
#Get the ceiling value of the average number_of_people_served.
SELECT
	ceil(avg(number_of_people_served)) AS ceiled_avg_number_of_people_served
FROM water_source;
#Find the floor value of the maximum pollutant_ppm.
SELECT
	pollutant_ppm,
    floor(pollutant_ppm) AS floor_pollutant_ppm
FROM well_pollution;
#Show the absolute difference between the max and min subjective_quality_score.
SELECT
	abs(max(subjective_quality_score) - min(subjective_quality_score))
FROM water_quality;
#Find the remainder when dividing number_of_people_served by 100.
SELECT
	number_of_people_served,
    mod(number_of_people_served, 100) AS remainder_after_dividing_by_100 
FROM water_source;
# D) Scalar Functions – Date 

#Get the year of each record in visits table.
SELECT
	year(time_of_record) AS year_of_record
FROM visits;
#Show the current date.
SELECT current_date();

#Extract the month from the date_of_test in the well_pollution table.
SELECT
	date,
    month(date) AS just_month_number,
    monthname(date) AS just_month_number
FROM well_pollution;

#Find the day of the month for each visit_date in the visits table.
SELECT
	time_of_record,
	day(time_of_record) AS just_day_number,
    dayname(time_of_record) AS just_day_name
FROM Visits;
#Calculate the number of days since each date_of_test in well_pollution.

# E) GROUP BY / HAVING / ORDER BY 

#Count the number of employees in each province.
SELECT
	province_name,
    count(*) AS num_of_employee
FROM employee
GROUP BY province_name;
#Find the average time_in_queue per visit_count.
SELECT
	visit_count,
    avg(time_in_queue) AS avg_time_in_queue
FROM visits
GROUP BY visit_count;

#Get the maximum number_of_people_served grouped by water source type.

#Show the average subjective_quality_score per visit_count where the average score is greater than 3.
SELECT
	visit_count,
    avg(subjective_quality_score) AS avg_subjective_quality_score
FROM water_quality
GROUP BY visit_count
HAVING avg_subjective_quality_score > 3;
#List the total pollutant_ppm grouped by test results, ordered in descending order.
SELECT
	results,
    sum(pollutant_ppm)AS total_pollutant_ppm
FROM well_pollution
GROUP BY results
ORDER BY total_pollutant_ppm DESC;