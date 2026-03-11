@echo off
For /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c-%%a-%%b)
For /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a%%b)
echo %mydate%_%mytime%
sqlcmd -S WIN-SLTEP5OTBR0\SQLEXPRESS -U Qbei -P dW7MmEtnL -d Qbei_Inventory -Q "select * from Qbei_ErrorLog where ErrorType in (1, 4)" -o "C:\Qbei_Log\Site_Setting_Log\Qbei_ErrorLog%mydate%_%mytime%.csv" -h-1 -s"," -w 700