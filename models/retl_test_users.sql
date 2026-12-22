{{ config(materialized='table', tags=['retl']) }}

-- Uses config.get, the function the fix touches. Must still compile normally.
select
  1 as id,
  'test@example.com' as email,
  '{{ config.get("materialized") }}' as materialized,
  '{{ config.get("not_set", "default_value") }}' as default_check
