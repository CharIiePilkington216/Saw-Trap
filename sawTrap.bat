@ECHO OFF
:begin
ECHO Enter number between 1 and 6
SET /P number=
SET /A answer=%random% %% 6 +1
IF %number% GEQ 1 ( 
	IF %number% LEQ 6 (
		IF %number% == %answer% (
			ECHO You LOSE!!!!!!
			SHUTDOWN /s
		) ELSE (
			ECHO You win the losing number was %answer%
		)
	) ELSE (
		GOTO begin
	)
) ELSE (
	GOTO begin
)
PAUSE
