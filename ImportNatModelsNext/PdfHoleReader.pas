unit PdfHoleReader;

interface

uses
  System.SysUtils,
  System.Classes,
  ModelTypes;

type
  TPdfHoleReader = class
  private
    function ExtractPdfText(const FileName: string): string;
    function ExtractStreamsText(const Data: TBytes): string;
    function DecodeStream(const Data: TBytes; DictStart, StreamStart, StreamEnd: Integer): string;
    function InflateBytes(const Data: TBytes; Offset, Count: Integer): TBytes;
    function ExtractTextOperators(const Content: TBytes): string;
    function ParsePdfLiteral(const Text: string; var Index: Integer): string;
    function ParsePdfHexString(const Text: string; var Index: Integer): string;
    function FormatNumber(Value: Double): string;
    function BuildQuote(Diameter, XPos, YPos: Double): string;
    function BuildHoleNote(Diameter: Double; const XPositions: TArray<Double>; YPos: Double; PanelLength: Double): string;
    procedure ApplyText(const Text: string; AModel: TModel; Log: TStrings);
  public
    procedure LoadHolesFromFolder(const Folder: string; AModel: TModel; Log: TStrings);
  end;

implementation

uses
  System.StrUtils,
  System.IOUtils,
  System.Types,
  System.Math,
  System.RegularExpressions,
  System.Generics.Collections,
  System.ZLib;

type
  THoleInfo = record
    XPos: Double;
    YPos: Double;
    Diameter: Double;
  end;

function SameFloatValue(Left, Right: Double): Boolean;
begin
  Result := Abs(Left - Right) < 0.01;
end;

function IsSupportedHoleDiameter(Diameter: Double): Boolean;
begin
  Result :=
    SameFloatValue(Diameter, 8) or
    SameFloatValue(Diameter, 10) or
    SameFloatValue(Diameter, 12) or
    SameFloatValue(Diameter, 13) or
    SameFloatValue(Diameter, 13.5) or
    SameFloatValue(Diameter, 22);
end;

function IsValidHoleForPart(const Hole: THoleInfo; Part: TPart): Boolean;
begin
  Result :=
    IsSupportedHoleDiameter(Hole.Diameter) and
    (Hole.XPos >= 0) and
    (Hole.YPos >= 0) and
    ((Part.Length <= 0) or (Hole.XPos <= Part.Length)) and
    ((Part.Width <= 0) or (Hole.YPos <= Part.Width));
end;

function BytesToLatinText(const Bytes: TBytes): string;
var
  Encoding: TEncoding;
begin
  Encoding := TEncoding.GetEncoding(28591);
  try
    Result := Encoding.GetString(Bytes);
  finally
    Encoding.Free;
  end;
end;

function PosBytes(const Needle, Haystack: TBytes; StartIndex: Integer): Integer;
var
  I: Integer;
  J: Integer;
  Found: Boolean;
begin
  Result := -1;
  if (Length(Needle) = 0) or (Length(Haystack) < Length(Needle)) then
    Exit;

  for I := Max(StartIndex, 0) to Length(Haystack) - Length(Needle) do
  begin
    Found := True;
    for J := 0 to Length(Needle) - 1 do
      if Haystack[I + J] <> Needle[J] then
      begin
        Found := False;
        Break;
      end;
    if Found then
      Exit(I);
  end;
end;

function SubBytes(const Data: TBytes; Offset, Count: Integer): TBytes;
begin
  if Count <= 0 then
    Exit(nil);
  SetLength(Result, Count);
  Move(Data[Offset], Result[0], Count);
end;

function ParsePdfFloat(const Value: string): Double;
var
  Settings: TFormatSettings;
begin
  Settings := TFormatSettings.Invariant;
  Settings.DecimalSeparator := ',';
  Result := StrToFloat(StringReplace(Trim(Value), '.', ',', [rfReplaceAll]), Settings);
end;

function TPdfHoleReader.BuildHoleNote(Diameter: Double; const XPositions: TArray<Double>;
  YPos: Double; PanelLength: Double): string;
var
  FirstX: Double;
begin
  if Length(XPositions) = 0 then
    Exit('');

  FirstX := XPositions[0];
  Result := Format('%smm a %scmxC', [FormatNumber(Diameter), FormatNumber(FirstX / 10)]);
  if Length(XPositions) > 1 then
    Result := Result + '_2Lati';
end;

