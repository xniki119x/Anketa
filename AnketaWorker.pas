unit AnketaWorker;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Ora, DB, MemDS, DBAccess, Main;

type
  TFormAnketaWorker = class(TForm)
    ButtonSend: TButton;
    CB_WRK_MARK1: TComboBox;
    CB_WRK_MARK2: TComboBox;
    CB_WRK_MARK3: TComboBox;
    CB_WRK_MARK4: TComboBox;
    CB_WRK_MARK5: TComboBox;
    LabelAssess1: TLabel;
    LabelAssessComment1: TLabel;
    EditMarkComment1: TEdit;
    LabelAssess2: TLabel;
    LabelAssessComment2: TLabel;
    EditMarkComment2: TEdit;
    LabelAssess3: TLabel;
    EditMarkComment3: TEdit;
    LabelAssessComment3: TLabel;
    LabelAssess4: TLabel;
    EditMarkComment4: TEdit;
    LabelAssess5: TLabel;
    EditMarkComment5: TEdit;
    LabelAssessComment5: TLabel;
    LabelComment: TLabel;
    EditComment: TEdit;
    LabelAssessComment4: TLabel;
    OraSession1: TOraSession;
    OraQuery1: TOraQuery;
    procedure ButtonSendClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    P_EDU_MORE_ID: String;
  end;

var
  FormAnketaWorker: TFormAnketaWorker;

implementation

{$R *.dfm}

procedure TFormAnketaWorker.ButtonSendClick(Sender: TObject);

begin
if ((not (CB_WRK_Mark1.Text = ''))
and (not (CB_WRK_Mark2.Text = ''))
and (not (CB_WRK_Mark3.Text = ''))
and (not (CB_WRK_Mark4.Text = ''))
and (not (CB_WRK_Mark5.Text = ''))) then
  begin
    OraQuery1.SQL.Text :=
    'MERGE INTO pr_edu_mark t '+
    'USING (SELECT :P_EDU_MORE_ID AS id FROM DUAL) s '+
    'ON (t.pr_edu_more_id = s.id) ' +
    'WHEN MATCHED THEN ' +
    'UPDATE SET ' +
    WRK_MARK1, WRK_MARK2, WRK_MARK3, WRK_MARK4, WRK_MARK5, WRK_MARK_COMMENT1, WRK_MARK_COMMENT2, WRK_MARK_COMMENT3, WRK_MARK_COMMENT4, WRK_MARK_COMMENT5, WRK_COMMENT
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
    'INSERT (pr_edu_more_id, WRK_MARK1, WRK_MARK2, WRK_MARK3, WRK_MARK4, WRK_MARK5, WRK_MARK_COMMENT1, WRK_MARK_COMMENT2, WRK_MARK_COMMENT3, WRK_MARK_COMMENT4, WRK_MARK_COMMENT5, WRK_COMMENT)'+' VALUES (:P_EDU_MORE_ID, :MARK1, :MARK2, :MARK3, :MARK4, :MARK5, :MCOMM1, :MCOMM2, :MCOMM3, :MCOMM4, :MCOMM5, :COMM)';
    OraQuery1.ParamByName('P_EDU_MORE_ID').AsString := P_EDU_MORE_ID;
    OraQuery1.ParamByName('MARK1').AsString   := CB_WRK_Mark1.Text;
    OraQuery1.ParamByName('MARK2').AsString   := CB_WRK_Mark2.Text;
    OraQuery1.ParamByName('MARK3').AsString   := CB_WRK_Mark3.Text;
    OraQuery1.ParamByName('MARK4').AsString   := CB_WRK_Mark4.Text;
    OraQuery1.ParamByName('MARK5').AsString   := CB_WRK_Mark5.Text;
    OraQuery1.ParamByName('MCOMM1').AsString  := EditMarkComment1.Text;
    OraQuery1.ParamByName('MCOMM2').AsString  := EditMarkComment2.Text;
    OraQuery1.ParamByName('MCOMM3').AsString  := EditMarkComment3.Text;
    OraQuery1.ParamByName('MCOMM4').AsString  := EditMarkComment4.Text;
    OraQuery1.ParamByName('MCOMM5').AsString  := EditMarkComment5.Text;
    OraQuery1.ParamByName('COMM').AsString    := EditComment.Text;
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
