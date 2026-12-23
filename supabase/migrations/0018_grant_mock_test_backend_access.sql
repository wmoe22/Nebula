-- The backend creates sessions and the submission RPC updates them as service_role.
grant select, insert, update on public.mock_tests to service_role;
grant insert on public.mock_test_results to service_role;
