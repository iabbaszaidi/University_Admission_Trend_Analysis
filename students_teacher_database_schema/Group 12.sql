SELECT * FROM my_info.main 
inner join my_info.contact 
on main.student_id = contact.std_id
inner join my_info.address
on address.std_id = contact.std_id
inner join my_info.dept_info
on address.std_id = dept_info.std_id
inner join my_info.fees
on dept_info.std_id = fees.std_id