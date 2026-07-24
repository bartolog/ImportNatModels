# ImportNatModelsNext

Riscrittura Delphi/VCL del vecchio ImportNatModels per importare modelli Natuzzi,
preparare i file ALPHACAM, esportare la scheda tecnica e registrare i dati nel
database `falegnameria_fusti`.

## Stato attuale

La versione corrente contiene:

- interfaccia VCL con DevExpress LayoutControl e 3 skin selezionabili
- lettura scheda Excel Natuzzi con `LibXL`
- mappatura materiali da `MaterialeMapping.ini`
- generazione codici/tag parti:
  - dime/pantografo: tag da 1 a 499, codice lavorazione `01`
  - pannelli da sezionatrice/troncatrice: tag da 500 in poi
  - pannelli `abete` e `faggio`: codice lavorazione `03`
  - altri pannelli: codice lavorazione `02`
- lettura PDF nella cartella della scheda tecnica per recuperare quote fori
- salvataggio quote fori nel campo `Quote` delle fasi di lavorazione
- elaborazione DXF/ARD tramite ALPHACAM
- controllo DXF con testo `SCASSA` e correzione layer scassa prima di ALPHACAM
- rilevazione bussolotti da ALPHACAM tramite macro `IsThereBussole`
- esportazione scheda tecnica `Nat{modello}.xlsx`
- registrazione MySQL transazionale
- modalita append per aggiungere versioni/dime a un modello esistente
- modalita sostituzione materiali per aggiornare solo alcune parti del modello
- installer PowerShell con collegamenti Desktop e Menu Start
- script installer Inno Setup per generare un setup classico `.exe`

## File principali

- `UMainForm.pas/.dfm`: interfaccia principale DevExpress.
- `UMaterialMappingForm.pas/.dfm`: gestione mappatura materiali.
- `ImportWorkflow.pas`: coordina preview, ALPHACAM, export e database.
- `NatuzziExcelReader.pas`: legge la scheda Excel Natuzzi.
- `PdfHoleReader.pas`: cerca nei PDF le lavorazioni di foratura e produce quote.
- `scassa source\DxfParser.pas`: parser DXF minimale per entita e layer.
- `scassa source\DxfScassaAnalyzer.pas`: controllo/correzione geometrie scassa.
- `AlphaCamProcessor.pas`: automazione ALPHACAM.
- `TechnicalSheetExporter.pas`: genera la scheda Excel di uscita.
- `ModelRepository.pas`: scrittura database.
- `AppConfig.pas`: caricamento configurazione database.
- `AutoUpdater.pas`: controllo aggiornamenti da manifest online.
- `Installer\ImportNatModelsNext.iss`: script Inno Setup.

## File di configurazione

I file di configurazione stanno nella stessa cartella dell'eseguibile.

### Database.ini

La connessione non e visibile nell'interfaccia operatore. L'app legge:

```ini
[Database]
Server=192.168.10.177
Port=3306
Name=falegnameria_fusti
Username=bartolo
Password=<password>
```

Se il file manca, `AppConfig.pas` usa gli stessi valori come default.

### MaterialeMapping.ini

Contiene le normalizzazioni dei materiali provenienti dalla scheda Natuzzi:
la copia modificabile usata dall'app si trova in
`Documenti\ImportNatModelsNext\MaterialeMapping.ini`. Al primo avvio viene
migrato automaticamente l'eventuale file presente nella cartella del programma.

```ini
[Materiali]
MULT.PINO=multistrato
MULT.PI.FENOLICO=multistrato
MULTIST.=multistrato
MEDIUM=mdf
O.S.B.=osb
cartonc.grigio=cartoncino
```

L'operatore puo modificarlo dalla finestra `Mappatura materiali`.

### ImportNatModelsNext.ini

Viene creato o aggiornato automaticamente dall'app e contiene preferenze UI,
per esempio:

```ini
[Interfaccia]
Skin=Visual Studio chiaro

[Aggiornamenti]
ManifestUrl=\\192.168.10.166\Apps_AutoUpdate\latest.json
```

Skin disponibili:

- `Office colorato`
- `Visual Studio chiaro`
- `Bezier`

Se `ManifestUrl` e vuoto, il pulsante `Aggiornamenti` segnala che il controllo
non e configurato.

## Flusso operativo

1. Inserire il codice modello, per esempio `C349`.
2. Selezionare la scheda tecnica Excel.
3. Selezionare la cartella DXF.
4. Selezionare la cartella output.
5. Premere `Anteprima`.
6. Controllare nel log versioni, parti e prime righe importate. Se un materiale
   non e riconosciuto, il log diventa rosso e ALPHACAM, esportazione e
   registrazione database restano bloccati. Correggere la mappatura e ripetere
   l'anteprima.
