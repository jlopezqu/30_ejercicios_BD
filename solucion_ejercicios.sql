use employees;
-- taller base de datos

-- 1. Conteo General: ¿Cuántos empleados hay en total en la base de datos?
select count(emp_no) as numero_empleados from employees;

-- 2. Salarios Extremos: ¿Cuál es el salario más alto y el salario más bajo que se ha pagado en la historia de la empresa?
select min(salary) as salario_minimo, max(salary) as salario_maximo from salaries;

-- 3. Promedio Salarial: ¿Cuál es el salario promedio de todos los empleados?
select AVG(salary) as salario_promedio from salaries;

-- 4. Agrupación por Género: Genera un reporte que muestre cuántos empleados hay de cada género (M y F).
select gender, count(emp_no) as numero_empleados from employees group by gender;

-- 5. Conteo de Cargos: ¿Cuántos empleados han ostentado cada cargo (title) a lo largo del tiempo? Ordena los resultados del cargo más común al menos común.
select title, count(emp_no) as num_empleados from titles group by title order by num_empleados desc;

-- 6. Filtro de Grupos con HAVING: Muestra los cargos que han sido ocupados por más de 75,000 personas.
select title, count(emp_no) as num_empleados from titles group by title having count(num_empleados) > '75000';

-- 7. Agrupación Múltiple: ¿Cuántos empleados masculinos y femeninos hay por cada cargo?
select t.title as puesto, e.gender as genero, count(e.gender) as total from employees e join titles t on e.emp_no = t.emp_no group by t.title, e.gender order by t.title, e.gender;

-- 8. Nombres de Departamentos: Muestra una lista de todos los empleados (emp_no, first_name) junto al nombre del departamento en el que trabajan actualmente
select e.emp_no as empleado, e.first_name as primer_nombre,  d.dept_name as departamento from employees e join dept_emp de on e.emp_no = de.emp_no join departments d on de.dept_no = d.dept_no where de.to_date = '9999-01-01' order by e.emp_no;

-- 9.Empleados de un Departamento Específico: Obtén el nombre y apellido de todos los empleados que trabajan en el departamento de "Marketing".
select e.first_name as nombre, e.last_name as apellido, d.dept_name as departamento from employees e join dept_emp de on e.emp_no = de.emp_no join departments d on de.dept_no = d.dept_no where d.dept_name = 'Marketing' order by e.first_name;

-- 10. Gerentes Actuales: Genera una lista de los gerentes de departamento (managers) actuales, mostrando su número de empleado, nombre completo y el nombre del departamento que dirigen.
select e.emp_no as numero_empleado, concat(e.first_name," ", e.last_name) as nombre, d.dept_name as departamento from employees e join dept_manager de  on e.emp_no = de.emp_no join departments d on de.dept_no = d.dept_no where de.to_date = '9999-01-01' order by de.emp_no;

-- 11. Salario por Departamento: Calcula el salario promedio actual para cada departamento. El reporte debe mostrar el nombre del departamento y su salario promedio.

select d.dept_name  as departamento, avg(s.salary) as salario_promedio from departments d join dept_emp de on d.dept_no = de.dept_no join employees e on e.emp_no = de.emp_no join salaries s on e.emp_no = s.emp_no where de.to_date = '9999-01-01' and s.to_date = '9999-01-01' group by d.dept_name order by d.dept_name;

-- 12. Historial de Cargos de un Empleado: Muestra todos los cargos que ha tenido el empleado número 10006, junto con las fechas de inicio y fin de cada cargo.
select e.emp_no as numero_empleado, t.title as puesto, t.from_date as inicio, t.to_date as fin from employees e join titles t on e.emp_no = t.emp_no where e.emp_no = 10006 order by t.from_date;

-- 13. Departamentos sin Empleados (LEFT JOIN): ¿Hay algún departamento que no tenga empleados asignados? (Esta consulta teórica te ayudará a entender LEFT JOIN).
select d.dept_name as departamento, de.emp_no as numero_empleados from departments d left join dept_emp de on d.dept_no = de.dept_no where de.emp_no is null;

-- 14. Salario Actual del Empleado: Obtén el nombre, apellido y el salario actual de todos los empleados.
select e.first_name as nombre, e.last_name as apellido, s.salary as salario_actual from employees e join salaries s on e.emp_no = s.emp_no where s.to_date = '9999-01-01' order by e.emp_no;

-- 15. Salarios por Encima del Promedio: Encuentra a todos los empleados cuyo salario actual es mayor que el salario promedio de toda la empresa.
select e.emp_no, e.first_name as nombre, e.last_name as apellido, s.salary as salario from employees e join salaries s on e.emp_no = s.emp_no where s.to_date = '9999_01_01' and s.salary > ( select avg(s2.salary) from salaries s2 where s2.to_date = '9999_01_01') order by s.salary;

-- 16. Nombres de los Gerentes: Usando una subconsulta con IN, muestra el nombre y apellido de todas las personas que son o han sido gerentes de un departamento. 
select concat(e.first_name, ' ', e.last_name) as nombre_completo from employees e where e.emp_no in (select de.emp_no from dept_manager de);

-- 17. Empleados que no son Gerentes: Encuentra a todos los empleados que nunca han sido gerentes de un departamento, usando NOT IN.
select concat(e.first_name, ' ', e.last_name) as nombre_completo from employees e where e.emp_no not in (select de.emp_no from dept_manager de);

