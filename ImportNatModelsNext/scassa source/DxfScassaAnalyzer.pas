unit DxfScassaAnalyzer;

interface

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  System.Generics.Collections,
  DxfParser;

type
  TScassaStatus = (
    ssNoScassa,
    ssValid,
    ssFixed,
    ssError
  );

  TScassaResult = record
    FileName: string;
    OutputFile: string;

    Status: TScassaStatus;
    HasScassa: Boolean;
    ScassaTextCount: Integer;

    LineCount: Integer;
    ArcCount: Integer;
    OtherEntityCount: Integer;
    FixedEntities: Integer;

    Message: string;

    procedure Clear;
    function StatusText: string;
    function ToLogLine: string;
  end;

  TDxfScassaAnalyzer = class
  private
    class function IsScassaText(const S: string): Boolean; static;
    class function EntityIsAllowedScassaGeometry(Ent: TDxfEntity): Boolean; static;

    class procedure CountScassaLayerEntities(
      const Doc: TDxfDocument;
      const LayerName: string;
      var LineCount: Integer;
      var ArcCount: Integer;
      var OtherEntityCount: Integer); static;

    class function MarkExtraScassaLayerEntities(
      const Doc: TDxfDocument;
      const LayerName: string): Integer; static;
  public
    class function Analyze(
      const FileName: string;
      const LayerName: string = 'TESTO';
      const Tol: Double = 0.001): TScassaResult; static;

    class function CheckAndFix(
      const InputFile: string;
      const OutputFile: string;
      const LayerName: string = 'TESTO';
      const Tol: Double = 0.001): TScassaResult; static;
  end;

implementation

uses
  System.Math;

{ TScassaResult }

procedure TScassaResult.Clear;
begin
  Self := Default(TScassaResult);
  Status := ssNoScassa;
end;

function TScassaResult.StatusText: string;
begin
  case Status of
    ssNoScassa: Result := 'NO_SCASSA';
    ssValid: Result := 'VALID';
    ssFixed: Result := 'FIXED';
    ssError: Result := 'ERROR';
  else
    Result := 'UNKNOWN';
  end;
end;

function TScassaResult.ToLogLine: string;
begin
  Result := Format(
    '%s;Scassa=%s;Status=%s;Text=%d;Linee=%d;Archi=%d;Altre=%d;Corrette=%d;%s',
    [
      ExtractFileName(FileName),
      BoolToStr(HasScassa, True),
      StatusText,
      ScassaTextCount,
      LineCount,
      ArcCount,
      OtherEntityCount,
      FixedEntities,
      Message
    ]);
end;

{ TDxfScassaAnalyzer }

class function TDxfScassaAnalyzer.IsScassaText(const S: string): Boolean;
begin
  Result := Pos('SCASSA', UpperCase(S)) > 0;
end;

class function TDxfScassaAnalyzer.EntityIsAllowedScassaGeometry(Ent: TDxfEntity): Boolean;
begin
  Result := (Ent is TDxfLine) or (Ent is TDxfArc) or (Ent is TDxfText);
end;

class procedure TDxfScassaAnalyzer.CountScassaLayerEntities(
  const Doc: TDxfDocument;
  const LayerName: string;
  var LineCount: Integer;
  var ArcCount: Integer;
  var OtherEntityCount: Integer);
var
  Ent: TDxfEntity;
begin
  LineCount := 0;
  ArcCount := 0;
  OtherEntityCount := 0;

  for Ent in Doc.Entities do
  begin
    if not DxfSameText(Ent.Layer, LayerName) then
      Continue;

    if Ent is TDxfLine then
      Inc(LineCount)
    else if Ent is TDxfArc then
      Inc(ArcCount)
    else if (Ent is TDxfText) and IsScassaText(TDxfText(Ent).Text) then
      Continue
    else
      Inc(OtherEntityCount);
  end;
end;

class function TDxfScassaAnalyzer.MarkExtraScassaLayerEntities(
  const Doc: TDxfDocument;
  const LayerName: string): Integer;
var
  Ent: TDxfEntity;
  LinesToKeep: Integer;
  ArcsToKeep: Integer;
begin
  Result := 0;
  LinesToKeep := 2;
  ArcsToKeep := 1;

  for Ent in Doc.Entities do
  begin
    if not DxfSameText(Ent.Layer, LayerName) then
      Continue;

    if Ent is TDxfLine then
    begin
      if LinesToKeep > 0 then
        Dec(LinesToKeep)
      else
      begin
        Ent.Deleted := True;
        Inc(Result);
      end;
    end
    else if Ent is TDxfArc then
    begin
      if ArcsToKeep > 0 then
        Dec(ArcsToKeep)
      else
      begin
        Ent.Deleted := True;
        Inc(Result);
      end;
    end
    else if not EntityIsAllowedScassaGeometry(Ent) then
    begin
      Ent.Deleted := True;
      Inc(Result);
    end;
  end;
