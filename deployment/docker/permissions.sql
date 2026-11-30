CREATE ROLE grocery_docker_user
    WITH LOGIN
    PASSWORD :'app_password'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

GRANT CONNECT ON DATABASE grocerymate_docker_db
    TO grocery_docker_user;

GRANT USAGE ON SCHEMA public
    TO grocery_docker_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA public
    TO grocery_docker_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO grocery_docker_user;
