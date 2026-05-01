create or replace package body plsql_sample as
---------------------------------------------------------------------
--script name	:	plsql_sample.pks
--developer		:	shishir chandra
--built date	:	01-may-2026
--purpose		:
---------------------------------------------------------------------

-----------------------------------------------------------------------
--name		:
--purpose	:
--
-----------------------------------------------------------------------
procedure log_msg(i_error_msg in varchar2) is
begin
	insert into logging_table(program_name, error, create_date) values(g_package_name, i_error_msg, sysdate);
end log_msg;

-----------------------------------------------------------------------
--name		: call_procedure (with no params)
--purpose	:
--
-----------------------------------------------------------------------
procedure call_procedure as
begin
	dbms_output.put_line('2');

exception
	when others then
		dbms_output.put_line('exception' || sqlcode || sqlerrm);
end call_procedure;

-----------------------------------------------------------------------
--name		: call_procedure (with params)
--purpose	:
--
-----------------------------------------------------------------------
procedure call_procedure(p_in_1	in varchar2,
						 p_in_2 in boolean,
						 p_in_3 out varchar2) as
begin
	dbms_output.put_line('2');

exception 
	when others then
		dbms_output.put_line('exception' || sqlcode || sqlerrm);
end call_procedure;

-----------------------------------------------------------------------
--name		: call_function_v
--purpose	:
--
-----------------------------------------------------------------------
function call_function_v
return varchar2 is
begin
	dbms_output.put_line('2');
	return "success";
	
exception 
	when others then
		return "failure";
	
end call_function_v;

-----------------------------------------------------------------------
--name		: call_function_b
--purpose	:
--
-----------------------------------------------------------------------
function call_function_b
return boolean is
being
	dbms_output.put_line('3');
	return true;

exception
	when others then
		return false;
end call_function_b;

end plsql_sample;
/