-- 18. Último Empleado Contratado: ¿Quién es el último empleado que fue contratado? Muestra su nombre completo y fecha de contratación.
select concat(e.first_name,' ',e.last_name) as nombre , e.hire_date as contratacion from employees e where e.hire_date = (select max(hire_date) from employees);
-- ponemos esto para revisar datos 'select hire_date from employees order by hire_date desc;'
-- ponemos esto para revisar datos 'select first_name, last_name, hire_date from employees where first_name = 'Bikash' and last_name = 'Covnot' order by last_name desc;'

-- 19. Jefes del Departamento de "Development": Obtén los nombres de todos los gerentes que han dirigido el departamento de "Development".
select concat(e.first_name, ' ', e.last_name) as nombre from employees e where emp_no in ( select emp_no from dept_manager where dept_no in (select dept_no from departments where dept_name = 'Development'));

-- 20. Empleados con el Salario Máximo: Encuentra al empleado (o empleados) que tiene el salario más alto registrado en la tabla de salarios.
select concat(e.first_name, ' ', e.last_name) as nombre from employees e where e.emp_no in (select emp_no from salaries where salary = ( select max(salary) from salaries));
-- agregamos 'to_date = '9999-01-01' and' para cuando la consulta es con empleados actuales

-- 21. Nombres Completos: Muestra una lista de los primeros 100 empleados con su nombre y apellido combinados en una sola columna llamada nombre_completo.
select emp_no, concat(first_name, ' ',last_name) as nombre_completo from employees order by emp_no limit 100;

-- 22. Antigüedad del Empleado: Calcula la antigüedad en años de cada empleado (desde hire_date hasta la fecha actual). Muestra el número de empleado y su antigüedad.
select emp_no, timestampdiff(year,hire_date,curdate()) from employees;

-- 23. Categorización de Salarios con CASE: Clasifica los salarios actuales de los empleados en tres categorías: o'Bajo': si es menor a 50,000. o 'Medio': si está entre 50,000 y 90,000. o 'Alto': si es mayor a 90,000.
select salary as salario, case when salary < 50000 then 'bajo' when salary < 90000 then 'medio' else 'alto' end as nivel_salario from salaries;

-- 24. Mes de Contratación: Genera un reporte que cuente cuántos empleados fueron contratados en cada mes del año (independientemente del año).
select month(hire_date) as mes, count(emp_no) as cantidad_empleados from employees group by month(hire_date) order by month(hire_date);

-- 25. Iniciales de Empleados: Crea una columna que muestre las iniciales de cada empleado (por ejemplo, para 'Georgi Facello' sería 'G.F.').
select concat(first_name, ' ', last_name) as nombre_completo, concat(upper(substring(first_name,1,1)),'.',upper(substring(last_name,1,1)),'.') as iniciales from employees;

-- 26. Departamento con el Mejor Salario Promedio: ¿Qué departamento tiene el salario promedio actual más alto?
SELECT d.dept_name as departamento, AVG(s.salary) AS salario_promedio FROM departments d JOIN dept_emp de ON d.dept_no = de.dept_no JOIN salaries s ON de.emp_no = s.emp_no WHERE de.to_date = '9999-01-01' AND s.to_date = '9999-01-01' GROUP BY d.dept_name ORDER BY salario_promedio DESC LIMIT 1;

-- 27. Gerente con Más Tiempo en el Cargo: Encuentra al gerente que ha estado en su puesto por más tiempo. Muestra su nombre y el número de días en el cargo.
SELECT e.first_name as nombre, e.last_name as apellido, DATEDIFF(dm.to_date, dm.from_date) AS dias_en_cargo FROM employees e JOIN dept_manager dm ON e.emp_no = dm.emp_no ORDER BY dias_en_cargo DESC LIMIT 1;

-- 28. Incremento Salarial por Empleado: Para el empleado 10001, calcula la diferencia entre su primer salario y su salario actual.
SELECT e.emp_no, MIN(s.salary) AS primer_salario, MAX(s.salary) AS salario_actual, (MAX(s.salary) - MIN(s.salary)) AS incremento FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE e.emp_no = 10001;

-- 29. Empleados Contratados el Mismo Día: Encuentra todos los pares de empleados que fueron contratados en la misma fecha.
SELECT e1.emp_no AS emp1, e1.first_name AS nombre1, e1.last_name AS apellido1, e2.emp_no AS emp2, e2.first_name AS nombre2, e2.last_name AS apellido2, e1.hire_date FROM employees e1 JOIN employees e2 ON e1.hire_date = e2.hire_date AND e1.emp_no < e2.emp_no ORDER BY e1.hire_date;

-- 30. El Ingeniero Mejor Pagado: ¿Quién es el 'Senior Engineer' con el salario actual más alto en toda la empresa? Muestra su nombre, apellido y salario.
SELECT e.first_name, e.last_name, s.salary FROM employees e JOIN titles t ON e.emp_no = t.emp_no JOIN salaries s ON e.emp_no = s.emp_no WHERE t.title = 'Senior Engineer' AND t.to_date = '9999-01-01' AND s.to_date = '9999-01-01' ORDER BY s.salary DESC LIMIT 1;