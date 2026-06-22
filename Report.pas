unit Report;

interface

uses
  Excel_TLB, Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Ora, DB, MemDS, DBAccess, ComObj, ActiveX, ComCtrls, DateUtils;

type
  TFormReport = class (TForm)
    Button1 : TButton;
    Label1 : TLabel;
    Label2 : TLabel;
    OraSession1 : TOraSession;
    OraQuery1 : TOraQuery;
    Label3 : TLabel;
    Button2 : TButton;
    Button3 : TButton;
    Button4 : TButton;
    ComboBox1 : TComboBox;
    Edit1 : TEdit;
    procedure Button1Click(Sender : TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormReport : TFormReport;

implementation

{$R *.dfm}

procedure TFormReport.Button1Click(Sender : TObject);
var
  date_start, date_end, SQL1, wrk_comment, sup_comment : String;
  Excel : Variant;
  row, column, count_mark_wrk, count_mark_sup, tmp, year: Integer;
  sum_mark_wrk, sum_mark_sup : Double;
begin
  year := StrToInt(Edit1.Text);
  case ComboBox1.ItemIndex of
    0 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,1,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,3,1)));
    end;
    1 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,4,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,6,1)));
    end;
    2 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,7,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,9,1)));
    end;
    3 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,10,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,12,1)));
    end;
    4 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,1,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,12,1)));
    end;
  else
  begin
    ShowMessage('Выберите квартал');
    Exit;
  end;
  end;
  if Edit1.Text = '' then
  begin
    ShowMessage('Выберите год');
    Exit;
  end;
  SQL1 := 'SELECT ' +
    '  emark.*, ' +
    '  pr_pack.fio_by_person_id(emore.pr_person_id) FIO, ' +
    '  emore.pr_edu_theme EDU_THEME, ' +
    '  einst.pr_edu_inst_name INST_NAME, ' +
    '  hr_staff_pack.staff_prof_name( ' +
    '    hr_staff_pack.get_staff_id_by_ncon( ' +
    '      pr_pack.ncon_id_by_person_id( ' +
    '        emore.pr_person_id, ' +
    '        pr_pack.firma_id_by_person(emore.pr_person_id, :p_date) ' +
    '        ), ' +
    '      :p_date ' +
    '    ) ' +
    '  ) PROF_NAME, ' +
    '  hr_staff_pack.sub_ord_staff( ' +
    '    hr_staff_pack.get_staff_id_by_ncon( ' +
    '      pr_pack.ncon_id_by_person_id( ' +
    '        emore.pr_person_id, ' +
    '        pr_pack.firma_id_by_person(emore.pr_person_id, :p_date) ' +
    '        ), ' +
    '      :p_date ' +
    '    ), ' +
    '    :p_date) SUP_STAFF_ID, ' +
    '  hr_staff_pack.staff_person_fio( ' +
    '    hr_staff_pack.sub_ord_staff( ' +
    '      hr_staff_pack.get_staff_id_by_ncon( ' +
    '        pr_pack.ncon_id_by_person_id( ' +
    '          emore.pr_person_id, ' +
    '          pr_pack.firma_id_by_person(emore.pr_person_id, :p_date) ' +
    '          ), ' +
    '        :p_date ' +
    '      ), ' +
    '      :p_date), ' +
    '    :p_date, 0) SUP_FIO, ' +
    '  hr_pack.dept_name(hr_staff_pack.get_dept_id_by_ncon(:p_ncon_id, :p_date)) DEPT_NAME ' +
    'FROM pr_edu_mark emark, pr_edu_more emore, pr_edu_inst einst ' +
    'WHERE ' +
    'emark.pr_edu_more_id = emore.pr_edu_more_id ' +
    'and einst.pr_edu_inst_id = emore.pr_edu_inst_id ';
  row := 1;
  column := 1;
  try
     // Создание COM-объекта Excel
    Excel := CreateOleObject('Excel.Application');
     // Выключение системных диалоговых окон
    Excel.DisplayAlerts := False;
     // Новая рабочая книга
    Excel.Workbooks.Add;

    Excel.Workbooks[1].Worksheets[1].Cells.Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells.Font.Name := 'Times New Roman';
    Excel.Workbooks[1].Worksheets[1].Cells.HorizontalAlignment := 2;
    Excel.Workbooks[1].Worksheets[1].Cells.VerticalAlignment := 2;
    Excel.Workbooks[1].Worksheets[1].Cells.WrapText := True;

    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'Результативность обучения персонала за '+ComboBox1.Text+' квартал '+Edit1.Text+' года';

    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 18;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Bold := True;
    Excel.Workbooks[1].Worksheets[1].Range['A1:D1'].Merge;


    row := 3;
    column := 1;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'Наименование' + sLineBreak + 'обучения/аттестации';
    column := 2;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'Учебный центр';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 3;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'ФИО сотрудника';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 4;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'ФИО руководителя';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 5;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'Должность' + sLineBreak + 'сотрудника';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 6;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'Дополнительные' + sLineBreak + 'пожелания работника';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 7;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'Дополнительные' + sLineBreak + 'пожелания руководителя';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 8;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'оценка' + sLineBreak + 'Работника';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';
    column := 9;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
      'оценка' + sLineBreak + 'Руководителя';
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Size := 12;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column].Font.Name := 'Times New Roman';

    Excel.Workbooks[1].Worksheets[1].Columns[1].ColumnWidth := 25;
    Excel.Workbooks[1].Worksheets[1].Columns[2].ColumnWidth := 18;
    Excel.Workbooks[1].Worksheets[1].Columns[3].ColumnWidth := 27;
    Excel.Workbooks[1].Worksheets[1].Columns[4].ColumnWidth := 27;
    Excel.Workbooks[1].Worksheets[1].Columns[5].ColumnWidth := 23;
    Excel.Workbooks[1].Worksheets[1].Columns[6].ColumnWidth := 25;
    Excel.Workbooks[1].Worksheets[1].Columns[7].ColumnWidth := 28;
    Excel.Workbooks[1].Worksheets[1].Columns[8].ColumnWidth := 12;
    Excel.Workbooks[1].Worksheets[1].Columns[9].ColumnWidth := 18;
    Excel.Workbooks[1].Worksheets[1].Columns[10].ColumnWidth := 9;

    Excel.Workbooks[1].Worksheets[1].Rows[3].RowHeight := 33;

    Excel.Workbooks[1].Worksheets[1].Rows[1].AutoFit;

    OraQuery1.SQL.Text := SQL1;
    OraQuery1.ParamByName('p_date').AsString := date_start;
    OraQuery1.Open;
    row := 4;
    while not OraQuery1.Eof do
    begin
      Excel.Workbooks[1].Worksheets[1].Cells[row, 1] := OraQuery1.FieldByName('EDU_THEME').AsString;
      Excel.Workbooks[1].Worksheets[1].Cells[row, 2] := OraQuery1.FieldByName('INST_NAME').AsString;
      Excel.Workbooks[1].Worksheets[1].Cells[row, 3] := OraQuery1.FieldByName('FIO').AsString;
      Excel.Workbooks[1].Worksheets[1].Cells[row, 4] := OraQuery1.FieldByName('SUP_FIO').AsString;
      Excel.Workbooks[1].Worksheets[1].Cells[row, 5] := OraQuery1.FieldByName('PROF_NAME').AsString;
      if not OraQuery1.FieldByName('WRK_MARK1').IsNull then
      begin
        tmp := (OraQuery1.FieldByName('WRK_MARK1').AsInteger +
          OraQuery1.FieldByName('WRK_MARK2').AsInteger +
          OraQuery1.FieldByName('WRK_MARK3').AsInteger +
          OraQuery1.FieldByName('WRK_MARK4').AsInteger +
          OraQuery1.FieldByName('WRK_MARK5').AsInteger);
        sum_mark_wrk := sum_mark_wrk + tmp / 5;
        Excel.Workbooks[1].Worksheets[1].Cells[row, 8] := tmp / 5;
        count_mark_wrk := count_mark_wrk + 1;
      end;
      if not OraQuery1.FieldByName('SUP_MARK1').IsNull then
      begin
        tmp := (OraQuery1.FieldByName('SUP_MARK1').AsInteger +
          OraQuery1.FieldByName('SUP_MARK2').AsInteger +
          OraQuery1.FieldByName('SUP_MARK3').AsInteger +
          OraQuery1.FieldByName('SUP_MARK4').AsInteger);
        sum_mark_sup := sum_mark_sup + tmp / 4;
        Excel.Workbooks[1].Worksheets[1].Cells[row, 9] := tmp / 4;
        count_mark_sup := count_mark_sup + 1;
      end;

      if not OraQuery1.FieldByName('WRK_COMMENT').IsNull then
      begin
        wrk_comment := OraQuery1.FieldByName('WRK_COMMENT').AsString;
      end;
      if not OraQuery1.FieldByName('WRK_MARK_COMMENT1').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('WRK_MARK_COMMENT1').AsString;
      end;
      if not OraQuery1.FieldByName('WRK_MARK_COMMENT2').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('WRK_MARK_COMMENT2').AsString;
      end;
      if not OraQuery1.FieldByName('WRK_MARK_COMMENT3').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('WRK_MARK_COMMENT3').AsString;
      end;
      if not OraQuery1.FieldByName('WRK_MARK_COMMENT4').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('WRK_MARK_COMMENT4').AsString;
      end;
      if not OraQuery1.FieldByName('WRK_MARK_COMMENT5').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('WRK_MARK_COMMENT5').AsString;
      end;
      Excel.Workbooks[1].Worksheets[1].Cells[row, 6] := wrk_comment;



      if not OraQuery1.FieldByName('SUP_COMMENT1').IsNull then
      begin
        wrk_comment := OraQuery1.FieldByName('SUP_COMMENT1').AsString;
      end;
      if not OraQuery1.FieldByName('SUP_COMMENT2').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('SUP_COMMENT2').AsString;
      end;
      if not OraQuery1.FieldByName('SUP_COMMENT3').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('SUP_COMMENT3').AsString;
      end;
      if not OraQuery1.FieldByName('SUP_MARK_COMMENT1').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('SUP_MARK_COMMENT1').AsString;
      end;
      if not OraQuery1.FieldByName('SUP_MARK_COMMENT2').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('SUP_MARK_COMMENT2').AsString;
      end;
      if not OraQuery1.FieldByName('SUP_MARK_COMMENT3').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('SUP_MARK_COMMENT3').AsString;
      end;
      if not OraQuery1.FieldByName('SUP_MARK_COMMENT4').IsNull then
      begin
        wrk_comment := wrk_comment + sLineBreak + OraQuery1.FieldByName('SUP_MARK_COMMENT4').AsString;
      end;
      Excel.Workbooks[1].Worksheets[1].Cells[row, 7] := sup_comment;



      wrk_comment := '';
      sup_comment := '';
      row := row + 1;
      OraQuery1.Next;
    end;
    OraQuery1.Close;
    Excel.Workbooks[1].Worksheets[1].Cells[row, 1] := 'ИТОГИ';
    Excel.Workbooks[1].Worksheets[1].Range['A' + IntToStr(row) + ':G' + IntToStr(row)].Merge;
    if count_mark_wrk > 0 then
    begin Excel.Workbooks[1].Worksheets[1].Cells[row, 8] := sum_mark_wrk / count_mark_wrk end;
    if count_mark_sup > 0 then
    begin Excel.Workbooks[1].Worksheets[1].Cells[row, 9] := sum_mark_sup / count_mark_sup end;
    Excel.Visible := True;
  except
    ShowMessage('Excel error');
  end;
