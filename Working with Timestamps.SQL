--							 Working with Timestamps 


/*

Produce a timestamp for 1 a.m. on the 31st of August 2012 
Question
Produce a timestamp for 1 a.m. on the 31st of August 2012.

*/

--Working query
SELECT TIMESTAMP '2012-08-31 01:00:00';

/*

Subtract timestamps from each other 
Question
Find the result of subtracting the timestamp '2012-07-30 01:00:00' from the timestamp '2012-08-31 01:00:00'

*/

-- Working query
SELECT TIMESTAMP '2012-08-31 01:00:00' - '2012-07-30 01:00:00' AS interval;

/*


Question
Produce a list of all the dates in October 2012. They can be output as a timestamp (with time set to midnight) or a date.

*/

SELECT GENERATE_SERIES(TIMESTAMP '2012-10-01',TIMESTAMP '2012-10-31',INTERVAL'1 DAY');

SELECT GENERATE_SERIES(TIMESTAMP'2012-01-01',TIMESTAMP'2012-01-31', INTERVAL '1 MONTH')
/*

Get the day of the month from a timestamp 
Question
Get the day of the month from the timestamp '2012-08-31' as an integer.

*/

-- working query 
SELECT EXTRACT (DAY FROM TIMESTAMP '2012-08-31') AS no_of_days;

/*
Work out the number of seconds between timestamps 
Question
Work out the number of seconds between the timestamps '2012-08-31 01:00:00' and '2012-09-02 00:00:00'
*/
 
--working query 
SELECT EXTRACT(EPOCH FROM TIMESTAMP '2012-09-02 00:00:00' - '2012-08-31 01:00:00'):: INTEGER AS date_part;

-- another one 
SELECT EXTRACT(EPOCH FROM (TIMESTAMP '2012-09-02 00:00:00' - '2012-08-31 01:00:00')):: INTEGER AS date_part;


/*

Work out the number of days in each month of 2012
Question
For each month of the year in 2012, output the number of days in that month.
Format the output as an integer column containing the month of the year, and a second column containing an interval data type.

*/ 
--Working Query
SELECT EXTRACT(MONTH FROM CAL.MONTH) AS month,
(CAL.MONTH + INTERVAL '1 MONTH') - CAL.MONTH AS length
FROM(SELECT GENERATE_SERIES
	 (TIMESTAMP '2012-01-01', TIMESTAMP '2012-12-01', INTERVAL'1 MONTH')AS month)CAL
	 ORDER BY month;


-- another Working query
SELECT
    EXTRACT(MONTH FROM month)::INTEGER AS month,
    DATE_TRUNC('MONTH', month) + INTERVAL '1 MONTH'
        - DATE_TRUNC('MONTH', month) AS length
FROM GENERATE_SERIES(
    TIMESTAMP '2012-01-01',
    TIMESTAMP '2012-12-01', 
    INTERVAL '1 MONTH'
) AS month;


-- new problem 
SELECT GENERATE_SERIES(TIMESTAMP'2012-01-01',TIMESTAMP'2012-12-01', INTERVAL '1 MONTH')


/*

Work out the number of days remaining in the month 
Question
For any given timestamp, work out the number of days remaining in the month. 
The current day should count as a whole day, regardless of the time. Use '2012-02-11 01:00:00' 
as an example timestamp for the purposes of making the answer. Format the output as a single interval value.

*/

-- Working query
SELECT (date_trunc('MONTH',ts.testts) + INTERVAL '1 MONTH') - date_trunc('day',ts.testts) AS remaining
FROM (SELECT TIMESTAMP '2012-02-11 01:00:00' AS testts) ts
				




