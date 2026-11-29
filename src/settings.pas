//-----------------------------------------------------------------------------------
//  PoBatch © 2026 by Alexander Tverskoy
//  https://github.com/plaintool/pobatch
//  Licensed under the GNU General Public License, Version 3 (GPL-3.0)
//  You may obtain a copy of the License at https://www.gnu.org/licenses/gpl-3.0.html
//-----------------------------------------------------------------------------------

unit Settings;

{$mode ObjFPC}{$H+}
{$codepage utf8}

interface

uses
  Forms,
  Classes,
  SysUtils,
  Grids,
  fpjson,
  Graphics,
  Math,
  Localize,
  MainUnit;

procedure SaveFormSettings(Form: TformPoBatch);

function LoadFormSettings(Form: TformPoBatch): boolean;

implementation

uses Consts, PoWrap, PoCheck, ObjectDictionary, Translate, Network, OSUtils;

function QACheckOptionsToJSON(const AOpt: TQACheckOptions): TJSONObject;
var
  Def: TQACheckOptions;
begin
  Def := DefaultQACheckOptions;
  Result := TJSONObject.Create;
  // Store only fields that differ from the built-in defaults, so the
  // settings file stays small even with many per-language overrides
  if AOpt.PlaceholderMissing <> Def.PlaceholderMissing then
    Result.Add('PlaceholderMissing', AOpt.PlaceholderMissing);
  if AOpt.PlaceholderExtra <> Def.PlaceholderExtra then
    Result.Add('PlaceholderExtra', AOpt.PlaceholderExtra);
  if AOpt.PluralCount <> Def.PluralCount then
    Result.Add('PluralCount', AOpt.PluralCount);
  if AOpt.CaseFirstChar <> Def.CaseFirstChar then
    Result.Add('CaseFirstChar', AOpt.CaseFirstChar);
  if AOpt.CaseAllUpper <> Def.CaseAllUpper then
    Result.Add('CaseAllUpper', AOpt.CaseAllUpper);
  if AOpt.SpaceLeading <> Def.SpaceLeading then
    Result.Add('SpaceLeading', AOpt.SpaceLeading);
  if AOpt.SpaceTrailing <> Def.SpaceTrailing then
    Result.Add('SpaceTrailing', AOpt.SpaceTrailing);
  if AOpt.SpaceDouble <> Def.SpaceDouble then
    Result.Add('SpaceDouble', AOpt.SpaceDouble);
  if AOpt.SpaceBeforePunct <> Def.SpaceBeforePunct then
    Result.Add('SpaceBeforePunct', AOpt.SpaceBeforePunct);
  if AOpt.SpaceAfterPunct <> Def.SpaceAfterPunct then
    Result.Add('SpaceAfterPunct', AOpt.SpaceAfterPunct);
  if AOpt.PunctEnd <> Def.PunctEnd then
    Result.Add('PunctEnd', AOpt.PunctEnd);
  if AOpt.PunctBracket <> Def.PunctBracket then
    Result.Add('PunctBracket', AOpt.PunctBracket);
  if AOpt.Newlines <> Def.Newlines then
    Result.Add('Newlines', AOpt.Newlines);
end;

function QACheckOptionsFromJSON(const AObj: TJSONObject): TQACheckOptions;
var
  Node: TJSONData;
begin
  Result := DefaultQACheckOptions;

  Node := AObj.FindPath('PlaceholderMissing');
  if Node <> nil then Result.PlaceholderMissing := Node.AsBoolean;
  Node := AObj.FindPath('PlaceholderExtra');
  if Node <> nil then Result.PlaceholderExtra := Node.AsBoolean;
  Node := AObj.FindPath('PluralCount');
  if Node <> nil then Result.PluralCount := Node.AsBoolean;
  Node := AObj.FindPath('CaseFirstChar');
  if Node <> nil then Result.CaseFirstChar := Node.AsBoolean;
  Node := AObj.FindPath('CaseAllUpper');
  if Node <> nil then Result.CaseAllUpper := Node.AsBoolean;
  Node := AObj.FindPath('SpaceLeading');
  if Node <> nil then Result.SpaceLeading := Node.AsBoolean;
  Node := AObj.FindPath('SpaceTrailing');
  if Node <> nil then Result.SpaceTrailing := Node.AsBoolean;
  Node := AObj.FindPath('SpaceDouble');
  if Node <> nil then Result.SpaceDouble := Node.AsBoolean;
  Node := AObj.FindPath('SpaceBeforePunct');
  if Node <> nil then Result.SpaceBeforePunct := Node.AsBoolean;
  Node := AObj.FindPath('SpaceAfterPunct');
  if Node <> nil then Result.SpaceAfterPunct := Node.AsBoolean;
  Node := AObj.FindPath('PunctEnd');
  if Node <> nil then Result.PunctEnd := Node.AsBoolean;
  Node := AObj.FindPath('PunctBracket');
  if Node <> nil then Result.PunctBracket := Node.AsBoolean;
  Node := AObj.FindPath('Newlines');
  if Node <> nil then Result.Newlines := Node.AsBoolean;
