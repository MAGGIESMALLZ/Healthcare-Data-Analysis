SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Hospital) AS Unique_Hospitals,
    COUNT(DISTINCT Doctor) AS Unique_Doctors,
    COUNT(DISTINCT [Medical Condition]) AS Unique_Medical_Conditions,
    COUNT(DISTINCT [Insurance Provider]) AS Unique_Insurance_Providers
FROM [dbo].['CLEANED DATA$'];

SELECT
    [Medical Condition],
    COUNT(*) AS Total_Admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM [dbo].['CLEANED DATA$']),
        2
    ) AS Percentage
FROM [dbo].['CLEANED DATA$']
GROUP BY [Medical Condition]
ORDER BY Total_Admissions DESC;

SELECT
    [Medical Condition],
    Gender,
    COUNT(*) AS Total_Admissions,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY [Medical Condition]
        ),
        2
    ) AS Gender_Percentage
FROM [dbo].['CLEANED DATA$']
GROUP BY
    [Medical Condition],
    Gender
ORDER BY
    [Medical Condition],
    Gender;

    SELECT
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END AS Age_Group,

    COUNT(*) AS Total_Admissions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM [dbo].['CLEANED DATA$']),
        2
    ) AS Percentage,

    AVG(CAST(Age AS DECIMAL(10,2))) AS Average_Age

FROM [dbo].['CLEANED DATA$']

GROUP BY
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END

ORDER BY
    MIN(Age);

    WITH AgeAnalysis AS
(
    SELECT
        CASE
            WHEN Age BETWEEN 0 AND 17 THEN '0-17'
            WHEN Age BETWEEN 18 AND 35 THEN '18-35'
            WHEN Age BETWEEN 36 AND 50 THEN '36-50'
            WHEN Age BETWEEN 51 AND 65 THEN '51-65'
            ELSE 'Above 65'
        END AS Age_Group,

        [Medical Condition]

    FROM [dbo].['CLEANED DATA$']
)

SELECT
    Age_Group,
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Age_Group
        ),
        2
    ) AS Percentage

FROM AgeAnalysis

GROUP BY
    Age_Group,
    [Medical Condition]

ORDER BY
    MIN(
        CASE
            WHEN Age_Group = '0-17' THEN 1
            WHEN Age_Group = '18-35' THEN 2
            WHEN Age_Group = '36-50' THEN 3
            WHEN Age_Group = '51-65' THEN 4
            ELSE 5
        END
    ),
    Total_Admissions DESC;

    SELECT
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(AVG(CAST([Length of Stay] AS FLOAT)), 2)
        AS Average_Length_of_Stay,

    MIN([Length of Stay]) AS Minimum_Stay,

    MAX([Length of Stay]) AS Maximum_Stay

FROM [dbo].['CLEANED DATA$']

GROUP BY [Medical Condition]

ORDER BY Average_Length_of_Stay DESC;

SELECT
    [Admission Type],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay,

    MIN([Length of Stay]) AS Minimum_Stay,

    MAX([Length of Stay]) AS Maximum_Stay,

    ROUND(SUM([Billing Amount]), 2) AS Total_Billing,

    ROUND(AVG([Billing Amount]), 2) AS Average_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY [Admission Type]

ORDER BY Average_Length_of_Stay DESC;

SELECT
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(SUM([Billing Amount]), 2) AS Total_Billing,

    ROUND(AVG([Billing Amount]), 2) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]) * 100.0 /
        SUM(SUM([Billing Amount])) OVER (),
        2
    ) AS Billing_Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY [Medical Condition]

ORDER BY Total_Billing DESC;

SELECT
    [Insurance Provider],

    COUNT(*) AS Total_Admissions,

    ROUND(SUM([Billing Amount]), 2) AS Total_Billing,

    ROUND(AVG([Billing Amount]), 2) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]) * 100.0 /
        SUM(SUM([Billing Amount])) OVER (),
        2
    ) AS Billing_Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY [Insurance Provider]

ORDER BY Total_Billing DESC;

SELECT TOP 10
    Hospital,

    COUNT(*) AS Total_Admissions,

    ROUND(SUM([Billing Amount]), 2) AS Total_Billing,

    ROUND(AVG([Billing Amount]), 2) AS Average_Billing,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay

FROM [dbo].['CLEANED DATA$']

GROUP BY Hospital

ORDER BY Total_Admissions DESC;

WITH HospitalCounts AS (
    SELECT
        Hospital,
        COUNT(*) AS Total_Admissions
    FROM [dbo].['CLEANED DATA$']
    GROUP BY Hospital
)

SELECT
    Total_Admissions,
    COUNT(*) AS Number_of_Hospitals