function TPdfHoleReader.BuildQuote(Diameter, XPos, YPos: Double): string;
begin
  Result := 'D' + FormatNumber(Diameter) +
    'X' + FormatNumber(XPos) +
    'Y' + FormatNumber(YPos) +
    'Z0';
end;

function TPdfHoleReader.DecodeStream(const Data: TBytes; DictStart, StreamStart, StreamEnd: Integer): string;
var
  DictText: string;
  ContentStart: Integer;
  ContentEnd: Integer;
  Content: TBytes;
begin
  Result := '';
  DictText := BytesToLatinText(SubBytes(Data, DictStart, StreamStart - DictStart));

  ContentStart := StreamStart + Length('stream');
  if (ContentStart < Length(Data)) and (Data[ContentStart] = 13) then
    Inc(ContentStart);
  if (ContentStart < Length(Data)) and (Data[ContentStart] = 10) then
    Inc(ContentStart);

  ContentEnd := StreamEnd;
  while (ContentEnd > ContentStart) and
    ((Data[ContentEnd - 1] = 10) or (Data[ContentEnd - 1] = 13) or
     (Data[ContentEnd - 1] = 32) or (Data[ContentEnd - 1] = 9)) do
    Dec(ContentEnd);

  try
    if DictText.Contains('/FlateDecode') then
      Content := InflateBytes(Data, ContentStart, ContentEnd - ContentStart)
    else
      Content := SubBytes(Data, ContentStart, ContentEnd - ContentStart);
    Result := ExtractTextOperators(Content);
  except
    Result := '';
  end;
end;

function TPdfHoleReader.ExtractPdfText(const FileName: string): string;
begin
  Result := ExtractStreamsText(TFile.ReadAllBytes(FileName));
end;

function TPdfHoleReader.ExtractStreamsText(const Data: TBytes): string;
var
  StreamToken: TBytes;
  EndStreamToken: TBytes;
  SearchAt: Integer;
  StreamAt: Integer;
  EndAt: Integer;
  DictStart: Integer;
begin
  Result := '';
  StreamToken := TEncoding.ASCII.GetBytes('stream');
  EndStreamToken := TEncoding.ASCII.GetBytes('endstream');
  SearchAt := 0;
  while SearchAt < Length(Data) do
  begin
    StreamAt := PosBytes(StreamToken, Data, SearchAt);
    if StreamAt < 0 then
      Break;
    EndAt := PosBytes(EndStreamToken, Data, StreamAt + Length(StreamToken));
    if EndAt < 0 then
      Break;

    DictStart := Max(0, StreamAt - 4096);
    Result := Result + sLineBreak + DecodeStream(Data, DictStart, StreamAt, EndAt);
    SearchAt := EndAt + Length(EndStreamToken);
  end;
end;

function TPdfHoleReader.ExtractTextOperators(const Content: TBytes): string;
var
  Text: string;
  I: Integer;
  Token: string;
