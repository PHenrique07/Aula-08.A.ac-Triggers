--1) 


GO
-- cria ou altera a Trigger com o nome "lost_credits"
CREATE OR ALTER TRIGGER dbo.lost_credits

-- na tabela takes
ON dbo.takes           

-- ela vai ser acionada após a matricula for apagada (delete) 
AFTER DELETE           
AS
BEGIN
    -- update tabela estudante para diminuir o total de créditos do aluno
    UPDATE s
    
    --  novo total de créditos será o total que o estudante ja tinha menos os créditos do curso que foi apagado
    SET s.tot_cred = s.tot_cred - c.credits 
    

    FROM dbo.student s
    
    -- usa a tabela DELETED que o sql criou para armazenar os dados que foram apagados
    -- inner join para saber qual aluno teve a matéria deletada
    INNER JOIN DELETED d ON s.ID = d.ID
    
    -- inner join com a tabela de cursos  para descobrir qual quantos créditos aquele curso apagado valia
    INNER JOIN dbo.course c ON d.course_id = c.course_id;
END;
GO


--testes com o aluno 1000:
SELECT * FROM dbo.student;
SELECT ID, name, tot_cred FROM dbo.student WHERE ID = '1000'; 


SELECT ID, course_id, sec_id, semester, year 
FROM dbo.takes 
WHERE ID = '1000';


-- delete 

DELETE FROM dbo.takes WHERE ID = '1000' AND course_id = '239';