FROM HospitalCounts
GROUP BY Total_Admissions
ORDER BY Total_Admissions;

SELECT TOP 10
    Hospital,
    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay,

    MAX([Length of Stay]) AS Maximum_Length_of_Stay

FROM [dbo].['CLEANED DATA$']

GROUP BY Hospital

HAVING COUNT(*) >= 10

ORDER BY Average_Length_of_Stay DESC;

SELECT TOP 10
    Doctor,

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay,

    ROUND(
        AVG([Billing Amount]), 2
    ) AS Average_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY Doctor

ORDER BY Total_Admissions DESC;

SELECT
    [Medical Condition],
    [Admission Type],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG([Billing Amount]), 2
    ) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]), 2
    ) AS Total_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY
    [Medical Condition],
    [Admission Type]

ORDER BY
    [Medical Condition],
    Average_Billing DESC;

    SELECT
    [Medical Condition],
    [Test Results],

    COUNT(*) AS Total_Records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY [Medical Condition]
        ), 2
    ) AS Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY
    [Medical Condition],
    [Test Results]

ORDER BY
    [Medical Condition],
    Total_Records DESC;

    SELECT
    [Medical Condition],
    Medication,

    COUNT(*) AS Total_Records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY [Medical Condition]
        ), 2
    ) AS Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY
    [Medical Condition],
    Medication

ORDER BY
    [Medical Condition],
    Total_Records DESC;

    SELECT
    Medication,

    COUNT(*) AS Total_Records,

    ROUND(
        AVG([Billing Amount]), 2
    ) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]), 2
    ) AS Total_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY Medication

ORDER BY Average_Billing DESC;

SELECT
    Medication,

    COUNT(*) AS Total_Records,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay,

    MIN([Length of Stay]) AS Minimum_Stay,

    MAX([Length of Stay]) AS Maximum_Stay

FROM [dbo].['CLEANED DATA$']

GROUP BY Medication

ORDER BY Average_Length_of_Stay DESC;

SELECT
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END AS Age_Group,

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG([Billing Amount]), 2
    ) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]), 2
    ) AS Total_Billing,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay

FROM [dbo].['CLEANED DATA$']

GROUP BY
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END

ORDER BY
    MIN(Age);

    SELECT
    Gender,
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG([Billing Amount]), 2
    ) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]), 2
    ) AS Total_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY
    Gender,
    [Medical Condition]

ORDER BY
    [Medical Condition],
    Gender;

    SELECT
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END AS Age_Group,

    [Admission Type],

    COUNT(*) AS Total_Admissions,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY
                CASE
                    WHEN Age BETWEEN 0 AND 17 THEN '0-17'
                    WHEN Age BETWEEN 18 AND 35 THEN '18-35'
                    WHEN Age BETWEEN 36 AND 50 THEN '36-50'
                    WHEN Age BETWEEN 51 AND 65 THEN '51-65'
                    ELSE 'Above 65'
                END
        ), 2
    ) AS Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END,
    [Admission Type]

ORDER BY
    MIN(Age),
    Total_Admissions DESC;

    SELECT
    [Medical Condition],
    [Blood Type],

    COUNT(*) AS Total_Records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY [Medical Condition]
        ), 2
    ) AS Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY
    [Medical Condition],
    [Blood Type]

ORDER BY
    [Medical Condition],
    Total_Records DESC;

    WITH AgeAnalysis AS (
    SELECT
        CASE
            WHEN Age BETWEEN 0 AND 17 THEN '0-17'
            WHEN Age BETWEEN 18 AND 35 THEN '18-35'
            WHEN Age BETWEEN 36 AND 50 THEN '36-50'
            WHEN Age BETWEEN 51 AND 65 THEN '51-65'
            ELSE 'Above 65'
        END AS Age_Group,

        [Medical Condition],
        [Length of Stay]

    FROM [dbo].['CLEANED DATA$']
)

SELECT
    Age_Group,
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay,

    MAX([Length of Stay]) AS Maximum_Length_of_Stay

FROM AgeAnalysis

GROUP BY
    Age_Group,
    [Medical Condition]

ORDER BY
    MIN(CASE
        WHEN Age_Group = '0-17' THEN 1
        WHEN Age_Group = '18-35' THEN 2
        WHEN Age_Group = '36-50' THEN 3
        WHEN Age_Group = '51-65' THEN 4
        ELSE 5
    END),
    [Medical Condition];

    WITH BillingAnalysis AS (
    SELECT
        CASE
            WHEN Age BETWEEN 0 AND 17 THEN '0-17'
            WHEN Age BETWEEN 18 AND 35 THEN '18-35'
            WHEN Age BETWEEN 36 AND 50 THEN '36-50'
            WHEN Age BETWEEN 51 AND 65 THEN '51-65'
            ELSE 'Above 65'
        END AS Age_Group,

        [Medical Condition],
        [Billing Amount]

    FROM [dbo].['CLEANED DATA$']
)

