create or replace package plsql_sample as
---------------------------------------------------------------------
--script name	:	plsql_sample.pks
--developer		:	shishir chandra
--built date	:	01-may-2026
--purpose		:
---------------------------------------------------------------------

g_package_name	CONSTANT VARCHAR2(10)	:= 'PLSQL_SAMPLE';

procedure call_procedure;
procedure call_procedure(p_in_1	in varchar2,
						 p_in_2 in boolean,
						 p_in_3 out varchar2)
function call_function_v return varchar2;
function call_function_b return boolean;

end plsql_sample;
/