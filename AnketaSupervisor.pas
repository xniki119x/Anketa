unit AnketaSupervisor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Ora, DB, MemDS, DBAccess, Main;

type
  TFormAnketaSupervisor = class(TForm)
    Button1: TButton;
    CB_SUP_MARK1: TComboBox;
    CB_SUP_MARK2: TComboBox;
    CB_SUP_MARK3: TComboBox;
    CB_SUP_MARK4: TComboBox;
    Label9: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    EditMarkComment1: TEdit;
    Label15: TLabel;
    EditMarkComment3: TEdit;
    Label11: TLabel;
    Label16: TLabel;
    EditMarkComment2: TEdit;
    Label12: TLabel;
    Label17: TLabel;
    EditMarkComment4: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    EditComment1: TEdit;
    EditComment2: TEdit;
    EditComment3: TEdit;
    OraSession1: TOraSession;
    OraQuery1: TOraQuery;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    P_EDU_MORE_ID: String;
  end;

var
  FormAnketaSupervisor: TFormAnketaSupervisor;

implementation

{$R *.dfm}

procedure TFormAnketaSupervisor.Button1Click(Sender: TObject);
begin
if ((not (CB_SUP_Mark1.Text = ''))
and (not (CB_SUP_Mark2.Text = ''))
and (not (CB_SUP_Mark3.Text = ''))
and (not (CB_SUP_Mark4.Text = ''))
) then
  begin
    OraQuery1.SQL.Text := 'MERGE INTO pr_edu_mark t '+
    'USING (SELECT :P_EDU_MORE_ID AS id FROM DUAL) s '+
    'ON (t.pr_edu_more_id = s.id) ' +
    'WHEN MATCHED THEN ' +
    'UPDATE SET ' +
    't.SUP_MARK1 = :MARK1, ' +
    't.SUP_MARK2 = :MARK2, ' +
    't.SUP_MARK3 = :MARK3, ' +
    't.SUP_MARK4 = :MARK4, ' +
    't.SUP_MARK_COMMENT1 = :MCOMM1, ' +
    't.SUP_MARK_COMMENT2 = :MCOMM2, ' +
    't.SUP_MARK_COMMENT3 = :MCOMM3, ' +
    't.SUP_MARK_COMMENT4 = :MCOMM4, ' +
    't.SUP_COMMENT1 = :COMM1, ' +
    't.SUP_COMMENT2 = :COMM2, ' +
    't.SUP_COMMENT3 = :COMM3 ' +
    'WHEN NOT MATCHED THEN ' +
    'INSERT (pr_edu_more_id, SUP_MARK1, SUP_MARK2, SUP_MARK3, SUP_MARK4, SUP_MARK_COMMENT1, SUP_MARK_COMMENT2, SUP_MARK_COMMENT3, SUP_MARK_COMMENT4, SUP_COMMENT1, SUP_COMMENT2, SUP_COMMENT3) ' +
    'VALUES (:P_EDU_MORE_ID, :MARK1, :MARK2, :MARK3, :MARK4, :MCOMM1, :MCOMM2, :MCOMM3, :MCOMM4, :COMM1, :COMM2, :COMM3)';
    OraQuery1.ParamByName('P_EDU_MORE_ID').AsString := P_EDU_MORE_ID;
    OraQuery1.ParamByName('MARK1').AsString   := CB_SUP_Mark1.Text;
    OraQuery1.ParamByName('MARK2').AsString   := CB_SUP_Mark2.Text;
    OraQuery1.ParamByName('MARK3').AsString   := CB_SUP_Mark3.Text;
    OraQuery1.ParamByName('MARK4').AsString   := CB_SUP_Mark4.Text;
    OraQuery1.ParamByName('MCOMM1').AsString  := EditMarkComment1.Text;
    OraQuery1.ParamByName('MCOMM2').AsString  := EditMarkComment2.Text;
    OraQuery1.ParamByName('MCOMM3').AsString  := EditMarkComment3.Text;
    OraQuery1.ParamByName('MCOMM4').AsString  := EditMarkComment4.Text;
    OraQuery1.ParamByName('COMM1').AsString    := EditComment1.Text;
    OraQuery1.ParamByName('COMM2').AsString    := EditComment2.Text;
    OraQuery1.ParamByName('COMM3').AsString    := EditComment3.Text;
    OraQuery1.Execute;
    OraQuery1.Close;
    ShowMessage('Отправлено');
    FormMain.b3click();
    Visible := False;
  end else begin
     ShowMessage('Проставьте оценки');
  end;
end;

end.
