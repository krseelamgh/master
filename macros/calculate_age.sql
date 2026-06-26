{% macro calculate_age(dob_column, as_of_date = 'CURRENT_DATE') %}
    (
        EXTRACT(YEAR FROM {{ as_of_date }}) - EXTRACT(YEAR FROM {{ dob_column }})
        - CASE 
            WHEN TO_CHAR({{ as_of_date }}, 'MMDD') < TO_CHAR({{ dob_column }}, 'MMDD') THEN 1 
            ELSE 0 
        END
    )
{% endmacro %}