end;

class function TDxfScassaAnalyzer.Analyze(
  const FileName: string;
  const LayerName: string;
  const Tol: Double): TScassaResult;
var
  Doc: TDxfDocument;
  Ent: TDxfEntity;
begin
  Result.Clear;
  Result.FileName := FileName;

  if not TFile.Exists(FileName) then
  begin
    Result.Status := ssError;
    Result.Message := 'File non trovato';
    Exit;
  end;

  try
    Doc := TDxfDocument.LoadFromFile(FileName);
    try
      for Ent in Doc.Entities do
        if (Ent is TDxfText) and IsScassaText(TDxfText(Ent).Text) then
          Inc(Result.ScassaTextCount);

      Result.HasScassa := Result.ScassaTextCount > 0;

      if not Result.HasScassa then
      begin
        Result.Status := ssNoScassa;
        Result.Message := 'Nessuna scassa';
        Exit;
      end;

      CountScassaLayerEntities(Doc, LayerName, Result.LineCount,
        Result.ArcCount, Result.OtherEntityCount);

      if (Result.LineCount = 2) and (Result.ArcCount = 1) and
        (Result.OtherEntityCount = 0) then
      begin
        Result.Status := ssValid;
        Result.Message := 'Scassa OK: layer con 2 linee e 1 arco';
      end
      else
      begin
        Result.Status := ssFixed;
        Result.Message := 'Scassa da correggere: layer diverso da 2 linee e 1 arco';
      end;
    finally
      Doc.Free;
    end;
  except
    on E: Exception do
    begin
      Result.Status := ssError;
      Result.Message := E.Message;
    end;
  end;
end;

class function TDxfScassaAnalyzer.CheckAndFix(
  const InputFile: string;
  const OutputFile: string;
  const LayerName: string;
  const Tol: Double): TScassaResult;
var
  Doc: TDxfDocument;
  Ent: TDxfEntity;
begin
  Result.Clear;
  Result.FileName := InputFile;
  Result.OutputFile := OutputFile;

  if not TFile.Exists(InputFile) then
  begin
    Result.Status := ssError;
    Result.Message := 'File non trovato';
    Exit;
  end;

  try
    Doc := TDxfDocument.LoadFromFile(InputFile);
    try
      for Ent in Doc.Entities do
        if (Ent is TDxfText) and IsScassaText(TDxfText(Ent).Text) then
          Inc(Result.ScassaTextCount);

      Result.HasScassa := Result.ScassaTextCount > 0;

      if not Result.HasScassa then
      begin
        Result.Status := ssNoScassa;
        Result.Message := 'Nessuna scassa';
        Exit;
      end;

      CountScassaLayerEntities(Doc, LayerName, Result.LineCount,
        Result.ArcCount, Result.OtherEntityCount);

      if (Result.LineCount = 2) and (Result.ArcCount = 1) and
        (Result.OtherEntityCount = 0) then
      begin
        if not DxfSameText(InputFile, OutputFile) then
        begin
          ForceDirectories(ExtractFileDir(OutputFile));
          Doc.SaveToFile(OutputFile);
        end;

        Result.Status := ssValid;
        Result.Message := 'Scassa OK: layer con 2 linee e 1 arco';
      end
      else
      begin
        Result.FixedEntities := MarkExtraScassaLayerEntities(Doc, LayerName);
        ForceDirectories(ExtractFileDir(OutputFile));
        Doc.SaveToFile(OutputFile);
        CountScassaLayerEntities(Doc, LayerName, Result.LineCount,
          Result.ArcCount, Result.OtherEntityCount);

        if (Result.LineCount = 2) and (Result.ArcCount = 1) and
          (Result.OtherEntityCount = 0) then
        begin
          Result.Status := ssFixed;
          Result.Message := 'File corretto: layer scassa ridotto a 2 linee e 1 arco';
        end
        else
        begin
          Result.Status := ssError;
          Result.Message := 'Scassa non correggibile automaticamente';
        end;
      end;
    finally
      Doc.Free;
    end;
  except
    on E: Exception do
    begin
      Result.Status := ssError;
      Result.Message := E.Message;
    end;
  end;
end;

end.
