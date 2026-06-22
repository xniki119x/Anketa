unit Main;

interface
{$H+}
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, MemDS, DBAccess, Ora, OdacVcl, Menus;

type
  TFormMain = class(TForm)
    LabelFullName: TLabel;
    ComboBox1: TComboBox;
    Edit_NCON_ID: TEdit;
    ListBox1: TListBox;
    Button3: TButton;
    OraSession1: TOraSession;
    OraQuery1: TOraQuery;
    ConnectDialog1: TConnectDialog;
    Label3: TLabel;
    Label4: TLabel;
    LabelJob: TLabel;
    LabelDept: TLabel;
    LabelTheme: TLabel;
    LabelInst: TLabel;
    Label8: TLabel;
    MainMenu1: TMainMenu;
    N1231: TMenuItem;
    ButtonStartAnketa: TButton;
    procedure Button3Click(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
    procedure N1231Click(Sender: TObject);
    procedure ButtonStartAnketaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    i, wrk_ankets_last_index : Integer;
    arr_id, arr_theme, arr_inst_name, arr_wrk_fio, arr_wrk_ncon_id, arr_wrk_prof_name, arr_wrk_dept : array[0..19] of string;
    isWorker: Boolean;
    procedure b3click;
  end;

var
  FormMain: TFormMain;

implementation

uses AnketaWorker, Report, AnketaSupervisor;

{$R *.dfm}

procedure TFormMain.ButtonStartAnketaClick(Sender: TObject);
begin
  if ListBox1.ItemIndex <= wrk_ankets_last_index then
  begin
    AnketaWorker.FormAnketaWorker.P_EDU_MORE_ID := arr_id[ListBox1.ItemIndex];
    AnketaWorker.FormAnketaWorker.OraSession1 := OraSession1;
    AnketaWorker.FormAnketaWorker.OraQuery1 := OraQuery1;
    AnketaWorker.FormAnketaWorker.CB_WRK_MARK1.Text := '';
    AnketaWorker.FormAnketaWorker.CB_WRK_MARK2.Text := '';
    AnketaWorker.FormAnketaWorker.CB_WRK_MARK3.Text := '';
    AnketaWorker.FormAnketaWorker.CB_WRK_MARK4.Text := '';
    AnketaWorker.FormAnketaWorker.CB_WRK_MARK5.Text := '';
    AnketaWorker.FormAnketaWorker.EditMarkComment1.Clear;
    AnketaWorker.FormAnketaWorker.EditMarkComment2.Clear;
    AnketaWorker.FormAnketaWorker.EditMarkComment3.Clear;
    AnketaWorker.FormAnketaWorker.EditMarkComment4.Clear;
    AnketaWorker.FormAnketaWorker.EditMarkComment5.Clear;
    AnketaWorker.FormAnketaWorker.EditComment.Clear;
    AnketaWorker.FormAnketaWorker.Visible := True;
  end
  else
  begin
    AnketaSupervisor.FormAnketaSupervisor.P_EDU_MORE_ID := arr_id[ListBox1.ItemIndex];
    AnketaSupervisor.FormAnketaSupervisor.OraSession1 := OraSession1;
    AnketaSupervisor.FormAnketaSupervisor.OraQuery1 := OraQuery1;
    AnketaSupervisor.FormAnketaSupervisor.CB_SUP_MARK1.Text := '';
    AnketaSupervisor.FormAnketaSupervisor.CB_SUP_MARK2.Text := '';
    AnketaSupervisor.FormAnketaSupervisor.CB_SUP_MARK3.Text := '';
    AnketaSupervisor.FormAnketaSupervisor.CB_SUP_MARK4.Text := '';
    AnketaSupervisor.FormAnketaSupervisor.EditMarkComment1.Clear;
    AnketaSupervisor.FormAnketaSupervisor.EditMarkComment2.Clear;
    AnketaSupervisor.FormAnketaSupervisor.EditMarkComment3.Clear;
    AnketaSupervisor.FormAnketaSupervisor.EditMarkComment4.Clear;
    AnketaSupervisor.FormAnketaSupervisor.EditComment1.Clear;
    AnketaSupervisor.FormAnketaSupervisor.EditComment2.Clear;
    AnketaSupervisor.FormAnketaSupervisor.EditComment3.Clear;
    AnketaSupervisor.FormAnketaSupervisor.Visible := True;
  end;
end;

procedure TFormMain.b3click();
begin
  FormMain.Button3Click(nil);
end;

procedure TFormMain.Button3Click(Sender: TObject);
var
  lname, fname, mname, full_name, job, dept_name, p_person_id : string;
  SQL1, SQL2, SQL3: AnsiString;
  is_worker_anketa: Boolean;

begin
  is_worker_anketa:= True;
  i := -1;
  wrk_ankets_last_index := -1;
  ButtonStartAnketa.Enabled:=False;

  SQL1 := 'SELECT ' +
    'pr_pack.fio_by_ncon_id(:p_ncon_id) FIO, ' +
    'hr_staff_pack.staff_prof_name(hr_staff_pack.get_staff_id_by_ncon( :p_ncon_id, :p_date)) PROF_NAME, ' +
    'hr_pack.dept_name(hr_staff_pack.get_dept_id_by_ncon(:p_ncon_id, :p_date)) DEPT_NAME, ' +
    'pr_pack.get_person_id_by_ncon_id(:p_ncon_id) PR_PERSON_ID ' +
    'FROM pr_ncon n ' +
    'WHERE n.pr_ncon_id = :p_ncon_id ';

  SQL2 := 'SELECT PR_EDU_MORE_ID, PR_EDU_THEME, PR_EDU_INST_NAME ' +
    'FROM orders.pr_edu_more e, orders.pr_edu_inst i '+
    'WHERE e.pr_person_id = :p_person_id ' +
    'and i.pr_edu_inst_id = e.pr_edu_inst_id ' +
    'and NOT EXISTS(SELECT m.pr_edu_more_id FROM pr_edu_mark m WHERE e.pr_edu_more_id = m.pr_edu_more_id) ' +
    'and ROWNUM <= 10 ';

  SQL3 := 'SELECT ' +
'emore.PR_EDU_MORE_ID, ' +
'emore.PR_EDU_THEME, ' +
'einst.PR_EDU_INST_NAME, ' +
'pr_pack.ncon_id_by_person_id(emore.pr_person_id, 2, SYSDATE) WRK_NCON_ID, ' +
'pr_pack.fio_by_ncon_id(pr_pack.ncon_id_by_person_id(emore.pr_person_id, 2, SYSDATE)) WRK_FIO, ' +
'hr_staff_pack.staff_prof_name(hr_staff_pack.get_staff_id_by_ncon(pr_pack.ncon_id_by_person_id(emore.pr_person_id, 2, SYSDATE), SYSDATE)) PROF_NAME, ' +
'hr_pack.dept_name(hr_staff_pack.get_dept_id_by_ncon(pr_pack.ncon_id_by_person_id(emore.pr_person_id, 2, SYSDATE), SYSDATE)) DEPT_NAME ' +
'FROM ' +
'pr_edu_more emore, pr_edu_inst einst ' +
'WHERE ' +
'emore.d_from < ADD_MONTHS(SYSDATE, 0) AND ' +
'emore.lead_person_id = pr_pack.get_person_id_by_ncon_id(:p_ncon_id) AND ' +
'einst.pr_edu_inst_id = emore.pr_edu_inst_id AND ' +
'EXISTS ( SELECT * FROM pr_edu_mark emark WHERE emark.pr_edu_more_id = emore.pr_edu_more_id AND emark.sup_mark1 IS NULL) AND ' +
'ROWNUM <= 10';
  ListBox1.Items.Clear;
  LabelFullName.Caption := 'ФИО: ';
  LabelJob.Caption := 'Должность: ';
  LabelDept.Caption := 'Подразделение: ';
  LabelTheme.Caption:='Название учебного курса: ';
  LabelInst.Caption:='Место проведения: ';
  OraQuery1.SQL.Text := SQL1;
  OraQuery1.ParamByName('p_ncon_id').AsString := Edit_NCON_ID.Text;
  OraQuery1.ParamByName('p_date').AsDate := Date;
  OraQuery1.Open;
  while not OraQuery1.Eof do
  begin
    job := OraQuery1.FieldByName('PROF_NAME').AsString;
    dept_name := OraQuery1.FieldByName('DEPT_NAME').AsString;
    full_name := OraQuery1.FieldByName('FIO').AsString;

    p_person_id := OraQuery1.FieldByName('PR_PERSON_ID').AsString;
    LabelFullName.Caption := 'ФИО: '+ full_name;
    LabelFullName.Hint := LabelFullName.Caption;
    LabelJob.Caption := 'Должность: '+job;
    LabelJob.Hint := LabelJob.Caption;
    LabelDept.Caption := 'Подразделение: '+dept_name;
    LabelDept.Hint := LabelDept.Caption;
    OraQuery1.Next;
  end;
  OraQuery1.Close;
  OraQuery1.SQL.Text := SQL2;
  OraQuery1.ParamByName('p_person_id').AsString := p_person_id;
  OraQuery1.Open;

  while not OraQuery1.Eof do
  begin
    i:=i+1;
    ListBox1.Items.Add(OraQuery1.FieldByName('PR_EDU_THEME').AsString);

    arr_id[i]:=         OraQuery1.FieldByName('PR_EDU_MORE_ID').AsString;
    arr_theme[i]:=      OraQuery1.FieldByName('PR_EDU_THEME').AsString;
    arr_inst_name[i]:=  OraQuery1.FieldByName('PR_EDU_INST_NAME').AsString;



    OraQuery1.Next;
  end;
  OraQuery1.Close;
  wrk_ankets_last_index := i;

  OraQuery1.SQL.Text := SQL3;
  OraQuery1.ParamByName('p_ncon_id').AsString := Edit_NCON_ID.Text;
  OraQuery1.Open;
  while not OraQuery1.Eof do
  begin
    i:=i+1;
    ListBox1.Items.Add(OraQuery1.FieldByName('PR_EDU_THEME').AsString);

    arr_id[i]:=         OraQuery1.FieldByName('PR_EDU_MORE_ID').AsString;
    arr_theme[i]:=      OraQuery1.FieldByName('PR_EDU_THEME').AsString;
    arr_inst_name[i]:=  OraQuery1.FieldByName('PR_EDU_INST_NAME').AsString;
    arr_wrk_fio[i]:=  OraQuery1.FieldByName('WRK_FIO').AsString;
    arr_wrk_ncon_id[i]:=  OraQuery1.FieldByName('WRK_NCON_ID').AsString;
    arr_wrk_prof_name[i]:=  OraQuery1.FieldByName('PROF_NAME').AsString;
    arr_wrk_dept[i]:=  OraQuery1.FieldByName('DEPT_NAME').AsString;



    OraQuery1.Next;
  end;
  OraQuery1.Close;
end;

procedure TFormMain.ListBox1Click(Sender: TObject);
var
  PR_EDU_MORE_ID, PR_EDU_THEME, PR_EDU_INST_NAME, str1:String;
begin
  LabelTheme.Caption:='Название учебного курса: ' + arr_theme[ListBox1.ItemIndex];
  LabelInst.Caption:= 'Место проведения: ' + arr_inst_name[ListBox1.ItemIndex];

  LabelTheme.Hint:= arr_theme[ListBox1.ItemIndex];
  LabelInst.Hint:= arr_inst_name[ListBox1.ItemIndex];

  if(ListBox1.ItemIndex > wrk_ankets_last_index) then
  begin
    LabelFullName.Caption := 'ФИО: '+ arr_wrk_fio[ListBox1.ItemIndex];
    LabelFullName.Hint := LabelFullName.Caption;
    LabelJob.Caption := 'Должность: '+arr_wrk_prof_name[ListBox1.ItemIndex];
    LabelJob.Hint := LabelJob.Caption;
    LabelDept.Caption := 'Подразделение: '+arr_wrk_dept[ListBox1.ItemIndex];
    LabelDept.Hint := LabelDept.Caption;
  end;

  ButtonStartAnketa.Enabled:=True;
end;

procedure TFormMain.N1231Click(Sender: TObject);
begin
  if formReport = nil then
  begin
    formReport := Report.formReport;
    formReport.oraSession1 := oraSession1;
    formReport.oraQuery1 := oraQuery1;
  end;
  formReport.Visible := True;
end;

end.