end;

procedure TFormReport.Button2Click(Sender: TObject);
var
  date_start, date_end, SQL1 : String;
  MyDate, LastDay: TDateTime;
  y, m: Word;
  row, column, year : Integer;
  Excel : Variant;
begin
  year := StrToInt(Edit1.Text);
  case ComboBox1.ItemIndex of
    0 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,1,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,3,1)));
    end;
    1 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,4,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,6,1)));
    end;
    2 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,7,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,9,1)));
    end;
    3 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,10,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,12,1)));
    end;
    4 :
    begin
      date_start := FormatDateTime('dd.mm.yyyy', EncodeDate(year,1,1));
      date_end := FormatDateTime('dd.mm.yyyy', EndOfTheMonth(EncodeDate(year,12,1)));
    end;
  else
  begin
    ShowMessage('Выберите квартал');
    Exit;
  end;
  end;
  if Edit1.Text = '' then
  begin
    ShowMessage('Выберите год');
    Exit;
  end;
  SQL1 := 'SELECT ' +
'pr_pack.ncon_id_by_person_id(emore.pr_person_id, 2, :p_date_start) PR_NCON_ID, ' +
'pers.last_name LAST_NAME, ' +
'pers.first_name FIRST_NAME, ' +
'pers.midle_name MIDLE_NAME, ' +
'emore.pr_edu_theme PR_EDU_THEME, ' +
'emore.d_from "DATE" ' +
'FROM ' +
'orders.pr_edu_more emore, ' +
'orders.pr_edu_inst inst, ' +
'orders.pr_person pers ' +
'WHERE emore.d_from > :p_date_start ' +
'and emore.d_from < :p_date_end ' +
'and pers.pr_person_id = emore.pr_person_id ' +
'and inst.pr_edu_inst_id = emore.pr_edu_inst_id ' +
'and NOT EXISTS(SELECT emark.pr_edu_more_id FROM pr_edu_mark emark WHERE emore.pr_edu_more_id = emark.pr_edu_more_id)';
OraQuery1.SQL.Text := SQL1;
    OraQuery1.ParamByName('p_date_start').AsString := date_start;
