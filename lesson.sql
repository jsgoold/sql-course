/*
Example lesson stub
*/
SELECT	ps.PatientId,
		ps.Hospital,
		ps.Ward,
		ps.AdmittedDate,
		ps.DischargeDate,
		DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
FROM	PatientStay AS ps
WHERE 	ps.Hospital IN ('Kingston', 'PRUH')
AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-03-01'
--AND	ps.Ward IN ('General Surgery', 'Day Surgery')
--AND 	ps.Ward LIKE '%s%'
ORDER BY ps.AdmittedDate ASC, ps.PatientId DESC;

SELECT	ps.Hospital,
		COUNT(DISTINCT ps.PatientId) AS NumberOfPatients
		,SUM(ps.Tariff) AS TotalTariff
FROM	PatientStay AS ps
GROUP BY ps.Hospital;






