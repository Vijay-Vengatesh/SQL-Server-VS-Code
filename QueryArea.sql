select 
    *,
    ROW_NUMBER() OVER(PARTITION BY employeenumber, AttendanceMonth ORDER BY employeenumber) as rn
from (select * from tblAttendance union all select * from tblAttendance) as x