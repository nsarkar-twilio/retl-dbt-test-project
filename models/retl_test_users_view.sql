{{ config(materialized='view', tags=['retl']) }}

select id, email from {{ ref('retl_test_users') }}