7. Premere `Elabora ALPHACAM` per generare gli `.ard`.
8. Premere `Esporta scheda` per generare `Nat{modello}.xlsx`.
9. Premere `Registra database` per scrivere nel database.

La barra di stato in basso mostra sempre il database configurato
(`server:porta / database` e utente). Il controllo aggiornamenti e in alto come
pulsante info/versione: mostra la versione dell'app e apre il controllo update.

`Mappatura...` e una funzione secondaria: si usa solo quando bisogna cambiare
le corrispondenze dei materiali lette da `MaterialeMapping.ini`.

Se si devono aggiungere versioni o dime a un modello gia presente, attivare
`Aggiorna modello esistente` prima della registrazione database. In questa
modalita il modello esistente non viene eliminato: vengono saltati record gia
presenti e vengono aggiunte solo le nuove parti/composizioni/fasi mancanti.

## Sostituzione materiali

La modalita `Sostituisci materiali` serve per aggiornare solo alcune parti di un
modello gia presente, per esempio solo `abete`.

Uso:

1. Selezionare scheda Excel, DXF e output come per un import normale.
2. Attivare `Sostituisci materiali`.
3. Premere `Seleziona...` e spuntare uno o piu materiali dalla lista letta
   dalla scheda tecnica, per esempio `abete` e `masonite`.
4. Eseguire `Anteprima` e, se necessario, `Elabora ALPHACAM`.
5. Premere `Registra database`.

In questa modalita il programma, dentro un'unica transazione:

- non elimina il modello
- non elimina versioni/fusti
- conserva le parti degli altri materiali
- cancella composizione, fasi e parti solo per i materiali indicati
- reinserisce solo le parti dei materiali indicati
- riusa codice/tag quando trova lo stesso `codice_parte_cliente`
- assegna nuovi tag solo alle parti nuove

Il nome materiale deve essere quello gia normalizzato dalla mappatura, quindi
per esempio `abete`, `masonite`, `multistrato`.

## Quote fori da PDF

Durante l'anteprima l'app cerca PDF nella stessa cartella della scheda Excel e
nelle sue sottocartelle. Quando trova informazioni di foratura associate a un
codice parte, aggiunge una fase extra con codice `05` e scrive la quota nel
campo `Quote`.

Formato quote attuale:

```text
D13,5X70Y22,5Z0
D13,5X80Y27,5Z0D13,5X1285Y27,5Z0
```

In modalita append, se la fase esiste gia ma `Quote` e vuoto, il programma prova
ad aggiornare il campo senza duplicare la fase.

## Bussolotti da ALPHACAM

Durante `Elabora ALPHACAM`, dopo l'apertura del DXF e il salvataggio del file
`.ard`, il programma richiama la macro:

```text
Artigianato.NatuzziUtility.IsThereBussole
```

Se la macro segnala la presenza di bussole/fori da bussolotti, la parte riceve:

```text
WorkPhase2Code = 09
WorkNotes2 = BUSSOLOTTI
```

Questa informazione viene registrata come seconda fase di lavorazione. Se sulla
stessa parte sono presenti anche quote fori lette dai PDF, la fase fori viene
inserita come fase successiva.

## Controllo scassa DXF

Prima di aprire un DXF in ALPHACAM, il programma controlla se contiene un testo
`SCASSA`. In quel caso verifica il layer `TESTO`: la geometria scassa deve
contenere 2 linee e 1 arco. Se il layer contiene entita in piu, viene generata
la copia DXF corretta nella cartella output/materiale e ALPHACAM apre quella.
Subito dopo l'apertura del DXF corretto, prima della pulizia DXF, viene chiamata
la macro ALPHACAM `Artigianato.NatuzziUtility.Scassa` senza parametri.

Nel log vengono mostrati solo i DXF con scassa o con errore, per esempio:

```text
SCASSA: 6067760.dxf;Scassa=True;Status=FIXED;Text=3;Linee=2;Archi=1;Altre=0;Corrette=6;File corretto: layer scassa ridotto a 2 linee e 1 arco
```

## Compilazione manuale

Da prompt Delphi:

```bat
cd C:\Users\Utente\Documents\ModelImporter\ImportNatModelsNext
call "C:\Program Files (x86)\Embarcadero\Studio\37.0\bin\rsvars.bat"
dcc32 -NSSystem;Winapi;Vcl;System.Win -U"C:\Program Files (x86)\Devart\UniDAC for RAD Studio 13\Lib\Win32";"C:\Program Files (x86)\DevExpress\VCL\Library\RS37" ImportNatModelsNext.dpr
```