begin
  Result := '';
  Text := BytesToLatinText(Content);
  I := 1;
  Token := '';
  while I <= Length(Text) do
  begin
    case Text[I] of
      '(':
        begin
          Result := Result + ParsePdfLiteral(Text, I);
          Token := '';
          Continue;
        end;
      '<':
        if (I < Length(Text)) and (Text[I + 1] <> '<') then
        begin
          Result := Result + ParsePdfHexString(Text, I);
          Token := '';
          Continue;
        end;
      #9, #10, #13, ' ', '[', ']':
        begin
          if (Token = 'Tj') or (Token = 'TJ') or (Token = '''') or (Token = '"') or
             (Token = 'Td') or (Token = 'TD') or (Token = 'Tm') or (Token = 'T*') then
            Result := Result + sLineBreak
          else if (Token = 'ET') then
            Result := Result + sLineBreak;
          Token := '';
        end;
    else
      if CharInSet(Text[I], ['A'..'Z', 'a'..'z', '''', '"', '*']) then
        Token := Token + Text[I]
      else
        Token := '';
    end;
    Inc(I);
  end;
end;

function TPdfHoleReader.FormatNumber(Value: Double): string;
var
  Settings: TFormatSettings;
begin
  Settings := TFormatSettings.Invariant;
  Result := FormatFloat('0.###', Value, Settings);
  Result := StringReplace(Result, '.', ',', [rfReplaceAll]);
end;

function TPdfHoleReader.InflateBytes(const Data: TBytes; Offset, Count: Integer): TBytes;
var
  Input: TBytesStream;
  Decompressor: TDecompressionStream;
  Output: TBytesStream;
begin
  Input := TBytesStream.Create;
  Output := TBytesStream.Create;
  try
    Input.WriteBuffer(Data[Offset], Count);
    Input.Position := 0;
    Decompressor := TDecompressionStream.Create(Input);
    try
      Output.CopyFrom(Decompressor, 0);
    finally
      Decompressor.Free;
    end;
    Result := Output.Bytes;
    SetLength(Result, Output.Size);
  finally
    Output.Free;
    Input.Free;
  end;
end;

procedure TPdfHoleReader.LoadHolesFromFolder(const Folder: string; AModel: TModel; Log: TStrings);
var
  Files: TStringDynArray;
  FileName: string;
  Text: string;
  CountBefore: Integer;
begin
  if (Folder = '') or (not DirectoryExists(Folder)) then
    Exit;

  Log.Add('Ricerca PDF quote fori in: ' + Folder);
  Files := TDirectory.GetFiles(Folder, '*.pdf', TSearchOption.soTopDirectoryOnly);
  if Length(Files) = 0 then
    Files := TDirectory.GetFiles(Folder, '*.PDF', TSearchOption.soTopDirectoryOnly);

  if Length(Files) = 0 then
  begin
    Log.Add('Nessun PDF trovato per leggere le quote fori.');
    Exit;
  end;

  Log.Add('Lettura quote fori dai PDF...');
  CountBefore := 0;
  for FileName in Files do
  begin
    Text := ExtractPdfText(FileName);
    ApplyText(Text, AModel, Log);
    Inc(CountBefore);
  end;

  if CountBefore = 0 then
    Log.Add('Nessun PDF elaborabile trovato per le quote fori.');
end;

function TPdfHoleReader.ParsePdfHexString(const Text: string; var Index: Integer): string;
var
  Hex: string;
  B: Byte;
  I: Integer;
begin
  Result := '';
  Hex := '';
  Inc(Index);
  while (Index <= Length(Text)) and (Text[Index] <> '>') do
  begin
    if CharInSet(Text[Index], ['0'..'9', 'A'..'F', 'a'..'f']) then
      Hex := Hex + Text[Index];
    Inc(Index);
  end;
  Inc(Index);

  I := 1;
  while I < Length(Hex) do
  begin
    B := StrToIntDef('$' + Copy(Hex, I, 2), 32);
    Result := Result + Char(B);
    Inc(I, 2);
  end;
end;

function TPdfHoleReader.ParsePdfLiteral(const Text: string; var Index: Integer): string;
var
  Level: Integer;
  Escaped: Boolean;
  Octal: string;
begin
  Result := '';
  Level := 1;
  Escaped := False;
  Inc(Index);
  while (Index <= Length(Text)) and (Level > 0) do
  begin
    if Escaped then
    begin
      case Text[Index] of
        'n': Result := Result + sLineBreak;
        'r': Result := Result + sLineBreak;
        't': Result := Result + #9;
        'b': Result := Result + #8;
        'f': Result := Result + #12;
        '0'..'7':
          begin
            Octal := Text[Index];
            while (Index < Length(Text)) and (Length(Octal) < 3) and
              CharInSet(Text[Index + 1], ['0'..'7']) do
            begin
              Inc(Index);
              Octal := Octal + Text[Index];
            end;
            Result := Result + Char(StrToIntDef('&' + Octal, 32));
          end;
      else
        Result := Result + Text[Index];
      end;
      Escaped := False;
    end
    else
    begin
      case Text[Index] of
        '\': Escaped := True;
        '(':
          begin
            Inc(Level);
            Result := Result + Text[Index];
          end;
        ')':
          begin
            Dec(Level);
            if Level > 0 then
              Result := Result + Text[Index];
          end;
      else
        Result := Result + Text[Index];
      end;
    end;
    Inc(Index);
  end;
end;

procedure TPdfHoleReader.ApplyText(const Text: string; AModel: TModel; Log: TStrings);
var
  RawTokens: TArray<string>;
  Tokens: TList<string>;
  Token: string;
  RawToken: string;
  NumberRegex: TRegEx;
  IntegerRegex: TRegEx;
  CodeRegex: TRegEx;
  ElemRegex: TRegEx;
  CurrentPart: TPart;
  Holes: TList<THoleInfo>;
  Hole: THoleInfo;
  XPositions: TArray<Double>;
  Quote: string;
  Note: string;
  I: Integer;
  AppliedCount: Integer;

  function IsNumberToken(const Value: string): Boolean;
  begin
    Result := NumberRegex.IsMatch(Value);
  end;

  function IsIntegerToken(const Value: string): Boolean;
  begin
    Result := IntegerRegex.IsMatch(Value);
  end;

  function TokenAt(Index: Integer): string;
  begin
    if (Index >= 0) and (Index < Tokens.Count) then
      Result := Tokens[Index]
    else
      Result := '';
  end;

  procedure FlushCurrentPart;
  var
    J: Integer;
    TargetPart: TPart;

    procedure AddHolePhase(APart: TPart);
    begin
      APart.AddWorkPhase('05', Note, Quote);
      if APart.ExtraMachining = '' then
      begin
        APart.ExtraMachiningCode := '05';
        APart.ExtraMachining := Note;
        APart.ExtraMachiningQuote := Quote;
      end;
    end;

    function IsMatchingDrillingVariant(APart: TPart): Boolean;
    begin
      Result :=
        (APart <> CurrentPart) and
        APart.RequiresPdfDrilling and
        (Trim(APart.ElementCode) <> '') and
        SameText(APart.ElementCode, CurrentPart.ElementCode) and
        SameFloatValue(APart.Length, CurrentPart.Length) and
        SameFloatValue(APart.Width, CurrentPart.Width);
    end;
  begin
    if (CurrentPart = nil) or (Holes.Count = 0) then
      Exit;

    SetLength(XPositions, Holes.Count);
    Quote := '';
    for J := 0 to Holes.Count - 1 do
    begin
      XPositions[J] := Holes[J].XPos;
      Quote := Quote + BuildQuote(Holes[J].Diameter, Holes[J].XPos, Holes[J].YPos);
    end;
    Note := BuildHoleNote(Holes[0].Diameter, XPositions, Holes[0].YPos, CurrentPart.Length);

    AddHolePhase(CurrentPart);
    for J := 0 to AModel.PartCount - 1 do
    begin
      TargetPart := AModel.Parts[J];
      if IsMatchingDrillingVariant(TargetPart) then
        AddHolePhase(TargetPart);
    end;
    Inc(AppliedCount);
  end;

begin
  NumberRegex := TRegEx.Create('^\d+([,.]\d+)?$');
  IntegerRegex := TRegEx.Create('^\d+$');
  CodeRegex := TRegEx.Create('^\d{6,}$');
  ElemRegex := TRegEx.Create('^[A-Z]{1,4}\d{1,3}$', [roIgnoreCase]);
  RawTokens := Text.Replace(#13, #10).Split([#10], TStringSplitOptions.ExcludeEmpty);
  Tokens := TList<string>.Create;
  CurrentPart := nil;
  Holes := TList<THoleInfo>.Create;
  AppliedCount := 0;
  try
    for RawToken in RawTokens do
    begin
      Token := Trim(TRegEx.Replace(RawToken, '\s+', ' '));
      if Token <> '' then
        Tokens.Add(Token);
    end;

    I := 0;
    while I < Tokens.Count do
    begin
      if CodeRegex.IsMatch(TokenAt(I)) and ElemRegex.IsMatch(TokenAt(I + 1)) and
        IsNumberToken(TokenAt(I + 2)) and IsNumberToken(TokenAt(I + 3)) and
        IsNumberToken(TokenAt(I + 4)) and IsNumberToken(TokenAt(I + 5)) then
      begin
        FlushCurrentPart;
        Holes.Clear;
        CurrentPart := AModel.FindPartByOriginalCode(TokenAt(I));
        Inc(I, 6);
        Continue;
      end;

      if Assigned(CurrentPart) and IsIntegerToken(TokenAt(I)) and IsIntegerToken(TokenAt(I + 1)) and
        IsNumberToken(TokenAt(I + 2)) and IsNumberToken(TokenAt(I + 3)) and
        IsNumberToken(TokenAt(I + 4)) then
      begin
        Hole.XPos := ParsePdfFloat(TokenAt(I + 2));
        Hole.YPos := ParsePdfFloat(TokenAt(I + 3));
        Hole.Diameter := ParsePdfFloat(TokenAt(I + 4));
        if IsValidHoleForPart(Hole, CurrentPart) then
          Holes.Add(Hole);
        Inc(I, 5);
        Continue;
      end;

      Inc(I);
    end;
    FlushCurrentPart;
  finally
    Holes.Free;
    Tokens.Free;
  end;

  if AppliedCount > 0 then
    Log.Add(Format('Quote fori lette dai PDF: %d parti aggiornate.', [AppliedCount]));
end;

end.