SELECT
    Age_Group,
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Billing Amount] AS FLOAT)), 2
    ) AS Average_Billing,

    ROUND(SUM([Billing Amount]), 2) AS Total_Billing

FROM BillingAnalysis

GROUP BY
    Age_Group,
    [Medical Condition]

ORDER BY
    MIN(CASE
        WHEN Age_Group = '0-17' THEN 1
        WHEN Age_Group = '18-35' THEN 2
        WHEN Age_Group = '36-50' THEN 3
        WHEN Age_Group = '51-65' THEN 4
        ELSE 5
    END),
    Average_Billing DESC;

    SELECT TOP 10
    Hospital,

    COUNT(*) AS Total_Admissions,

    ROUND(SUM([Billing Amount]), 2) AS Total_Billing,

    ROUND(
        AVG(CAST([Billing Amount] AS FLOAT)), 2
    ) AS Average_Billing,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay

FROM [dbo].['CLEANED DATA$']

GROUP BY Hospital

ORDER BY Total_Billing DESC;

SELECT
    [Insurance Provider],
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Billing Amount] AS FLOAT)), 2
    ) AS Average_Billing,

    ROUND(
        SUM([Billing Amount]), 2
    ) AS Total_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY
    [Insurance Provider],
    [Medical Condition]

ORDER BY
    [Insurance Provider],
    Average_Billing DESC;

    SELECT
    Hospital,
    [Medical Condition],

    COUNT(*) AS Total_Admissions,

    ROUND(
        AVG(CAST([Length of Stay] AS FLOAT)), 2
    ) AS Average_Length_of_Stay,

    ROUND(
        AVG(CAST([Billing Amount] AS FLOAT)), 2
    ) AS Average_Billing

FROM [dbo].['CLEANED DATA$']

GROUP BY
    Hospital,
    [Medical Condition]

HAVING COUNT(*) >= 5

ORDER BY
    Total_Admissions DESC;

    WITH AgeAnalysis AS (
    SELECT
        CASE
            WHEN Age BETWEEN 0 AND 17 THEN '0-17'
            WHEN Age BETWEEN 18 AND 35 THEN '18-35'
            WHEN Age BETWEEN 36 AND 50 THEN '36-50'
            WHEN Age BETWEEN 51 AND 65 THEN '51-65'
            ELSE 'Above 65'
        END AS Age_Group,

        [Test Results]

    FROM [dbo].['CLEANED DATA$']
)

SELECT
    Age_Group,
    [Test Results],

    COUNT(*) AS Total_Records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Age_Group),
        2
    ) AS Percentage

FROM AgeAnalysis

GROUP BY
    Age_Group,
    [Test Results]

ORDER BY
    MIN(CASE
        WHEN Age_Group = '0-17' THEN 1
        WHEN Age_Group = '18-35' THEN 2
        WHEN Age_Group = '36-50' THEN 3
        WHEN Age_Group = '51-65' THEN 4
        ELSE 5
    END),
    [Test Results];

    SELECT
    [Medical Condition],
    [Test Results],

    COUNT(*) AS Total_Records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY [Medical Condition]
        ),
        2
    ) AS Percentage

FROM [dbo].['CLEANED DATA$']

GROUP BY
    [Medical Condition],
    [Test Results]

ORDER BY
    [Medical Condition],
    Percentage DESC;

    WITH MedicationAnalysis AS (
    SELECT
        [Medical Condition],
        Medication,

        COUNT(*) AS Total_Records,

        ROUND(
            COUNT(*) * 100.0 /
            SUM(COUNT(*)) OVER (
                PARTITION BY [Medical Condition]
            ),
            2
        ) AS Percentage

    FROM [dbo].['CLEANED DATA$']

    GROUP BY
        [Medical Condition],
        Medication
),

MedicationRanking AS (
    SELECT
        [Medical Condition],
        Medication,
        Total_Records,
        Percentage,

        RANK() OVER (
            PARTITION BY [Medical Condition]
            ORDER BY Total_Records DESC
        ) AS Medication_Rank

    FROM MedicationAnalysis
)

SELECT
    [Medical Condition],
    Medication,
    Total_Records,
    Percentage,
    Medication_Rank

FROM MedicationRanking

WHERE Medication_Rank = 1

ORDER BY [Medical Condition];