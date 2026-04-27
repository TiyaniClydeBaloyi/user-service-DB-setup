#!/bin/bash

echo "Running Tests..."

docker exec -i user_service_db_test_setup-db-1 \
  psql -U postgres -d testdb -c "SELECT * FROM users"