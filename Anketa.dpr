program Anketa;

uses
  Forms,
  Ora,
  Main in 'Main.pas' {FormMain},
  Report in 'Report.pas' {FormReport},
  AnketaSupervisor in 'AnketaSupervisor.pas' {FormAnketaSupervisor},
  AnketaWorker in 'AnketaWorker.pas' {FormAnketaWorker},
  Excel_TLB in 'Excel_TLB.pas';

{$R *.res}

var
   OraSession1: TOraSession;
   OraQuery1: TOraQuery;
begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormMain, FormMain);
  Application.CreateForm(TFormReport, FormReport);
  Application.CreateForm(TFormAnketaSupervisor, FormAnketaSupervisor);
  Application.CreateForm(TFormAnketaWorker, FormAnketaWorker);
  Application.Run;
end.
