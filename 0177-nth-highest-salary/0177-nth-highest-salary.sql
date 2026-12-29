CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
    RETURN (
        SELECT Salary
        FROM (
            SELECT DISTINCT Salary,
                   DENSE_RANK() OVER (ORDER BY Salary DESC) AS rnk
            FROM Employee
        ) AS temp
        WHERE rnk = N
    );
END