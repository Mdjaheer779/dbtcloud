SELECT
    emp_id,
    emp_name,
    department,
    salary,
    {{ annual_salary('salary') }} AS annual_salary
FROM {{ ref('employee_data') }}