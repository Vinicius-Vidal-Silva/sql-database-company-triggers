-- Tabela de Backup
CREATE TABLE User_Archive (
    UserId INT,
    UserName VARCHAR(100),
    Email VARCHAR(100),
    DeletionDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE Users (
    id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100),
    email VARCHAR(100),
    status VARCHAR(20) DEFAULT 'Ativo'
);

-- Trigger: Em vez de apenas deletar, salva no backup
CREATE TRIGGER trg_BeforeDeleteUser
ON Users
INSTEAD OF DELETE
AS
BEGIN
    -- Insere na tabela de backup os dados que seriam deletados
    INSERT INTO User_Archive (UserId, UserName, Email)
    SELECT id, name, email FROM deleted;
    
    -- Agora sim, deleta da tabela original
    DELETE FROM Users WHERE id IN (SELECT id FROM deleted);
END;

-- Trigger: Após atualizar o salário, valida ou registra
CREATE TRIGGER trg_AfterUpdateSalary
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    IF UPDATE(Salary)
    BEGIN
        PRINT 'Log: Alteração salarial detectada e registrada no histórico de auditoria.';
        -- Aqui você poderia inserir em uma tabela de AuditoriaSalario
    END
END;