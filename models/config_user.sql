-- models/test.sql

select
    current_user() as usuario,
    current_role() as rol,
    current_warehouse() as warehouse,
    current_database() as base_datos,
    current_schema() as esquema