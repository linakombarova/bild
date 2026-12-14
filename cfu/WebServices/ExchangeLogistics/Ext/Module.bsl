
Функция GetData(Code)
	
	Попытка
		Result = ЮИК_ОбменЛогистикаВызовСервера.ОбменДанными_ОтправитьДанные(Code);
	Исключение    
		
		ПространствоИмен = ЮИК_ОбменЛогистикаВызовСервера.ОбщегоНазначения_ПолучитьПространствоИмен();
		
		ResultReport = ЮИК_ОбменЛогистикаВызовСервера.ОбщегоНазначения_ЗначениеXDTO(ПространствоИмен, "ResultReport");	
		ResultReport.Success = Ложь;
		ResultReport.Message = ОписаниеОшибки();	
		
		Result = ЮИК_ОбменЛогистикаВызовСервера.ОбщегоНазначения_ЗначениеXDTO(ПространствоИмен, "Result");  
		Result.ResultReport = ResultReport;
		
	КонецПопытки;
	
	Возврат Result; 
	
КонецФункции

Функция CheckСonnect()
	
	NameSpace = ЮИК_ОбменЛогистикаВызовСервера.ОбщегоНазначения_ПолучитьПространствоИмен();
	
	ResultReport = ЮИК_ОбменЛогистикаВызовСервера.ОбщегоНазначения_ЗначениеXDTO(NameSpace, "ResultReport");	
	
	ResultReport.Success = Истина;
	ResultReport.Message = "Hello World!";	
	
	Возврат ResultReport;
	
КонецФункции

Функция GetDataResult(Code, MessageNumber, Success, Message)
	
	Возврат ЮИК_ОбменЛогистикаВызовСервера.ОбменДанными_ОбработатьРезультатОтправкиДанных(Code, MessageNumber, Success, Message);	
	
КонецФункции

Функция LoadData(Code, Result)
	
	Возврат ЮИК_ОбменЛогистикаВызовСервера.ОбменДанными_ПолучитьДанные(Code, Result);	
	
КонецФункции
