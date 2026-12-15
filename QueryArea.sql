select 
    *, 
    sum(NumberAttendance) 
    over(partition by employeenumber, year(attendancemonth) 
    order by attendancemonth
    rows between 0 preceding and 1 following) as MyPartCol
from tblAttendance
where AttendanceMonth < '2015-01-01'
order by EmployeeNumber, AttendanceMonth