end;

procedure SaveFormSettings(Form: TformPoBatch);
var
  JSONObj: TJSONObject;
  ProxyObj: TJSONObject;
  TimeoutObj: TJSONObject;
  FileName: string;
  PoFilesArray, StatusArray, arrParams: TJSONArray;
  QAMapObj, LangObj: TJSONObject;
  LangKey: string;
  Holder: TQACheckOptionsHolder;
  i: integer;
begin
  // Form may reach FormDestroy without completing FormCreate (e.g. after
  // an early exception during finalization), so guard against a nil instance
  if not Assigned(Form) then
    Exit;

  FileName := TOS.GetSettingsDirectory(APP_NAME, 'form_settings.json'); // Get settings file name
  ForceDirectories(TOS.GetSettingsDirectory(APP_NAME)); // Ensure the directory exists
  JSONObj := TJSONObject.Create;
  try
    // Save form position and size in design pixels (96 dpi) so the
    // values stay consistent when the screen DPI changes between runs
    if (Form.WindowState in [wsMaximized, wsMinimized]) then
    begin
      JSONObj.Add('Left', Form.ScaleFormTo96(Form.RestoredLeft));
      JSONObj.Add('Top', Form.ScaleFormTo96(Form.RestoredTop));
      JSONObj.Add('Width', Form.ScaleFormTo96(Form.RestoredWidth));
      JSONObj.Add('Height', Form.ScaleFormTo96(Form.RestoredHeight));
    end
    else
    begin
      JSONObj.Add('Left', Form.ScaleFormTo96(Form.Left));
      JSONObj.Add('Top', Form.ScaleFormTo96(Form.Top));
      JSONObj.Add('Width', Form.ScaleFormTo96(Form.Width));
      JSONObj.Add('Height', Form.ScaleFormTo96(Form.Height));
    end;
    JSONObj.Add('WindowState', Ord(Form.WindowState));

    JSONObj.Add('ListPathWidth', Form.ScaleFormTo96(Form.ListPath.Width));
    JSONObj.Add('PagesHeight', Form.ScaleFormTo96(Form.Pages.Height));
    JSONObj.Add('SplitRatio', Form.SplitRatio);

    JSONObj.Add('GridHeadersHeight', Form.ScaleFormTo96(Form.GridHeaders.Height));
    JSONObj.Add('GridHeadersColumnNameWidth', Form.ScaleFormTo96(Form.GridHeaders.Columns[COLUMN_HEADERS_NAME].Width));
    JSONObj.Add('GridHeadersColumnValueWidth', Form.ScaleFormTo96(Form.GridHeaders.Columns[COLUMN_HEADERS_VALUE].Width));
    JSONObj.Add('GridPluralColumnPluralWidth', Form.ScaleFormTo96(Form.GridPlural.Columns[COLUMN_PLURAL_PLURAL].Width));
    JSONObj.Add('GridCommentsColumnTypeWidth', Form.ScaleFormTo96(Form.GridComments.Columns[COLUMN_COMMENTS_TYPE].Width));
    JSONObj.Add('GridCommentsColumnValueWidth', Form.ScaleFormTo96(Form.GridComments.Columns[COLUMN_COMMENTS_VALUE].Width));

    JSONObj.Add('GridColumnSourceTextWidth', Form.ScaleFormTo96(Form.Grid.Columns[COLUMN_TEXT].Width));
    JSONObj.Add('GridColumnTranslationWidth', Form.ScaleFormTo96(Form.Grid.Columns[COLUMN_TRANSLATION].Width));
    JSONObj.Add('GridColumnContextWidth', Form.ScaleFormTo96(Form.Grid.Columns[COLUMN_CONTEXT].Width));
    JSONObj.Add('GridColumnReferenceWidth', Form.ScaleFormTo96(Form.Grid.Columns[COLUMN_REFERENCE].Width));
    JSONObj.Add('GridColumnPluralWidth', Form.ScaleFormTo96(Form.Grid.Columns[COLUMN_PLURAL].Width));
    JSONObj.Add('GridSortColumn', Form.SortColumn);
    JSONObj.Add('SortColumn', Form.SortColumn);
    JSONObj.Add('SortOrder', Ord(Form.SortOrder));

    JSONObj.Add('WordWrapGrid', Form.AWordWrapGrid.Checked);
    JSONObj.Add('WordWrapTranslatePanel', Form.AWordWrapTranslatePanel.Checked);
    JSONObj.Add('SpellCheckSource', Form.ASpellCheckSource.Checked);
    JSONObj.Add('SpellCheckTranslation', Form.ASpellCheckTranslation.Checked);

    JSONObj.Add('MenuHeadersChecked', Form.MenuViewHeaders.Checked);
    JSONObj.Add('MenuTranslatePanelChecked', Form.MenuViewTranslatePanel.Checked);
    JSONObj.Add('MenuColumnContextChecked', Form.MenuViewColumnContext.Checked);
    JSONObj.Add('MenuColumnReferenceChecked', Form.MenuViewColumnReference.Checked);
    JSONObj.Add('MenuColumnPluralChecked', Form.MenuViewColumnPlural.Checked);

    JSONObj.Add('FormConfigLeft', Form.ScaleFormTo96(Form.ConfigManager.FormPosition.Left));
    JSONObj.Add('FormConfigTop', Form.ScaleFormTo96(Form.ConfigManager.FormPosition.Top));
    JSONObj.Add('FormConfigWidth', Form.ScaleFormTo96(Form.ConfigManager.FormPosition.Width));
    JSONObj.Add('FormConfigHeight', Form.ScaleFormTo96(Form.ConfigManager.FormPosition.Height));
    JSONObj.Add('FormConfigSep1', Form.ScaleFormTo96(Form.ConfigManager.FormPosition.Sep1));
    JSONObj.Add('FormConfigSep2', Form.ScaleFormTo96(Form.ConfigManager.FormPosition.Sep2));

    JSONObj.Add('FormSettingsLeft', Form.ScaleFormTo96(Form.FormSettingsLeft));
    JSONObj.Add('FormSettingsTop', Form.ScaleFormTo96(Form.FormSettingsTop));
    JSONObj.Add('FormSettingsWidth', Form.ScaleFormTo96(Form.FormSettingsWidth));
    JSONObj.Add('FormSettingsHeight', Form.ScaleFormTo96(Form.FormSettingsHeight));
    JSONObj.Add('FormSettingsSplit', Form.ScaleFormTo96(Form.FormSettingsSplit));

    JSONObj.Add('ActionEditTranslationOnly', Form.AEditTranslationOnly.Checked);
    JSONObj.Add('AutoCheckUpdates', Form.AutoCheckUpdates);
    JSONObj.Add('TranslatorName', Form.TranslatorName);
    JSONObj.Add('TranslatorEmail', Form.TranslatorEmail);

    // Persist the interface language
    JSONObj.Add('Language', Form.LocalizeMenu.CurrentLanguage);
    JSONObj.Add('CustomPoFile', Localize.CustomPoFile);

    // Save main font
    JSONObj.Add('FontName', Form.Font.Name);
    JSONObj.Add('FontSize', Form.Font.Size);
    JSONObj.Add('FontStyle', integer(Form.Font.Style));
    JSONObj.Add('FontCharset', Form.Font.Charset);
    JSONObj.Add('FontColor', Form.Font.Color);
    JSONObj.Add('FontPitch', Ord(Form.Font.Pitch));

    // Save RichMemo zoom factors
    JSONObj.Add('MemoSourceZoom', Form.MemoSource.ZoomFactor);
    JSONObj.Add('MemoPluralZoom', Form.MemoPlural.ZoomFactor);
    JSONObj.Add('MemoTranslationZoom', Form.MemoTranslation.ZoomFactor);
    JSONObj.Add('GridEditorZoom', Form.GridEditorZoom);

    // Save translation memory settings
    JSONObj.Add('TMEnabled', Form.TMEnabled);
    JSONObj.Add('TMAutoPopulateOnSave', Form.TMAutoPopulateOnSave);
    if Assigned(Form.TM) then
    begin
      JSONObj.Add('TMDirectory', Form.TM.Directory);
      JSONObj.Add('TMMaxSourceLength', Form.TM.MaxSourceLength);
      JSONObj.Add('TMSkipMultiline', Form.TM.SkipMultiline);
      JSONObj.Add('TMContextSensitive', Form.TM.ContextSensitive);
    end;

    // Save recent files list
    arrParams := TJSONArray.Create;
    try
      if Assigned(Form.RecentFiles) then
        for i := 0 to Form.RecentFiles.Count - 1 do
          arrParams.Add(Form.RecentFiles[i]);
      JSONObj.Add('RecentFiles', arrParams);
      arrParams := nil;
    finally
      arrParams.Free;
    end;

    JSONObj.Add('TranslateConfig', Form.ConfigManager.ConfigFile);
    JSONObj.Add('Path', Form.Path);
    JSONObj.Add('RememberLastFile', Form.RememberLastFile);
    JSONObj.Add('SwitchToTable', Form.SwitchToTable);
    JSONObj.Add('ShowSuccess', Form.ShowSuccess);
    JSONObj.Add('ShowArrow', Form.ShowArrow);
    JSONObj.Add('LastFile', Form.FileName);

    // Save PO files list
    PoFilesArray := TJSONArray.Create;
    try
      // PoFiles is nil when the form is destroyed mid-construction
      if Assigned(Form.PoFiles) then
        for i := 0 to Form.PoFiles.Count - 1 do
          PoFilesArray.Add(Form.PoFiles[i]);
      JSONObj.Add('PoFiles', PoFilesArray);
      PoFilesArray := nil; // Ownership transferred to JSONObj
    finally
      PoFilesArray.Free;
    end;

    // Save PO file statuses
    StatusArray := TJSONArray.Create;
    try
      for i := 0 to High(Form.FileStatuses) do
        StatusArray.Add(Ord(Form.FileStatuses[i]));
      JSONObj.Add('PoFileStatuses', StatusArray);
      StatusArray := nil; // Ownership transferred to JSONObj
    finally
      StatusArray.Free;
    end;

    // Save the master QA switch. Per-language options are stored separately
    // and are not affected by this flag
    JSONObj.Add('QAChecksEnabled', Form.ACheckEnabled.Checked);

    // Save per-language QA check options. Only languages whose options
    // differ from the defaults are stored, so the map stays minimal
    QAMapObj := TJSONObject.Create;
    try
      // The dictionary stays nil if FormCreate aborted before creating it
      if Assigned(Form.QACheckOptionsByLang) then
        for i := 0 to Form.QACheckOptionsByLang.Count - 1 do
        begin
          LangKey := Form.QACheckOptionsByLang.GetKeyAt(i);
          Holder := TQACheckOptionsHolder(Form.QACheckOptionsByLang[LangKey]);
          if Assigned(Holder) and (LangKey <> '') then
          begin
            LangObj := QACheckOptionsToJSON(Holder.Options);
            QAMapObj.Add(LangKey, LangObj);
          end;
        end;
      JSONObj.Add('QACheckOptionsByLang', QAMapObj);
      QAMapObj := nil; // Ownership transferred to JSONObj
    finally
      QAMapObj.Free;
    end;

    ProxyObj := TJSONObject.Create;
    ProxyObj.Add('ProxyMode', Ord(Form.Translate.Proxy.Mode));
    ProxyObj.Add('ProxyType', Ord(Form.Translate.Proxy.Type_));
    ProxyObj.Add('Host', Form.Translate.Proxy.Host);
    ProxyObj.Add('Port', Form.Translate.Proxy.Port);
    ProxyObj.Add('Authentication', Form.Translate.Proxy.Authentication);
    ProxyObj.Add('Login', Form.Translate.Proxy.Login);
    ProxyObj.Add('Password', Form.Translate.Proxy.Password);
    JSONObj.Add('Proxy', ProxyObj);

    TimeoutObj := TJSONObject.Create;
    TimeoutObj.Add('Request', Form.Translate.Timeout.Request);
    TimeoutObj.Add('Connection', Form.Translate.Timeout.Connection);
    JSONObj.Add('Timeout', TimeoutObj);

    // Proxied configs
    arrParams := TJSONArray.Create;
    for i := 0 to Form.ConfigManager.ProxiedConfigs.Count - 1 do
      arrParams.Add(Form.ConfigManager.ProxiedConfigs[i]);
    JSONObj.Add('ProxiedConfigs', arrParams);

    // User Parameters
    arrParams := TJSONArray.Create;
    try
      // Translate or its UserParameters may be nil during early teardown
      if Assigned(Form.Translate) and Assigned(Form.Translate.UserParameters) then
        for i := 0 to Form.Translate.UserParameters.Count - 1 do
          arrParams.Add(Form.Translate.UserParameters[i]);
      JSONObj.Add('UserParameters', arrParams);
      arrParams := nil; // Ownership transferred to JSONObj
    finally
      arrParams.Free;
    end;

    // Write to file
    with TStringList.Create do
    try
      Add(JSONObj.FormatJSON);
      SaveToFile(FileName);
    finally
      Free;
    end;
  finally
    JSONObj.Free;
  end;