Dipendenze di compilazione:

- Delphi 13 / RAD Studio 37
- UniDAC Devart per MySQL
- DevExpress VCL
- `libxl.dll` accanto all'eseguibile a runtime

## Installer

### Pacchetto PowerShell

Creazione pacchetto zip:

```powershell
powershell -ExecutionPolicy Bypass -File .\Installer\Build-InstallerPackage.ps1
```

Output:

- `dist\ImportNatModelsNext`
- `dist\ImportNatModelsNext.zip`

Installazione sul PC operativo:

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-ImportNatModelsNext.ps1
```

L'installer copia l'app in:

```text
%PROGRAMFILES%\ImportNatModelsNext
```

Crea i collegamenti Desktop/Menu Start e mantiene `Database.ini` e
`MaterialeMapping.ini` esistenti durante gli aggiornamenti. Per forzare la
sovrascrittura dei file di configurazione usare `-ForceConfig`.

ALPHACAM richiede diritti amministrativi: l'installazione Inno Setup usa quindi
`Program Files` e richiede elevazione.

### Setup Inno Setup

E presente anche lo script:

```text
Installer\ImportNatModelsNext.iss
```

Serve per generare un installer `.exe` tradizionale con Inno Setup. Lo script:

- richiede diritti amministrativi
- installa in `%PROGRAMFILES%\ImportNatModelsNext`
- copia `ImportNatModelsNext.exe`, `libxl.dll`, `README.md`
- copia `Database.ini` e `MaterialeMapping.ini` solo se non esistono gia
- crea collegamenti nel Menu Start e, opzionalmente, sul Desktop
- puo avviare l'app a fine installazione

Output previsto:

```text
dist\ImportNatModelsNextSetup.exe
```

## Aggiornamento automatico

L'app controlla gli aggiornamenti leggendo un manifest JSON pubblicato su un
server HTTPS oppure in una condivisione Windows. L'URL/percorso del manifest si
configura in `ImportNatModelsNext.ini`:

```ini
[Aggiornamenti]
ManifestUrl=\\192.168.10.166\Apps_AutoUpdate\latest.json
```

Formato del manifest:

```json
{
  "version": "1.0.1.0",
  "date": "2026-05-29",
  "url": "https://tuoserver.it/importnatmodels/ImportNatModelsNextSetup.exe",
  "sha256": "hash-sha256-del-file",
  "notes": "Descrizione breve delle modifiche pubblicate."
}
```

Quando la versione online e maggiore della versione dell'eseguibile locale,
l'app propone il download, scarica il setup in `%TEMP%`, verifica lo SHA256 se
presente, avvia l'installer in modalita silenziosa e chiude l'app.

La versione ufficiale e la `FileVersion` dell'eseguibile Delphi. Nel progetto
viene definita in `VersionInfo.rc`; dopo una modifica va ricompilata la risorsa
`VersionInfo.res` e poi l'app. L'installer Inno Setup legge quella versione
dall'EXE compilato e lo script del manifest la usa automaticamente se non viene
passato `-Version`.

Sul server o nella share servono almeno:

```text
\\192.168.10.166\Apps_AutoUpdate\latest.json
\\192.168.10.166\Apps_AutoUpdate\ImportNatModelsNextSetup.exe
```

Per creare `latest.json` dopo aver compilato il setup Inno:

```powershell
powershell -ExecutionPolicy Bypass -File .\Installer\Generate-UpdateManifest.ps1 -Url "https://tuoserver.it/importnatmodels/ImportNatModelsNextSetup.exe" -Notes "Note release"
```

Se il server espone una cartella `inst`, si puo preparare tutto con un solo
comando:

```powershell
powershell -ExecutionPolicy Bypass -File .\Installer\Publish-Update.ps1 -BaseUrl "https://tuoserver.it/inst" -Notes "Note release"
```

Se invece si usa una condivisione Windows, si puo usare direttamente il percorso
UNC:

```powershell
powershell -ExecutionPolicy Bypass -File .\Installer\Publish-Update.ps1 -BaseUrl "\\192.168.10.166\Apps_AutoUpdate" -Notes "Note release"
```

Lo script crea/aggiorna la cartella di pubblicazione, copia
`ImportNatModelsNextSetup.exe`, genera `latest.json` con versione e SHA256, e
imposta nel file `ImportNatModelsNext.ini` locale:

```ini
[Aggiornamenti]
ManifestUrl=\\192.168.10.166\Apps_AutoUpdate\latest.json
```

`ImportNatModelsNext.ini`, `Database.ini` e `MaterialeMapping.ini` non vengono
sovrascritti dall'installer Inno se sono gia presenti sul PC operativo.
