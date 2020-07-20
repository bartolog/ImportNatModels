unit UMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkinsDefaultPainters,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, dxmdaset,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, cxClasses,
  cxGrid, NxColumns6, NxGridView6, NxControls6, NxCustomGrid6,
  NxVirtualGrid6, NxGrid6, AlphaCAMRouter_TLB, UniProvider, MySQLUniProvider,
  MemDS, DBAccess, Uni, cxContainer, cxTextEdit, cxMaskEdit, cxButtonEdit,
  Vcl.Menus, cxButtons, RzButton, UniDacVcl, Vcl.Mask, RzEdit, RzBtnEdt,
  RzCommon, RzForms;

type
  TSheetDimeCols = (dcModello = 0, dcVersione, dcQta, dcCodice, dcElem, dcVerso,
    dcTaglio, dcCodiceMateriale, dcMateriale, dcSpessore, dcRotazione, dcDoppio,
    dcLavorazioni, dcDataVariazione, dcDataModificaDxf, dcArea, dcPerimetro);
  TSchedaSheets = (ssInfo = 0, ssDime, ssPannelli, ssFerramenta, ssLavorazioni,
    ssVersioniComponenti);

  TSheetPannelliCols = (pcModello = 0, pcVersione, pcElemento, pcCodice, pcQta,
    pcDx, pcDy, pcDz, pcCodiceMateriale, pcMateriale, pcLavorazioni,
    pcdescComponente, pcDescFamiglia, pcDatavariazione);

  TMainForm = class(TForm)
    dlgOpen1: TOpenDialog;
    edtModello: TEdit;
    lblModello: TLabel;
    lblSchedaTecnica: TLabel;
    lblPercorsofilesdxf: TLabel;
    actmgr1: TActionManager;
    MySQLUniProvider1: TMySQLUniProvider;
    UniConnection1: TUniConnection;
    qryInsertParti: TUniQuery;
    qryInsVersioni: TUniQuery;
    qryInsAggancio: TUniQuery;
    qryGetIdFusto: TUniQuery;
    qryGetIdParte: TUniQuery;
    qryInsFasiLav: TUniQuery;
    edtFileScheda: TcxButtonEdit;
    btnGO: TRzBitBtn;
    RzBitBtn1: TRzBitBtn;
    UniConnectDialog1: TUniConnectDialog;
    spEliminaModello: TUniStoredProc;
    edtOutPutFolder: TRzButtonEdit;
    FileOpenDialog1: TFileOpenDialog;
    edtPathDime: TRzButtonEdit;
    lblOutPut: TLabel;
    btnSchedaTecnica: TRzBitBtn;
    RzFormState1: TRzFormState;
    RzRegIniFile1: TRzRegIniFile;
    chkAggiorna: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFileSchedaClick(Sender: TObject);
    procedure edtPathDimeClick(Sender: TObject);
    procedure btnGOClick(Sender: TObject);
    procedure RzBitBtn1Click(Sender: TObject);
    procedure RzButtonEdit1Click(Sender: TObject);
    procedure btnSchedaTecnicaClick(Sender: TObject);
    procedure RzFormState1SaveState(Sender: TObject);
    procedure RzFormState1RestoreState(Sender: TObject);
    procedure chkAggiornaClick(Sender: TObject);
  private
    { Private declarations }
    alphacam: IAlphaCamApp;
    procedure LeggiScheda;
    procedure PulisciDime;
    procedure CopiaDxf(srcdxf1, destdxf2: string);
    procedure CreaSchedaTecnica;
    procedure RegistraModello;
    procedure EsportaInExcel;
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses
  LibXL, UModello, UMaterialeMapping, Winapi.ShellAPI;

{$R *.dfm}

procedure DeleteDirectory(const Name: string);
var
  F: TSearchRec;
