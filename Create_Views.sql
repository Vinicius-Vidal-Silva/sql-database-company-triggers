-- 1. Número de empregados por departamento e localidade
CREATE VIEW vw_EmployeeCount_Dept_Location AS
SELECT 
    D.Dname AS Departamento, 
    DL.Dlocation AS Localidade, 
    COUNT(E.Ssn) AS Total_Empregados
FROM DEPARTMENT D
JOIN DEPT_LOCATIONS DL ON D.Dnumber = DL.Dnumber
JOIN EMPLOYEE E ON D.Dnumber = E.Dno
GROUP BY D.Dname, DL.Dlocation;

-- 2. Lista de departamentos e seus gerentes
CREATE VIEW vw_Dept_Managers AS
SELECT 
    D.Dname AS Departamento, 
    E.Fname + ' ' + E.Lname AS Gerente
FROM DEPARTMENT D
JOIN EMPLOYEE E ON D.Mgr_ssn = E.Ssn;

-- 3. Projetos com maior número de empregados (Ordenação DESC)
CREATE VIEW vw_Projects_By_Staffing AS
SELECT TOP 100 PERCENT
    P.Pname AS Projeto, 
    COUNT(WO.Essn) AS Qtd_Empregados
FROM PROJECT P
JOIN WORKS_ON WO ON P.Pnumber = WO.Pno
GROUP BY P.Pname
ORDER BY Qtd_Empregados DESC;

-- 4. Lista de projetos, departamentos e gerentes
CREATE VIEW vw_Project_Dept_Manager AS
SELECT 
    P.Pname AS Projeto, 
    D.Dname AS Departamento, 
    E.Fname + ' ' + E.Lname AS Gerente
FROM PROJECT P
JOIN DEPARTMENT D ON P.Dnum = D.Dnumber
JOIN EMPLOYEE E ON D.Mgr_ssn = E.Ssn;

-- 5. Empregados que possuem dependentes e se são gerentes
CREATE VIEW vw_Employee_Dependents_Status AS
SELECT DISTINCT
    E.Fname + ' ' + E.Lname AS Funcionario,
    CASE WHEN D.Mgr_ssn IS NOT NULL THEN 'Sim' ELSE 'Não' END AS Eh_Gerente,
    (SELECT COUNT(*) FROM DEPENDENT DEP WHERE DEP.Essn = E.Ssn) AS Qtd_Dependentes
FROM EMPLOYEE E
LEFT JOIN DEPARTMENT D ON E.Ssn = D.Mgr_ssn
INNER JOIN DEPENDENT DEP ON E.Ssn = DEP.Essn;