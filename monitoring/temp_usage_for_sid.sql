-- -----------------------------------------------------------------------------------
-- File Name    : https://oracle-base.com/dba/monitoring/temp_usage_for_sid.sql
-- Author       : Tim Hall
-- Description  : Displays temp usage for for the specified session
-- Requirements : Access to the V$ views.
-- Call Syntax  : @temp_usage_for_session
-- Last Modified: 16/09/2026
-- -----------------------------------------------------------------------------------

set verify off
column temp_used format 9999999999 

select nvl(s.username, '(background)') as username,
       s.sid,
       s.serial#,
       round(ss.value/1024/1024, 2) as temp_used_mb
from   v$session s
       join v$sesstat ss on s.sid = ss.sid
       join v$statname sn on ss.statistic# = sn.statistic#
where  sn.name = 'temp space allocated (bytes)'
and    ss.value > 0
and    s.sid = &1
order by 1;
