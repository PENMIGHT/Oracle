---------------------------------------------------------------------
--script name	:	get_siocs_user.sql
--developer		:	shishir chandra
--built date	:	01-may-2026
--purpose		: 	fetch all users with assigned roles and assigned stores.
---------------------------------------------------------------------
SELECT *
FROM
	simdas_readonly.security_user su,
	simdas_readonly.security_user_role sur,
	simdas_readonly.security_user_store sus
WHERE
	su.id = sur.user_id
AND sus.user_id = sur.user_id;