OraQuery1.ParamByName('p_date_end').AsString := date_end;
    OraQuery1.Open;

    row := 1;
  column := 1;
  try
     // Создание COM-объекта Excel
    Excel := CreateOleObject('Excel.Application');
     // Выключение системных диалоговых окон
    Excel.DisplayAlerts := False;
     // Новая рабочая книга
    Excel.Workbooks.Add;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] := 'Контрактный'+sLineBreak+'номер';
    column := column + 1;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] := 'ФИО';
    column := column + 1;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] := 'Обучение';
    column := column + 1;
    Excel.Workbooks[1].Worksheets[1].Cells[row, column] := 'Дата';

    Excel.Workbooks[1].Worksheets[1].Columns[1].ColumnWidth := 13;
    Excel.Workbooks[1].Worksheets[1].Columns[2].ColumnWidth := 39;
    Excel.Workbooks[1].Worksheets[1].Columns[3].ColumnWidth := 48;
    Excel.Workbooks[1].Worksheets[1].Columns[4].ColumnWidth := 10;

    row := 2;
      while not OraQuery1.Eof do
    begin
    column := 1;
     Excel.Workbooks[1].Worksheets[1].Cells[row, column] := OraQuery1.FieldByName('PR_NCON_ID').AsString;
     column := column + 1;
     Excel.Workbooks[1].Worksheets[1].Cells[row, column] :=
     OraQuery1.FieldByName('LAST_NAME').AsString + ' ' + OraQuery1.FieldByName('FIRST_NAME').AsString + ' ' + OraQuery1.FieldByName('MIDLE_NAME').AsString     ;
     column := column + 1;
     Excel.Workbooks[1].Worksheets[1].Cells[row, column] := OraQuery1.FieldByName('PR_EDU_THEME').AsString;
     column := column + 1;
     Excel.Workbooks[1].Worksheets[1].Cells[row, column] := OraQuery1.FieldByName('DATE').AsString;
    row := row +1;
      OraQuery1.Next;
    end;
     Excel.Visible := True;
  except
    ShowMessage('Excel error');
  end;
end;

end.
