# Key Findings & Business Insights

## 1. Executive Summary

The analysis examines workforce composition, department distribution, salary patterns, and employee departures using the `employees` database.

The main findings show that the company has a workforce of 80,220 active employees across nine departments. Development and Production account for the largest share of employees. Salary levels vary between departments, while the historical workforce data shows a decline in headcount after 2022.

The analysis also highlights employee tenure patterns and differences in average salaries between genders.

## 2. Workforce Overview

### Current Workforce

- **Total active employees:** 80,220
- **Departments:** 9
- **Male employees:** 48,084 (59.94%)
- **Female employees:** 32,136 (40.06%)

Male employees represent approximately 60% of the current workforce, while female employees account for 40%.

### Workforce Distribution by Department

| Department | Employees |
|---|---:|
| Development | 20,524 |
| Production | 17,931 |
| Sales | 12,511 |
| Customer Service | 5,880 |
| Research | 5,130 |
| Marketing | 4,871 |
| Quality Management | 4,839 |
| Human Resources | 4,380 |
| Finance | 4,154 |

**Key finding:**

Development and Production are the largest departments, together accounting for approximately 48% of the current workforce.

This concentration means that workforce planning and resource allocation in these two departments have a significant impact on the overall organization.

## 3. Workforce Trends

Historical headcount analysis shows a period of workforce expansion followed by a decline.

| Year | Employees |
|---|---:|
| 2022 | 85,886 |
| 2023 | 83,953 |
| 2024 | 81,541 |
| 2025 | 80,220 |

**Key finding:**

Between 2022 and 2025, the workforce decreased by 5,666 employees, representing approximately 6.6%.

This indicates a sustained reduction in headcount over the analyzed period.

The available data shows the change in workforce size but does not establish its cause. Further analysis would be needed to distinguish between voluntary departures, organizational changes, and hiring patterns.

## 4. Salary Analysis

### Average Salary by Department

| Department | Average Salary |
|---|---:|
| Sales | 89,013.51 |
| Marketing | 79,884.94 |
| Finance | 78,038.54 |
| Research | 68,141.87 |
| Production | 67,779.30 |
| Development | 67,729.38 |
| Customer Service | 67,171.44 |
| Quality Management | 65,502.46 |
| Human Resources | 63,675.23 |

**Key findings:**

- Sales has the highest average salary at 89,013.51.
- Human Resources has the lowest average salary at 63,675.23.
- The difference between these departments is approximately 39.8%.

The results show noticeable differences in average compensation across departments. These differences may reflect variations in job roles, responsibilities, and workforce composition.

### Salary Differences by Gender

The analysis compared average salaries between male and female employees within each department.

| Department | Male vs. Female Average Salary |
|---|---:|
| Marketing | +0.69% |
| Finance | +0.66% |
| Production | +0.39% |
| Development | +0.38% |
| Research | +0.38% |
| Sales | +0.07% |
| Quality Management | -0.16% |
| Customer Service | -0.36% |
| Human Resources | -0.86% |

**Key finding:**

The differences between male and female average salaries are relatively small across all nine departments, ranging from -0.86% to +0.69%.

These are unadjusted averages. The analysis does not account for job title, seniority, experience, or other factors that may influence compensation. Therefore, the results should not be interpreted as a definitive measure of equal pay.

## 5. Employee Departures & Tenure

The historical analysis identified 19,804 employees whose last recorded department assignment had ended before the active-record marker.

### Average Tenure

- **Employees with ended assignments:** 19,804
- **Average tenure:** 4.4 years
- **Minimum completed tenure:** 0 years
- **Maximum tenure:** 17 years

### Departure Distribution by Tenure

| Tenure Group | Employees |
|---|---:|
| Less than 1 year | 2,761 |
| 1–2 years | 5,259 |
| 3–4 years | 3,881 |
| 5–9 years | 5,566 |
| 10+ years | 2,337 |

**Key findings:**

- The largest group consists of employees with 5–9 years of tenure (5,566).
- A total of 8,020 employees had less than three years of tenure.
- The average tenure among employees with ended assignments was 4.4 years.

The distribution shows that employee departures occur at different stages of employment. The number of departures among employees with shorter tenure may justify further investigation into onboarding, recruitment, and early employee experience.

### Departures by Last Recorded Department

| Department | Departures |
|---|---:|
| Development | 5,164 |
| Production | 4,422 |
| Sales | 3,064 |
| Customer Service | 1,443 |
| Research | 1,247 |
| Quality Management | 1,205 |
| Marketing | 1,146 |
| Finance | 1,058 |
| Human Resources | 1,055 |

Development and Production have the highest numbers of recorded departures.

These departments also have the largest current workforces. Departure counts alone do not indicate which department has the highest employee turnover rate.

## 6. Main Business Insights

The analysis highlights five areas worth attention:

1. **Workforce concentration:** Development and Production account for nearly half of the active workforce. Changes in these departments can have a substantial effect on overall headcount.

2. **Declining headcount:** The workforce decreased by approximately 6.6% between 2022 and 2025. The reasons behind this trend require further investigation.

3. **Department salary differences:** Sales has the highest average salary, while Human Resources has the lowest. Differences in job composition and seniority should be considered before drawing conclusions.

4. **Employee retention:** The average tenure among employees with ended assignments is 4.4 years. The number of departures within the first two years is an area for further HR investigation.

5. **Gender salary comparison:** Average salary differences between genders are relatively small in the analyzed departments. A more detailed analysis would be required to evaluate compensation fairness.

## 7. Data Limitations

The findings should be interpreted within the limitations of the available dataset.

- The analysis identifies active employees using the `9999-01-01` end-date marker.
- Departure analysis is based on ended department assignments and the last recorded department. It is not a conventional annual employee turnover calculation.
- Historical headcount reflects employees with department assignments active at the relevant year-end date.
- The 2023 hiring data covers only part of the year and should not be compared directly with complete annual periods.
- Salary currency and payment period are not explicitly specified in the source data.
- Salary comparisons are based on averages and do not control for job title, seniority, or experience.

## 8. Conclusion

The analysis provides an overview of workforce structure, compensation, and historical employee departures across nine departments.

The main areas identified for further investigation are the decline in workforce size since 2022, employee retention during the first years of employment, and differences in salary levels between departments.

The SQL analysis and Power BI dashboard provide a foundation for exploring these patterns and supporting more informed HR decisions.

---

*Source: MySQL `employees` database. Findings are based on the SQL analysis and Power BI dashboard developed for this project.*