end;

function LoadFormSettings(Form: TformPoBatch): boolean;
var
  JSONData: TJSONData;
  JSONObj: TJSONObject;
  ProxyObj: TJSONObject;
  TimeoutObj: TJSONObject;
  Proxy: TTranslateProxy;
  Timeout: TTRanslateTimeout;
  PoFilesArray, StatusArray, arrParams: TJSONArray;
  TempStatusArray: TPOFileStatusArray = ();
  FileName: string;
  FileStream: TFileStream;
  FileContent: string;
  QAMapObj, LangObj: TJSONObject;
  RecentArray: TJSONArray;
  TmDirectory: string = '';
  i: integer;
begin
  Result := False;
  FileContent := string.Empty;
  FileName := TOS.GetSettingsDirectory(APP_NAME, 'form_settings.json'); // Get the settings file name
  if not FileExists(FileName) then Exit; // Exit if the file does not exist

  // Read from file
  FileStream := TFileStream.Create(FileName, fmOpenRead);
  try
    SetLength(FileContent, FileStream.Size);
    FileStream.Read(Pointer(FileContent)^, FileStream.Size);
    JSONData := GetJSON(FileContent);
    try
      JSONObj := JSONData as TJSONObject;

      // Restore form position and size from design pixels (96 dpi),
      // scaled to the current DPI of the form
      if JSONObj.FindPath('Left') <> nil then
        Form.Left := Form.Scale96ToForm(JSONObj.FindPath('Left').AsInteger);

      if JSONObj.FindPath('Top') <> nil then
        Form.Top := Form.Scale96ToForm(JSONObj.FindPath('Top').AsInteger);

      if JSONObj.FindPath('Width') <> nil then
        Form.Width := Min(Form.Scale96ToForm(JSONObj.FindPath('Width').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('Height') <> nil then
        Form.Height := Min(Form.Scale96ToForm(JSONObj.FindPath('Height').AsInteger), Screen.DesktopHeight);

      if JSONObj.FindPath('WindowState') <> nil then
        Form.WindowState := TWindowState(JSONObj.FindPath('WindowState').AsInteger);

      if JSONObj.FindPath('ListPathWidth') <> nil then
        Form.ListPath.Width := Min(Form.Scale96ToForm(JSONObj.FindPath('ListPathWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('PagesHeight') <> nil then
        Form.Pages.Height := Min(Form.Scale96ToForm(JSONObj.FindPath('PagesHeight').AsInteger), Screen.DesktopHeight);

      if JSONObj.FindPath('SplitRatio') <> nil then
        Form.SplitRatio := JSONObj.FindPath('SplitRatio').AsFloat
      else
        Form.SplitRatio := 0.5;

      if JSONObj.FindPath('GridHeadersHeight') <> nil then
        Form.GridHeaders.Height := Min(Form.Scale96ToForm(JSONObj.FindPath('GridHeadersHeight').AsInteger), Screen.DesktopHeight);

      if JSONObj.FindPath('GridHeadersColumnNameWidth') <> nil then
        Form.GridHeaders.Columns[COLUMN_HEADERS_NAME].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridHeadersColumnNameWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridHeadersColumnValueWidth') <> nil then
        Form.GridHeaders.Columns[COLUMN_HEADERS_VALUE].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridHeadersColumnValueWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridPluralColumnPluralWidth') <> nil then
        Form.GridPlural.Columns[COLUMN_PLURAL_PLURAL].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridPluralColumnPluralWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridCommentsColumnTypeWidth') <> nil then
        Form.GridComments.Columns[COLUMN_COMMENTS_TYPE].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridCommentsColumnTypeWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridCommentsColumnValueWidth') <> nil then
        Form.GridComments.Columns[COLUMN_COMMENTS_VALUE].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridCommentsColumnValueWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridColumnSourceTextWidth') <> nil then
        Form.Grid.Columns[COLUMN_TEXT].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridColumnSourceTextWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridColumnTranslationWidth') <> nil then
        Form.Grid.Columns[COLUMN_TRANSLATION].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridColumnTranslationWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridColumnContextWidth') <> nil then
        Form.Grid.Columns[COLUMN_CONTEXT].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridColumnContextWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridColumnReferenceWidth') <> nil then
        Form.Grid.Columns[COLUMN_REFERENCE].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridColumnReferenceWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('GridColumnPluralWidth') <> nil then
        Form.Grid.Columns[COLUMN_PLURAL].Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('GridColumnPluralWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('SortColumn') <> nil then
        Form.SortColumn := JSONObj.FindPath('SortColumn').AsInteger;

      if JSONObj.FindPath('SortOrder') <> nil then
      begin
        Form.SortOrder := TSortOrder(JSONObj.FindPath('SortOrder').AsInteger);
      end;

      if JSONObj.FindPath('WordWrapGrid') <> nil then
      begin
        Form.AWordWrapGrid.Checked := JSONObj.FindPath('WordWrapGrid').AsBoolean;
        if not Form.AWordWrapGrid.Checked and Assigned(Form.AWordWrapGrid.OnExecute) then
          Form.AWordWrapGrid.OnExecute(Form.AWordWrapGrid);
      end;
      if JSONObj.FindPath('WordWrapTranslatePanel') <> nil then
      begin
        Form.AWordWrapTranslatePanel.Checked := JSONObj.FindPath('WordWrapTranslatePanel').AsBoolean;
        if Form.AWordWrapTranslatePanel.Checked and Assigned(Form.AWordWrapTranslatePanel.OnExecute) then
          Form.AWordWrapTranslatePanel.OnExecute(Form.AWordWrapTranslatePanel);
      end;
      if JSONObj.FindPath('SpellCheckSource') <> nil then
      begin
        Form.ASpellCheckSource.Checked := JSONObj.FindPath('SpellCheckSource').AsBoolean;
        if not Form.ASpellCheckSource.Checked and Assigned(Form.ASpellCheckSource.OnExecute) then
          Form.ASpellCheckSource.OnExecute(Form.ASpellCheckSource);
      end;
      if JSONObj.FindPath('SpellCheckTranslation') <> nil then
      begin
        Form.ASpellCheckTranslation.Checked := JSONObj.FindPath('SpellCheckTranslation').AsBoolean;
        if not Form.ASpellCheckTranslation.Checked and Assigned(Form.ASpellCheckTranslation.OnExecute) then
          Form.ASpellCheckTranslation.OnExecute(Form.ASpellCheckTranslation);
      end;

      if JSONObj.FindPath('MenuHeadersChecked') <> nil then
      begin
        Form.MenuViewHeaders.Checked := JSONObj.FindPath('MenuHeadersChecked').AsBoolean;
        if Form.MenuViewHeaders.Checked and Assigned(Form.MenuViewHeaders.OnClick) then
          Form.MenuViewHeaders.OnClick(Form.MenuViewHeaders);
      end;
      if JSONObj.FindPath('MenuTranslatePanelChecked') <> nil then
      begin
        Form.MenuViewTranslatePanel.Checked := JSONObj.FindPath('MenuTranslatePanelChecked').AsBoolean;
        if Form.MenuViewTranslatePanel.Checked and Assigned(Form.MenuViewTranslatePanel.OnClick) then
          Form.MenuViewTranslatePanel.OnClick(Form.MenuViewTranslatePanel);
      end;
      if JSONObj.FindPath('MenuColumnContextChecked') <> nil then
      begin
        Form.MenuViewColumnContext.Checked := JSONObj.FindPath('MenuColumnContextChecked').AsBoolean;
        if Form.MenuViewColumnContext.Checked and Assigned(Form.MenuViewColumnContext.OnClick) then
          Form.MenuViewColumnContext.OnClick(Form.MenuViewColumnContext);
      end;
      if JSONObj.FindPath('MenuColumnReferenceChecked') <> nil then
      begin
        Form.MenuViewColumnReference.Checked := JSONObj.FindPath('MenuColumnReferenceChecked').AsBoolean;
        if Form.MenuViewColumnReference.Checked and Assigned(Form.MenuViewColumnReference.OnClick) then
          Form.MenuViewColumnReference.OnClick(Form.MenuViewColumnReference);
      end;
      if JSONObj.FindPath('MenuColumnPluralChecked') <> nil then
      begin
        Form.MenuViewColumnPlural.Checked := JSONObj.FindPath('MenuColumnPluralChecked').AsBoolean;
        if Form.MenuViewColumnPlural.Checked and Assigned(Form.MenuViewColumnPlural.OnClick) then
          Form.MenuViewColumnPlural.OnClick(Form.MenuViewColumnPlural);
      end;

      if JSONObj.FindPath('FormConfigLeft') <> nil then
        Form.ConfigManager.FormPosition.Left := Form.Scale96ToForm(JSONObj.FindPath('FormConfigLeft').AsInteger);

      if JSONObj.FindPath('FormConfigTop') <> nil then
        Form.ConfigManager.FormPosition.Top := Form.Scale96ToForm(JSONObj.FindPath('FormConfigTop').AsInteger);

      if JSONObj.FindPath('FormConfigWidth') <> nil then
        Form.ConfigManager.FormPosition.Width :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('FormConfigWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('FormConfigHeight') <> nil then
        Form.ConfigManager.FormPosition.Height :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('FormConfigHeight').AsInteger), Screen.DesktopHeight);

      if JSONObj.FindPath('FormConfigSep1') <> nil then
        Form.ConfigManager.FormPosition.Sep1 := Min(Form.Scale96ToForm(JSONObj.FindPath('FormConfigSep1').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('FormConfigSep2') <> nil then
        Form.ConfigManager.FormPosition.Sep2 := Min(Form.Scale96ToForm(JSONObj.FindPath('FormConfigSep2').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('FormSettingsLeft') <> nil then
        Form.FormSettingsLeft := Form.Scale96ToForm(JSONObj.FindPath('FormSettingsLeft').AsInteger);

      if JSONObj.FindPath('FormSettingsTop') <> nil then
        Form.FormSettingsTop := Form.Scale96ToForm(JSONObj.FindPath('FormSettingsTop').AsInteger);

      if JSONObj.FindPath('FormSettingsWidth') <> nil then
        Form.FormSettingsWidth :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('FormSettingsWidth').AsInteger), Screen.DesktopWidth);

      if JSONObj.FindPath('FormSettingsHeight') <> nil then
        Form.FormSettingsHeight :=
          Min(Form.Scale96ToForm(JSONObj.FindPath('FormSettingsHeight').AsInteger), Screen.DesktopHeight);

      if JSONObj.FindPath('ActionEditTranslationOnly') <> nil then
      begin
        Form.AEditTranslationOnly.Checked := JSONObj.FindPath('ActionEditTranslationOnly').AsBoolean;
        if Assigned(Form.AEditTranslationOnly.OnExecute) then
          Form.AEditTranslationOnly.OnExecute(Form.AEditTranslationOnly);
      end;

      if JSONObj.FindPath('Path') <> nil then
        Form.Path := JSONObj.FindPath('Path').AsString;

      // Load PO files list
      if JSONObj.FindPath('PoFiles') <> nil then
      begin
        PoFilesArray := JSONObj.FindPath('PoFiles') as TJSONArray;
        Form.PoFiles.Clear;                         // use property
        for i := 0 to PoFilesArray.Count - 1 do
          Form.PoFiles.Add(PoFilesArray.Items[i].AsString);
      end;

      // Load PO file statuses
      if JSONObj.FindPath('PoFileStatuses') <> nil then
      begin
        StatusArray := JSONObj.FindPath('PoFileStatuses') as TJSONArray;
        SetLength(TempStatusArray, StatusArray.Count);
        for i := 0 to StatusArray.Count - 1 do
          TempStatusArray[i] := TPOFileStatus(StatusArray.Items[i].AsInteger);
        // Ensure statuses count matches files count
        if Length(TempStatusArray) <> Form.PoFiles.Count then
          SetLength(TempStatusArray, Form.PoFiles.Count);
        Form.FileStatuses := TempStatusArray;       // assign via property
      end;

      if JSONObj.FindPath('AutoCheckUpdates') <> nil then
        Form.AutoCheckUpdates := JSONObj.FindPath('AutoCheckUpdates').AsBoolean;

      if JSONObj.FindPath('TranslatorName') <> nil then
        Form.TranslatorName := JSONObj.FindPath('TranslatorName').AsString;

      if JSONObj.FindPath('TranslatorEmail') <> nil then
        Form.TranslatorEmail := JSONObj.FindPath('TranslatorEmail').AsString;

      // Load main font
      if JSONObj.FindPath('FontName') <> nil then
        Form.Font.Name := JSONObj.FindPath('FontName').AsString;
      if JSONObj.FindPath('FontSize') <> nil then
        Form.Font.Size := JSONObj.FindPath('FontSize').AsInteger;
      if JSONObj.FindPath('FontStyle') <> nil then
        Form.Font.Style := TFontStyles(JSONObj.FindPath('FontStyle').AsInteger);
      if JSONObj.FindPath('FontCharset') <> nil then
        Form.Font.Charset := JSONObj.FindPath('FontCharset').AsInteger;
      if JSONObj.FindPath('FontColor') <> nil then
        Form.Font.Color := JSONObj.FindPath('FontColor').AsInteger;
      if JSONObj.FindPath('FontPitch') <> nil then
        Form.Font.Pitch := TFontPitch(JSONObj.FindPath('FontPitch').AsInteger);

      // Load RichMemo zoom factors
      if JSONObj.FindPath('MemoSourceZoom') <> nil then
        Form.MemoSource.ZoomFactor := JSONObj.FindPath('MemoSourceZoom').AsFloat;
      if JSONObj.FindPath('MemoPluralZoom') <> nil then
        Form.MemoPlural.ZoomFactor := JSONObj.FindPath('MemoPluralZoom').AsFloat;
      if JSONObj.FindPath('MemoTranslationZoom') <> nil then
        Form.MemoTranslation.ZoomFactor := JSONObj.FindPath('MemoTranslationZoom').AsFloat;
      if JSONObj.FindPath('GridEditorZoom') <> nil then
        Form.GridEditorZoom := JSONObj.FindPath('GridEditorZoom').AsFloat;

      // Load translation memory settings; the TM object is created in
      // FormCreate before this function runs, so the properties are safe
      if JSONObj.FindPath('TMEnabled') <> nil then
        Form.TMEnabled := JSONObj.FindPath('TMEnabled').AsBoolean;

      if JSONObj.FindPath('TMAutoPopulateOnSave') <> nil then
        Form.TMAutoPopulateOnSave := JSONObj.FindPath('TMAutoPopulateOnSave').AsBoolean;

      if Assigned(Form.TM) then
      begin
        if JSONObj.FindPath('TMDirectory') <> nil then
        begin
          // Fall back to the default location when the saved path is empty
          TmDirectory := Trim(JSONObj.FindPath('TMDirectory').AsString);
          if TmDirectory <> '' then
            Form.TM.Directory := TmDirectory;
        end;

        if JSONObj.FindPath('TMMaxSourceLength') <> nil then
          Form.TM.MaxSourceLength := JSONObj.FindPath('TMMaxSourceLength').AsInteger;

        if JSONObj.FindPath('TMSkipMultiline') <> nil then
          Form.TM.SkipMultiline := JSONObj.FindPath('TMSkipMultiline').AsBoolean;

        if JSONObj.FindPath('TMContextSensitive') <> nil then
          Form.TM.ContextSensitive := JSONObj.FindPath('TMContextSensitive').AsBoolean;
      end;

      // Load recent files list
      if Assigned(Form.RecentFiles) and (JSONObj.FindPath('RecentFiles') <> nil) then
      begin
        RecentArray := JSONObj.FindPath('RecentFiles') as TJSONArray;
        Form.RecentFiles.Clear;
        for i := 0 to RecentArray.Count - 1 do
          Form.RecentFiles.Add(RecentArray.Items[i].AsString);
      end;

      if JSONObj.FindPath('TranslateConfig') <> nil then
        Form.ConfigManager.ConfigFile := JSONObj.FindPath('TranslateConfig').AsString;

      if JSONObj.FindPath('RememberLastFile') <> nil then
        Form.RememberLastFile := JSONObj.FindPath('RememberLastFile').AsBoolean;

      if JSONObj.FindPath('SwitchToTable') <> nil then
        Form.SwitchToTable := JSONObj.FindPath('SwitchToTable').AsBoolean;

      if JSONObj.FindPath('ShowSuccess') <> nil then
        Form.ShowSuccess := JSONObj.FindPath('ShowSuccess').AsBoolean;

      if JSONObj.FindPath('ShowArrow') <> nil then
        Form.ShowArrow := JSONObj.FindPath('ShowArrow').AsBoolean;

      if JSONObj.FindPath('LastFile') <> nil then
        Form.LastFile := JSONObj.FindPath('LastFile').AsString;

      // Restore the interface language so SetInterfaceLanguage in FormCreate
      // applies the saved choice instead of falling back to the OS locale
      if JSONObj.FindPath('CustomPoFile') <> nil then
        Localize.CustomPoFile := JSONObj.FindPath('CustomPoFile').AsString;

      if JSONObj.FindPath('Language') <> nil then
        Form.LocalizeMenu.CurrentLanguage := JSONObj.FindPath('Language').AsString;

      // Restore the master QA switch
      if JSONObj.FindPath('QAChecksEnabled') <> nil then
        Form.ACheckEnabled.Checked := JSONObj.FindPath('QAChecksEnabled').AsBoolean;

      // Load per-language QA check options
      if JSONObj.FindPath('QACheckOptionsByLang') <> nil then
      begin
        QAMapObj := JSONObj.FindPath('QACheckOptionsByLang') as TJSONObject;
        // The dictionary may be nil when the form is only partially created
        if Assigned(Form.QACheckOptionsByLang) then
        begin
          Form.QACheckOptionsByLang.Clear;
          for i := 0 to QAMapObj.Count - 1 do
          begin
            LangObj := QAMapObj.Items[i] as TJSONObject;
            Form.QACheckOptionsByLang[QAMapObj.Names[i]] :=
              TQACheckOptionsHolder.Create(QACheckOptionsFromJSON(LangObj));
          end;
        end;
      end;

      // Proxy settings
      if JSONObj.FindPath('Proxy') <> nil then
      begin
        ProxyObj := JSONObj.FindPath('Proxy') as TJSONObject;

        Proxy := Form.Translate.Proxy;

        if ProxyObj.FindPath('ProxyMode') <> nil then
          Proxy.Mode := TProxyMode(ProxyObj.FindPath('ProxyMode').AsInteger);

        if ProxyObj.FindPath('ProxyType') <> nil then
          Proxy.Type_ := TProxyType(ProxyObj.FindPath('ProxyType').AsInteger);

        if ProxyObj.FindPath('Host') <> nil then
          Proxy.Host := ProxyObj.FindPath('Host').AsString;

        if ProxyObj.FindPath('Port') <> nil then
          Proxy.Port := ProxyObj.FindPath('Port').AsString;

        if ProxyObj.FindPath('Authentication') <> nil then
          Proxy.Authentication := ProxyObj.FindPath('Authentication').AsBoolean;

        if ProxyObj.FindPath('Login') <> nil then
          Proxy.Login := ProxyObj.FindPath('Login').AsString;

        if ProxyObj.FindPath('Password') <> nil then
          Proxy.Password := ProxyObj.FindPath('Password').AsString;

        Form.Translate.Proxy := Proxy;
      end;

      // Timeout Settings
      if JSONObj.FindPath('Timeout') <> nil then
      begin
        TimeoutObj := JSONObj.FindPath('Timeout') as TJSONObject;

        Timeout := Form.Translate.Timeout;

        if TimeoutObj.FindPath('Request') <> nil then
          Timeout.Request := TimeoutObj.FindPath('Request').AsInteger;

        if TimeoutObj.FindPath('Connection') <> nil then
          Timeout.Connection := TimeoutObj.FindPath('Connection').AsInteger;

        Form.Translate.Timeout := Timeout;
      end;

      // Load proxied configs
      Form.ConfigManager.ProxiedConfigs.Clear;
      if JSONObj.FindPath('ProxiedConfigs') <> nil then
      begin
        arrParams := JSONObj.FindPath('ProxiedConfigs') as TJSONArray;
        for i := 0 to arrParams.Count - 1 do
          Form.ConfigManager.ProxiedConfigs.Add(arrParams.Items[i].AsString);
      end;

      // Load user parameters
      // TTranslate.UserParameters may be nil early in the form lifecycle
      if Assigned(Form.Translate) and Assigned(Form.Translate.UserParameters) then
      begin
        Form.Translate.UserParameters.Clear;
        if JSONObj.FindPath('UserParameters') <> nil then
        begin
          arrParams := JSONObj.FindPath('UserParameters') as TJSONArray;
          for i := 0 to arrParams.Count - 1 do
            Form.Translate.UserParameters.Add(arrParams.Items[i].AsString);
        end;
      end;

      // Propagate the loaded font to all text controls
      Form.ApplyFont(Form.Font);

      Result := True;
    finally
      JSONData.Free;
    end;
  finally
    FileStream.Free;
  end;
end;

end.