begin
  if FindFirst(Name + '\*', faAnyFile, F) = 0 then
  begin
    try
      repeat
        if (F.Attr and faDirectory <> 0) then
        begin
          if (F.Name <> '.') and (F.Name <> '..') then
          begin
            DeleteDirectory(Name + '\' + F.Name);
          end;
        end
        else
        begin
          DeleteFile(Name + '\' + F.Name);
        end;
      until FindNext(F) <> 0;
    finally
      FindClose(F);
    end;
    RemoveDir(Name);
  end;
end;

{ =============================================================
  Quick and dirty copying using the CopyFrom method of TStream.
  ============================================================= }
procedure FileCopy(const FSrc, FDst: string);
var
  sStream, dStream: TFileStream;
begin
  sStream := TFileStream.Create(FSrc, fmOpenRead);
  try
    dStream := TFileStream.Create(FDst, fmCreate);
    try
      { Forget about block reads and writes, just copy
        the whole darn thing. }
      dStream.CopyFrom(sStream, 0);
    finally
      dStream.Free;
    end;
  finally
    sStream.Free;
  end;
end;

procedure TMainForm.btnSchedaTecnicaClick(Sender: TObject);
begin
  EsportaInExcel;
  ShowMessage('Tutt a'' post');
end;

procedure TMainForm.chkAggiornaClick(Sender: TObject);
begin
         // aggiungere le funzionalità per effettuare l'aggiornamento
end;

procedure TMainForm.CopiaDxf(srcdxf1, destdxf2: string);
begin
  // todo : CopiaDxf
  FileCopy(srcdxf1, destdxf2);

end;

procedure TMainForm.CreaSchedaTecnica;
begin
  // todo: Creare scheda tecnica
end;

procedure TMainForm.edtFileSchedaClick(Sender: TObject);
begin
  with dlgOpen1 do
    if Execute then
      (Sender as TcxButtonEdit).Text := FileName;

end;

procedure TMainForm.edtPathDimeClick(Sender: TObject);
begin
  with dlgOpen1 do
    if Execute then
      (Sender as TcxButtonEdit).Text := ExtractFilePath(FileName);
end;

procedure TMainForm.EsportaInExcel;
var
  b: TBook;
  s: TSheet;
  n, m, v: RawByteString;
  Font: TFont;
  Frt: TFormat;
  i, j, r, c, p: Integer;

begin
  LeggiScheda;
  b := TXmlBook.Create;

  try
    b.setKey('Roentgen', 'windows-2f292d0502caea0f69b66e64a3k4o6ef');

    Font := b.addFont;
    Font.size := 12;
    Font.Name := 'Arial';
    Font.bold := True;

    Frt := b.addFormat();
    Frt.alignH := ALIGNH_CENTER;
    Frt.setBorder(BORDERSTYLE_THIN);
    Frt.setBorderColor(COLOR_BLACK);
    Frt.Font := Font;

    n := edtModello.Text;

    s := b.addSheet(PAnsiChar(n));

    n := 'Scheda Tecnica NATUZZI mod.' + edtModello.Text;
    s.writeStr(0, 3, PAnsiChar(n), Frt);

    c := 1;
    for i := 0 to Modello.ContaVersioni - 1 do
    begin
      if not(Modello.Versioni[i].Gemello) then
      begin
        r := 2;
        Modello.Versioni[i].OrinaxMateriale;

        v := Modello.GetVersioniGemelle(Modello.Versioni[i].Codice);
        if v <> '' then
          v := Modello.Versioni[i].CodiceVersione + '_' + Trim(v)
        else
          v := Modello.Versioni[i].CodiceVersione;

        s.writeStr(r, c, PAnsiChar(v), Frt);
        s.setMerge(r, r, c, c + 3);

        inc(r);

        for j := 0 to Modello.Versioni[i].ContaAgganci - 1 do
        begin
          if Modello.Versioni[i].Agganci[j].Parte.AlphaFile = '' then
          begin
            with Modello.Versioni[i].Agganci[j] do
            begin
              if CompareText(m, Parte.Materiale) <> 0 then
              begin
                m := Parte.Materiale;
                s.writeStr(r, c, PAnsiChar(m), Frt);
                s.setMerge(r, r, c, c + 3);
                inc(r);
                p := Modello.Versioni[i].ContaxMateriale(m, cmNonSagomati);

                // n := m+'_'+Modello.Versioni[i].CodiceVersione;
                s.setNamedRange(PAnsiChar(m + '_' + v), r, r + p - 1, c, c + 2);

              end;

              s.writeNum(r, c, Qta);
              s.writeNum(r, c + 1, 0);
              n := Format('%.1fX%.1fX%.1fX%s ', [Parte.Lx / 10, Parte.Ly / 10,
                Parte.Spessore / 10, Parte.Descrizione + ' ' +
                Parte.Lavorazioni]);
              // n := Parte.Lx.ToString+'X'+Parte.Ly.ToString+'X'+Parte.Spessore.ToString+'X'+Parte.Descrizione+' '+Parte.Lavorazioni;
              s.writeStr(r, c + 2, PAnsiChar(n));

              inc(r);

            end;

          end;

        end;
        inc(c, 7);
      end;

    end;

    n := edtOutPutFolder.Text + '\Nat' + edtModello.Text + '.xlsx';
    b.save(PAnsiChar(n));
    ShellExecute(0, 'open', PWideChar(n), nil, nil, SW_SHOW);

  finally
    Font.Free;
    Frt.Free;
    s.Free;
    b.Free;
  end;

end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  alphacam := CoApp.Create;
  UniConnection1.Connected := True;

end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  frmMaterialeMapping.RzFormState1RestoreState
    (frmMaterialeMapping.RzFormState1);
end;

procedure TMainForm.LeggiScheda;
var
  b: TBook;
  s, s1, s2, s3: TSheet;
  sc: AnsiString;
  v: string;
  i, r, r1, c, iv, cv, c1: Integer;
  v1: TVersione;
  a: Taggancio;
  p: TParte;
  av: TArray<String>;
  atv: TArray<TVersione>;
begin

  if not FileExists(edtFileScheda.Text) then
    Abort;

  Modello.EliminaTutto;

  sc := edtFileScheda.Text;

  b := TXmlBook.Create;
  try
    b.setKey('Roentgen', 'windows-2f292d0502caea0f69b66e64a3k4o6ef');
    b.load(PAnsiChar(sc));
    s := b.getSheet(Integer(ssInfo));
    s1 := b.getSheet(Integer(ssDime));
    s2 := b.getSheet(Integer(ssPannelli));
    s3 := b.getSheet(Integer(ssLavorazioni));

    i := 1; // riga scheda info
    r := 1; // riga scheda dime
    r1 := 1; // riga scheda dime

    c := 0; // conterà le dime e sarà utilizzato per creare il codice
    c1 := 500;
    cv := 0;
    while s.readStr(i, 0) <> '' do
    begin

      v := s.readStr(i, 1); // stringa versione che può essere 000/002

      av := v.Split(['/']);
      SetLength(atv, Length(av));

      for iv := Low(av) to High(av) do
      begin

        atv[iv] := TVersione.Create('101' + edtModello.Text + av[iv]);
        atv[iv].Gemello := iv > 0; // per le versioni successive
        if atv[iv].Gemello then
          atv[iv].GemmelloDi := atv[0].Codice;

        // ,quelle uguali, prop Gemello è true così evito il problema di
        // distruggere gli agganci già distrtutti dalla precedente versione
        // evitando l'errore access violation

        atv[iv].Modello := edtModello.Text;
        atv[iv].CodiceCliente := '101';
        Modello.Versioni[cv] := atv[iv];

        inc(cv);
      end;
      v := av[0];
      v1 := atv[0];
      // legge le dime sagomate
      while (s1.readStr(r, Integer(dcVersione)) <> '') and
        (v = s1.readStr(r, Integer(dcVersione))) do
      begin

        // cerca parte già agganciata tramite codice originale
        a := v1.GetAggancioByCodiceParte(s1.readStr(r, Integer(dcCodice)));

        if Assigned(a) then
        begin
          a.Qta := a.Qta + s1.readNum(r, Integer(dcQta));

        end
        else
        begin

          a := Taggancio.Create;
          a.Qta := s1.readNum(r, Integer(dcQta));

          // lo metto nella lista delle parti del modello
          if not Modello.IsThereThisPart(s1.readStr(r, Integer(dcCodice))) then
          begin
            p := TParte.Create;
            inc(c);

            p.Codice := edtModello.Text + '_' + c.ToString;
            p.CodiceOriginale := s1.readStr(r, Integer(dcCodice));;
            p.Descrizione := s1.readStr(r, Integer(dcElem));
            p.Materiale := s1.readStr(r, Integer(dcMateriale));

            p.Materiale :=
              Trim(Copy(p.Materiale, 1, Pos(' ', p.Materiale) - 1));

            if frmMaterialeMapping.GetMappedMaterial(p.Materiale) <> '' then
              p.Materiale := frmMaterialeMapping.GetMappedMaterial(p.Materiale);

            p.Materiale := LowerCase(p.Materiale);

            p.Spessore := trunc(s1.readNum(r, Integer(dcSpessore)));

           // p.Spessore := Trunc(s2.readNum(r1, Integer(pcDz)));

            if CompareText(p.Materiale, 'cartoncino') = 0 then
              p.Spessore := 1.3;

            p.Area := s1.readNum(r, Integer(dcArea)) / 1000000;
            p.Perimetro := s1.readNum(r, Integer(dcPerimetro)) / 1000;
            p.Dxffile := edtPathDime.Text + '\' + p.CodiceOriginale + '.dxf';
            p.AlphaFile := '\Nat' + edtModello.Text + '\' + p.Materiale + '\' +
              p.Codice + '.ard';
            p.Tag := c;
            p.CodiceCliente := '101';
            p.Modello := edtModello.Text;
            if CompareText(p.Materiale, 'abete') <> 0 then
              p.CodLavFase1 := '01'
            else
              p.CodLavFase1 := '03';

            a.Parte := p;
            Modello.AddPart(p);
          end
          else
          begin
            a.Parte := Modello.GetPartByCodiceOriginale
              (s1.readStr(r, Integer(dcCodice)));

          end;

          for iv := Low(atv) to High(atv) do
            atv[iv].Aggiungi_Aggancio(a);

        end;

        inc(r);
      end;

      // legge i pannelli ( dime non sagomate)
      while (s2.readStr(r1, Integer(pcVersione)) <> '') and
        (v = s2.readStr(r1, Integer(pcVersione))) do
      begin

        // cerca parte già agganciata tramite codice originale

        a := v1.GetAggancioByCodiceParte(s2.readStr(r1, Integer(dcCodice)));

        if Assigned(a) then
        begin

          // se c'è già una parte agganciata con questo codice
          // allora verifica che in caso di dima sagomata aggiorna le dimensioni
          // in quanto è già agganciata con la giusta qta ...aggiorna solo le diemnsioni
          // lunghezza e larghezza per il taglio ...nell'altro caso aggiorna la qta aumentandola

          if a.Parte.Dxffile <> '' then
          begin
            a.Parte.Lx := s2.readNum(r1, Integer(pcDx));
            a.Parte.Ly := s2.readNum(r1, Integer(pcDy));

          end
          else
            a.Qta := a.Qta + s2.readNum(r1, Integer(pcQta));

        end
        else
        begin
          a := Taggancio.Create;
          a.Qta := s2.readNum(r1, Integer(pcQta));

          if not Modello.IsThereThisPart(s2.readStr(r1, Integer(pcCodice))) then
          begin
            p := TParte.Create;
            inc(c1);

            p.Codice := edtModello.Text + '_' + c1.ToString;
            p.CodiceOriginale := s2.readStr(r1, Integer(pcCodice));
            p.Descrizione := s2.readStr(r1, Integer(pcElemento));
            p.Materiale := s2.readStr(r1, Integer(pcMateriale));
            p.Materiale := Copy(p.Materiale, 1, Pos(' ', p.Materiale) - 1);
            if frmMaterialeMapping.GetMappedMaterial(p.Materiale) <> '' then
              p.Materiale := frmMaterialeMapping.GetMappedMaterial(p.Materiale);

            p.Materiale := LowerCase(p.Materiale);

            p.Spessore := Trunc(s2.readNum(r1, Integer(pcDz)));

            if CompareText(p.Materiale, 'cartoncino') = 0 then
              p.Spessore := 1.3;

            p.Lx := s2.readNum(r1, Integer(pcDx));
            p.Ly := s2.readNum(r1, Integer(pcDy));
            p.Area := p.Lx * 0.001 * p.Ly * 0.001;
            p.Perimetro := (p.Lx + p.Ly ) * 2 * 0.001;
            p.CodiceCliente := '101';
            p.Modello := edtModello.Text;
            p.Tag := c1;

            if (CompareText(p.Materiale, 'abete') = 0) or
              (CompareText(p.Materiale, 'faggio') = 0) then
              p.CodLavFase1 := '03'
            else
              p.CodLavFase1 := '02';

            a.Parte := p;
            Modello.AddPart(p);

          end
          else
          begin
            a.Parte := Modello.GetPartByCodiceOriginale
              (s2.readStr(r1, Integer(pcCodice)))
          end;

          for iv := Low(atv) to High(atv) do
            atv[iv].Aggiungi_Aggancio(a);

          // lo metto nella lista delle parti del modello

        end;

        inc(r1);
      end;

      inc(i); // incrementa l'indice delle versioni

    end;

    // imposta le lavorazioni
    r1 := 1;
    while (s3.readStr(r1, 0) <> '') do
    begin
      v := s3.readStr(r1, 0);
      p := Modello.GetPartByCodiceOriginale(v);
      if p <> nil then
        p.Lavorazioni := s3.readStr(r1, 2) + ' ' + s3.readStr(r1, 3);

      inc(r1);
    end;

    // ShowMessage
    // (Format('Sono state create %d versioni con un totale di %d parti ',
    // [Modello.ContaVersioni, Modello.ContaParti]));

  finally
    s.Free;
    s1.Free;
    s2.Free;
    s3.Free;
    b.Free;
  end;

end;

procedure TMainForm.btnGOClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    spEliminaModello.ParamByName('inModello').AsString := edtModello.Text;
    spEliminaModello.ParamByName('inCodiceCliente').AsString := '101';
    spEliminaModello.ExecProc;

    Modello.Nome := edtModello.Text ;

    LeggiScheda;
    Modello.OrdinaPartiXMateriale;
    PulisciDime;
    RegistraModello;
    ShowMessage('Procedura terminata !!!');
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TMainForm.PulisciDime;
var
  i,J: Integer;
  vtMissing: OleVariant;
  vCodice, vMateriale, vSpessore: Variant;
  r : string;
  a : TArray<string>;
begin

  if DirectoryExists(edtOutPutFolder.Text + '\Nat' + edtModello.Text) then
    DeleteDirectory(edtOutPutFolder.Text + '\Nat' + edtModello.Text);
  MkDir(edtOutPutFolder.Text + '\Nat' + edtModello.Text);
  // crea la cartella modello

  TvarData(vtMissing).VType := varError;


  alphacam.New;


  alphacam.CadInputSettings.InputText := True;

  for i := 0 to Modello.ContaParti - 1 do
  begin
    if FileExists(Modello.Parti[i].Dxffile) then
    begin
      alphacam.OpenDxfFile(Modello.Parti[i].Dxffile, True);

      if not DirectoryExists(edtOutPutFolder.Text + '\Nat' + edtModello.Text +
        '\' + Modello.Parti[i].Materiale) then
        MkDir(edtOutPutFolder.Text + '\Nat' + edtModello.Text + '\' +
          Modello.Parti[i].Materiale);

      FileCopy(Modello.Parti[i].Dxffile, edtOutPutFolder.Text + '\Nat' +
        edtModello.Text + '\' + Modello.Parti[i].Materiale + '\' +
        extractfilename(Modello.Parti[i].Dxffile));
      // chiamare la macro per pulire il dxf. parametri : nome file codice_dima (es. 1806_1) materiale-spessore

      alphacam.run('Artigianato.NatuzziUtility.EliminaLayersInutili', vtMissing,
        vtMissing, vtMissing, vtMissing, vtMissing, vtMissing, vtMissing,
        vtMissing);
      vCodice := Modello.Parti[i].Codice;
      vMateriale := Modello.Parti[i].Materiale;
      vSpessore := Modello.Parti[i].Spessore;
      alphacam.run('Artigianato.NatuzziUtility.SetDatiSagoma', vCodice,
        vMateriale, vSpessore, i+1000 , vtMissing, vtMissing, vtMissing,
        vtMissing);

      alphacam.ActiveDrawing.ZoomAll;

      r := alphacam.run('Artigianato.NatuzziUtility.GetRectXY', vtMissing,
        vtMissing, vtMissing, vtMissing, vtMissing, vtMissing, vtMissing,
        vtMissing);


      a := r.Split([';']);
      if Length(a) = 2 then
      begin
          Modello.Parti[i].Lx := a[0].ToDouble;
          Modello.Parti[i].Ly := a[1].ToDouble;

      end;



      alphacam.ActiveDrawing.ZoomAll;

      for J := 0 to 100000000000 do ;



      alphacam.ActiveDrawing.SaveAs(edtOutPutFolder.Text + '\Nat' +
        edtModello.Text + '\' + Modello.Parti[i].Materiale + '\' + Modello.Parti
        [i].Codice + '.ard');

    end;

  end;

end;

procedure TMainForm.RegistraModello;
var
  i, j: Integer;
begin
  // todo: registrare nel database il modello

  for i := 0 to Modello.ContaVersioni - 1 do
  begin
    qryInsVersioni.Close;
    qryInsVersioni.ParamByName('P_CodiceCliente').Value := Modello.Versioni[i]
      .CodiceCliente;
    qryInsVersioni.ParamByName('P_Codice').Value := Modello.Versioni[i].Codice;
    qryInsVersioni.ParamByName('P_Modello').Value :=
      Modello.Versioni[i].Modello;
    qryInsVersioni.ParamByName('P_Codice_originale').Value :=
      Modello.Versioni[i].Codice;
    qryInsVersioni.ParamByName('P_Descrizione').Value := Modello.Versioni[i]
      .Descrizione;
    qryInsVersioni.ExecSQL;
  end;

  for i := 0 to Modello.ContaParti - 1 do
  begin
    qryInsertParti.Close;

    qryInsertParti.ParamByName('P_Codice').Value := Modello.Parti[i].Codice;
    qryInsertParti.ParamByName('P_CodiceCliente').Value :=
      Modello.Parti[i].CodiceCliente;
    qryInsertParti.ParamByName('P_Modello').Value := Modello.Parti[i].Modello;
    qryInsertParti.ParamByName('P_Descrizione').Value :=
      Modello.Parti[i].Descrizione;
    qryInsertParti.ParamByName('P_Materiale').Value :=
      Modello.Parti[i].Materiale;
    qryInsertParti.ParamByName('P_Spessore').Value := Modello.Parti[i].Spessore;
    qryInsertParti.ParamByName('P_AlphacamFile').Value :=
      Modello.Parti[i].AlphaFile;
    qryInsertParti.ParamByName('P_Lunghezza').Value := Modello.Parti[i].Lx;
    qryInsertParti.ParamByName('P_Larghezza').Value := Modello.Parti[i].Ly;
    qryInsertParti.ParamByName('P_Area').Value := Modello.Parti[i].Area;
    qryInsertParti.ParamByName('P_Perimetro').Value :=
      Modello.Parti[i].Perimetro;
    qryInsertParti.ParamByName('P_Tag').Value := Modello.Parti[i].Tag;
    qryInsertParti.ParamByName('P_codice_parte_cliente').Value :=
      Modello.Parti[i].CodiceOriginale;

    qryInsertParti.ExecSQL;
  end;

  for i := 0 to Modello.ContaVersioni - 1 do
  begin
    qryGetIdFusto.Close;
    qryGetIdFusto.ParamByName('p_codicecliente').Value := Modello.Versioni[i]
      .CodiceCliente;
    qryGetIdFusto.ParamByName('p_codice').Value := Modello.Versioni[i].Codice;
    qryGetIdFusto.ParamByName('p_modello').Value := Modello.Versioni[i].Modello;
    qryGetIdFusto.Open;

    Modello.Versioni[i].IdFusto := qryGetIdFusto.Fields[0].AsInteger;
  end;

  for i := 0 to Modello.ContaParti - 1 do
  begin
    qryGetIdParte.Close;
    qryGetIdParte.ParamByName('p_codicecliente').Value :=
      Modello.Parti[i].CodiceCliente;
    qryGetIdParte.ParamByName('p_codice').Value := Modello.Parti[i].Codice;
    qryGetIdParte.ParamByName('p_modello').Value := Modello.Parti[i].Modello;
    qryGetIdParte.Open;

    Modello.Parti[i].IdParte := qryGetIdParte.Fields[0].AsInteger;
  end;

  // registra le fasi di lavorazione
  for i := 0 to Modello.ContaParti - 1 do
  begin
    if Modello.Parti[i].AlphaFile <> '' then
      qryInsFasiLav.Close;
    qryInsFasiLav.ParamByName('P_IdParte').Value := Modello.Parti[i].IdParte;
    qryInsFasiLav.ParamByName('p_numero_fase').Value := 1;
    qryInsFasiLav.ParamByName('p_Codice_lavorazione').Value :=
      Modello.Parti[i].CodLavFase1;
    qryInsFasiLav.ParamByName('p_Nota').Value := Modello.Parti[i].NotaLav;
    qryInsFasiLav.ExecSQL;

    if Modello.Parti[i].Lavorazioni <> '' then
    begin

      qryInsFasiLav.Close;
      qryInsFasiLav.ParamByName('P_IdParte').Value := Modello.Parti[i].IdParte;
      qryInsFasiLav.ParamByName('p_numero_fase').Value := 2;
      qryInsFasiLav.ParamByName('p_Codice_lavorazione').Value := '09';
      qryInsFasiLav.ParamByName('p_Nota').Value := Modello.Parti[i].Lavorazioni;
      qryInsFasiLav.ExecSQL;

    end;

  end;

  for i := 0 to Modello.ContaVersioni - 1 do
    for j := 0 to Modello.Versioni[i].ContaAgganci - 1 do
    begin
      qryInsAggancio.Close;
      qryInsAggancio.ParamByName('P_idFusto').Value :=
        Modello.Versioni[i].IdFusto;
      qryInsAggancio.ParamByName('P_IdParte').Value := Modello.Versioni[i]
        .Agganci[j].Parte.IdParte;
      qryInsAggancio.ParamByName('P_Qta').Value := Modello.Versioni[i]
        .Agganci[j].Qta;
      qryInsAggancio.ExecSQL;

    end;

end;

procedure TMainForm.RzBitBtn1Click(Sender: TObject);
begin
  frmMaterialeMapping.ShowModal;
end;

procedure TMainForm.RzButtonEdit1Click(Sender: TObject);
begin
  if FileOpenDialog1.Execute then
    (Sender as TRzButtonEdit).Text := FileOpenDialog1.FileName;

end;

procedure TMainForm.RzFormState1RestoreState(Sender: TObject);
begin
  with RzRegIniFile1 do
  begin
    edtModello.Text := ReadString('LastModel', 'Modello', '');
    edtFileScheda.Text := ReadString('LastModel', 'PathScheda', '');

    edtPathDime.Text := ReadString('LastModel', 'PathDxf', '');
    edtOutPutFolder.Text := ReadString('LastModel', 'PathOutPut', '');

  end;

end;

procedure TMainForm.RzFormState1SaveState(Sender: TObject);
begin
  with RzRegIniFile1 do
  begin
    WriteString('LastModel', 'Modello', edtModello.Text);
    WriteString('LastModel', 'PathScheda', edtFileScheda.Text);
    WriteString('LastModel', 'PathDxf', edtPathDime.Text);
    WriteString('LastModel', 'PathOutPut', edtOutPutFolder.Text);

  end;
end;

end.
