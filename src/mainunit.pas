//-----------------------------------------------------------------------------------
//  PoBatch © 2026 by Alexander Tverskoy
//  https://github.com/plaintool/pobatch
//  Licensed under the GNU General Public License, Version 3 (GPL-3.0)
//  You may obtain a copy of the License at https://www.gnu.org/licenses/gpl-3.0.html
//-----------------------------------------------------------------------------------

unit MainUnit;

{$mode objfpc}{$H+}

interface

uses
  Classes,
  SysUtils,
  FileUtil,
  Forms,
  ActnList,
  Controls,
  Graphics,
  Math,
  Dialogs,
  Menus,
  ComCtrls,
  StdCtrls,
  ExtCtrls,
  Grids,
  Process,
  Buttons,
  StrUtils,
  Clipbrd,
  LCLType,
  LCLIntf,
  RichMemo,
  RichMemoCellEditor,
  ObjectDictionary,
  OneShotTimer,
  SpellChecker,
  LangCodes,
  PoWrap,
  PoCheck,
  PoTM,
  AppDialogs,
  Translate,
  ConfigManager;

type
  { TformPoBatch }

  TformPoBatch = class(TForm)
    {%Region -fold Form Common}
    ACopySourceText: TAction;
    AClearIdentical: TAction;
    AClosePath: TAction;
    ACheckCaseFirstChar: TAction;
    ACheckCaseAllUpper: TAction;
    ACheckNewlines: TAction;
    ACheckPunctBracket: TAction;
    ACheckPunctEnd: TAction;
    ACheckSpaceAfterPunct: TAction;
    ACheckSpaceBeforePunct: TAction;
    ACheckSpaceDouble: TAction;
    ACheckSpaceTrailing: TAction;
    ACheckSpaceLeading: TAction;
    ACheckPluralCount: TAction;
    ACheckPlaceholderExtra: TAction;
    ACheckPlaceholderMissing: TAction;
    ACheckEnabled: TAction;
    AppDialogs: TAppDialogs;
    ARememberPath: TAction;
    ARememberFile: TAction;
    APathTranslateMissingFromMemory: TAction;
    ATranslateMissingFromMemory: TAction;
    ATranslateFromMemory: TAction;
    APathRemember: TAction;
    AGoTo: TAction;
    ASettings: TAction;
    APathClearAll: TAction;
    APathTranslateMissing: TAction;
    ATranslateMissing: TAction;
    ATranslateSelected: TAction;
    APathRescan: TAction;
    APathClearFuzzy: TAction;
    APathCopySource: TAction;
    APathShowFileInExplorer: TAction;
    APathNewFilesFromPot: TAction;
    ANewFromPot: TAction;
    AExit: TAction;
    AOpenPath: TAction;
    ASaveAs: TAction;
    ASave: TAction;
    AOpen: TAction;
    ANewWindow: TAction;
    ANew: TAction;
    AWordWrapGrid: TAction;
    AWordWrapTranslatePanel: TAction;
    ASpellCheckTranslation: TAction;
    ASpellCheckSource: TAction;
    APathRenameFiles: TAction;
    AMemoUndo: TAction;
    AMemoDefaultZoom: TAction;
    AMemoBidiRightToLeft: TAction;
    AMemoSelectAll: TAction;
    AMemoClear: TAction;
    AMemoPaste: TAction;
    AMemoCopy: TAction;
    AMemoCut: TAction;
    AMarkAsValid: TAction;
    APathValidFiles: TAction;
    ASyncWithPot: TAction;
    APathSyncFilesWithPot: TAction;
    APathSelectAll: TAction;
    APathDeleteFiles: TAction;
    AEditPluralForm: TAction;
    ApplicationProp: TApplicationProperties;
    ASelectAll: TAction;
    ACut: TAction;
    ACopy: TAction;
    APaste: TAction;
    ADelete: TAction;
    AEditTranslationOnly: TAction;
    AUndoChanges: TAction;
    // Action Languages
    ALangArabic: TAction;
    ALangBelarusian: TAction;
    ALangBulgarian: TAction;
    ALangChinese: TAction;
    ALangCzech: TAction;
    ALangDanish: TAction;
    ALangDutch: TAction;
    ALangEnglish: TAction;
    ALangFinnish: TAction;
    ALangFrench: TAction;
    ALangGerman: TAction;
    ALangGreek: TAction;
    ALangHebrew: TAction;
    ALangHindi: TAction;
    ALangIndonesian: TAction;
    ALangItalian: TAction;
    ALangJapanese: TAction;
    ALangKorean: TAction;
    ALangPolish: TAction;
    ALangPortuguese: TAction;
    ALangPortugueseBrazil: TAction;
    ALangRomanian: TAction;
    ALangRussian: TAction;
    ALangSpanish: TAction;
    ALangSwedish: TAction;
    ALangTurkish: TAction;
    ALangUkrainian: TAction;
    ALangVietnamese: TAction;
    ALangCustom: TAction;
    ActionList: TActionList;
    ConfigManager: TConfigManager;
    ContextMacintoshCR: TMenuItem;
    ContextUnixLF: TMenuItem;
    ContextWindowsCRLF: TMenuItem;
    Filter: TEdit;
    GridHeaders: TStringGrid;
    GridComments: TStringGrid;
    GridPlural: TStringGrid;
    ImagesWarning: TImageList;
    ImageQA: TImage;
    ImagesSwitch: TImageList;
    ImageSwitch: TImage;
    LabelSwitch: TLabel;
    ListPath: TListBox;
    MainMenu: TMainMenu;
    MemoSource: TRichMemo;
    MemoPlural: TRichMemo;
    MemoTranslation: TRichMemo;
    MemoQA: TMemo;
    MenuFile: TMenuItem;
    MenuFileOpen: TMenuItem;
    MenuFileSave: TMenuItem;
    MenuFileExit: TMenuItem;
    MenuFileSaveAs: TMenuItem;
    MenuFileNew: TMenuItem;
    dialogOpen: TOpenDialog;
    menuHelp: TMenuItem;
    MenuBuyMeACoffee: TMenuItem;
    MenuCheckForUpdates: TMenuItem;
    MenuAbout: TMenuItem;
    MenuFileNewWindow: TMenuItem;
    MenuAutoCheckUpdates: TMenuItem;
    MenuEditCut: TMenuItem;
    MenuEditCopy: TMenuItem;
    MenuEditCopySourceText: TMenuItem;
    MenuEditClearIdentical: TMenuItem;
    MenuEditPluralForm: TMenuItem;
    MenuHelpGNUgettext: TMenuItem;
    ContextTranslateFromMemory: TMenuItem;
    MenuTranslateRememberFile: TMenuItem;
    MenuTranslateRememberPath: TMenuItem;
    MenuViewColumnContext: TMenuItem;
    MenuViewColumnPlural: TMenuItem;
    MenuCheckPluralCount: TMenuItem;
    MenuCheckCaseFirstChar: TMenuItem;
    MenuCheckCaseAllUpper: TMenuItem;
    MenuCheckSpaceLeading: TMenuItem;
    MenuCheckSpaceTrailing: TMenuItem;
    MenuCheckSpaceDouble: TMenuItem;
    MenuCheckSpaceBeforePunct: TMenuItem;
    MenuCheckSpaceAfterPunct: TMenuItem;
    MenuCheckPunctEnd: TMenuItem;
    MenuCheckPunctBracket: TMenuItem;
    ContextPathShowFileInExplorer: TMenuItem;
    MenuTranslateMissingFromMemoryInFiles: TMenuItem;
    ContextPathTranslateMissingFromMemoryInFiles: TMenuItem;
    MenuFormatQAEnabled: TMenuItem;
    MenuTranslateMissingInFiles: TMenuItem;
    ContextPopupMarkValid: TMenuItem;
    MenuFileSettings: TMenuItem;
    MenuEditGoTo: TMenuItem;
    MenuTranslateFromMemory: TMenuItem;
    MenuTranslateMissingFromMemory: TMenuItem;
    ContextRememberTranslations: TMenuItem;
    MenuFileOpenRecent: TMenuItem;
    ContextPathClearAll: TMenuItem;
    ContextPathTranslateEmpty: TMenuItem;
    MenuTranslateMissing: TMenuItem;
    ContextPopupTranslate: TMenuItem;
    MenuTranslateSelected: TMenuItem;
    MenuTranslateConfig: TMenuItem;
    MenuTranslate: TMenuItem;
    ContextPathRescan: TMenuItem;
    ContextPathCopySource: TMenuItem;
    ContextPathClearFuzzy: TMenuItem;
    MenuSpellCheckSource: TMenuItem;
    MenuCheckNewlines: TMenuItem;
    MenuSpellCheckTranslation: TMenuItem;
    MenuFileNewFromPot: TMenuItem;
    ContextPathNewFilesFromPot: TMenuItem;
    MenuCheckPlaceholderMissing: TMenuItem;
    MenuCheckPlaceholderExtra: TMenuItem;
    MenuFormatQAChecks: TMenuItem;
    ContextPathDeleteFile: TMenuItem;
    MenuFormat: TMenuItem;
    ContextPathSelectAll: TMenuItem;
    ContextPathValidFile: TMenuItem;
    MenuEditValidFile: TMenuItem;
    ContextPathRenameFile: TMenuItem;
    ContextMemoBidiMode: TMenuItem;
    ContextMemoClear: TMenuItem;
    ContextMemoCopy: TMenuItem;
    ContextMemoCut: TMenuItem;
    ContextMemoDefaultZoom: TMenuItem;
    ContextMemoPaste: TMenuItem;
    ContextMemoSelectAll: TMenuItem;
    ContextMemoUndo: TMenuItem;
    MenuSyncWithPot: TMenuItem;
    ContextPathSyncFilesWithPot: TMenuItem;
    MenuWordWrapTranslatePanel: TMenuItem;
    MenuWordWrapGrid: TMenuItem;
    ContextPopupEditPluralForm: TMenuItem;
    MenuViewTranslatePanel: TMenuItem;
    ContextPopupCut: TMenuItem;
    ContextPopupCopy: TMenuItem;
    ContextPopupPaste: TMenuItem;
    ContextPopupDelete: TMenuItem;
    ContextPopupSelectAll: TMenuItem;
    ContextPopupCopySourceText: TMenuItem;
    ContextPopupClearIdentical: TMenuItem;
    MenuEditSelectAll: TMenuItem;
    MenuEditPaste: TMenuItem;
    MenuEditDelete: TMenuItem;
    MenuFilePathClose: TMenuItem;
    MenuViewHeaders: TMenuItem;
    MenuViewColumnReference: TMenuItem;
    MenuEdit: TMenuItem;
    MenuEditTranslationOnly: TMenuItem;
    MenuEditUndoChanges: TMenuItem;
    MenuView: TMenuItem;
    MenuFilePathOpen: TMenuItem;
    MenuLanguage: TMenuItem;
    MenuArabic: TMenuItem;
    MenuBelarusian: TMenuItem;
    MenuBulgarian: TMenuItem;
    MenuChinese: TMenuItem;
    MenuCzech: TMenuItem;
    MenuDanish: TMenuItem;
    MenuDutch: TMenuItem;
    MenuEnglish: TMenuItem;
    MenuFinnish: TMenuItem;
    MenuFrench: TMenuItem;
    MenuGerman: TMenuItem;
    MenuGreek: TMenuItem;
    MenuHebrew: TMenuItem;
    MenuHindi: TMenuItem;
    MenuIndonesian: TMenuItem;
    MenuItalian: TMenuItem;
    MenuJapanese: TMenuItem;
    MenuKorean: TMenuItem;
    MenuPolish: TMenuItem;
    MenuPortuguese: TMenuItem;
    MenuPortugueseBrazil: TMenuItem;
    MenuRomanian: TMenuItem;
    MenuRussian: TMenuItem;
    MenuSpanish: TMenuItem;
    MenuSwedish: TMenuItem;
    MenuTurkish: TMenuItem;
    MenuUkrainian: TMenuItem;
    MenuVietnamese: TMenuItem;
    MenuCustom: TMenuItem;
    Pages: TPageControl;
    PanelQA: TPanel;
    PanelTranslation: TPanel;
    PanelSource: TPanel;
    PanelPageTranslation: TPanel;
    PanelCheck: TPanel;
    PanelSwitch: TPanel;
    PanelClient: TPanel;
    PanelFilter: TPanel;
    dialogSave: TSaveDialog;
    PopupGrid: TPopupMenu;
    PopupLineEnding: TPopupMenu;
    PopupPath: TPopupMenu;
    PopupMemo: TPopupMenu;
    Separator10: TMenuItem;
    Separator11: TMenuItem;
    Separator12: TMenuItem;
    Separator13: TMenuItem;
    Separator14: TMenuItem;
    Separator15: TMenuItem;
    Separator16: TMenuItem;
    Separator17: TMenuItem;
    Separator18: TMenuItem;
    Separator19: TMenuItem;
    Separator2: TMenuItem;
    btnFilterClear: TSpeedButton;
    dialogPath: TSelectDirectoryDialog;
    Separator1: TMenuItem;
    Separator20: TMenuItem;
    Separator21: TMenuItem;
    Separator22: TMenuItem;
    Separator23: TMenuItem;
    Separator24: TMenuItem;
    Separator3: TMenuItem;
    Separator4: TMenuItem;
    Separator5: TMenuItem;
    Separator6: TMenuItem;
    Separator7: TMenuItem;
    Separator8: TMenuItem;
    Separator9: TMenuItem;
    ShapePlural: TShape;
    SpellSource: TSpellChecker;
    SpellTranslation: TSpellChecker;
    SplitterTranslate: TSplitter;
    SplitterHeaders: TSplitter;
    SplitterPages: TSplitter;
    SplitterPath: TSplitter;
    StatusBar: TStatusBar;
    Grid: TStringGrid;
    PageTranslate: TTabSheet;
    PageComments: TTabSheet;
    Translate: TTranslate;
    { Form Events }
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: boolean);
    procedure FormKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure FormDropFiles(Sender: TObject; const FileNames: array of string);
    procedure FormResize(Sender: TObject);
    { Application Events }
    procedure ApplicationPropActivate(Sender: TObject);
    procedure ApplicationPropDeactivate(Sender: TObject);
    procedure ApplicationPropException(Sender: TObject; E: Exception);
    procedure GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
    procedure ListPathExit(Sender: TObject);
    { Menu Events }
    procedure MenuViewTranslatePanelClick(Sender: TObject);
    procedure MenuViewHeadersClick(Sender: TObject);
    procedure MenuViewColumnContextClick(Sender: TObject);
    procedure MenuViewColumnReferenceClick(Sender: TObject);
    procedure MenuViewColumnPluralClick(Sender: TObject);
    procedure MenuBuyMeACoffeeClick(Sender: TObject);
    procedure MenuCheckForUpdatesClick(Sender: TObject);
    procedure MenuAutoCheckUpdatesClick(Sender: TObject);
    procedure MenuHelpGNUgettextClick(Sender: TObject);
    procedure MenuAboutClick(Sender: TObject);
    procedure MenuLineEndingClick(Sender: TObject);
    { Action Events }
    procedure ANewExecute(Sender: TObject);
    procedure ANewWindowExecute(Sender: TObject);
    procedure ANewFromPotExecute(Sender: TObject);
    procedure AOpenExecute(Sender: TObject);
    procedure ASaveExecute(Sender: TObject);
    procedure ASaveAsExecute(Sender: TObject);
    procedure AOpenPathExecute(Sender: TObject);
    procedure AClosePathExecute(Sender: TObject);
    procedure AExitExecute(Sender: TObject);
    procedure AUndoChangesExecute(Sender: TObject);
    procedure ACopyExecute(Sender: TObject);
    procedure ACutExecute(Sender: TObject);
    procedure APasteExecute(Sender: TObject);
    procedure ADeleteExecute(Sender: TObject);
    procedure ASelectAllExecute(Sender: TObject);
    procedure ACutUpdate(Sender: TObject);
    procedure ACopyUpdate(Sender: TObject);
    procedure APasteUpdate(Sender: TObject);
    procedure ADeleteUpdate(Sender: TObject);
    procedure ASelectAllUpdate(Sender: TObject);
    procedure AEditPluralFormExecute(Sender: TObject);
    procedure AEditTranslationOnlyExecute(Sender: TObject);
    procedure AMemoUndoExecute(Sender: TObject);
    procedure AMemoCutExecute(Sender: TObject);
    procedure AMemoCopyExecute(Sender: TObject);
    procedure AMemoPasteExecute(Sender: TObject);
    procedure AMemoClearExecute(Sender: TObject);
    procedure AMemoSelectAllExecute(Sender: TObject);
    procedure AMemoBidiRightToLeftExecute(Sender: TObject);
    procedure AMemoDefaultZoomExecute(Sender: TObject);
    procedure AWordWrapGridExecute(Sender: TObject);
    procedure AWordWrapTranslatePanelExecute(Sender: TObject);
    procedure ASpellCheckSourceExecute(Sender: TObject);
    procedure ASpellCheckTranslationExecute(Sender: TObject);
    procedure ACheckEnabledExecute(Sender: TObject);
    procedure ACheckCaseAllUpperExecute(Sender: TObject);
    procedure ACheckCaseFirstCharExecute(Sender: TObject);
    procedure ACheckNewlinesExecute(Sender: TObject);
    procedure ACheckPlaceholderExtraExecute(Sender: TObject);
    procedure ACheckPlaceholderMissingExecute(Sender: TObject);
    procedure ACheckPluralCountExecute(Sender: TObject);
    procedure ACheckPunctBracketExecute(Sender: TObject);
    procedure ACheckPunctEndExecute(Sender: TObject);
    procedure ACheckSpaceAfterPunctExecute(Sender: TObject);
    procedure ACheckSpaceBeforePunctExecute(Sender: TObject);
    procedure ACheckSpaceDoubleExecute(Sender: TObject);
    procedure ACheckSpaceLeadingExecute(Sender: TObject);
    procedure ACheckSpaceTrailingExecute(Sender: TObject);
    procedure ASettingsExecute(Sender: TObject);
    procedure AGoToExecute(Sender: TObject);
    procedure ARememberFileExecute(Sender: TObject);
    procedure ARememberPathExecute(Sender: TObject);
    { Action Batch Operations }
    procedure ACopySourceTextExecute(Sender: TObject);
    procedure AClearIdenticalExecute(Sender: TObject);
    procedure AMarkAsValidExecute(Sender: TObject);
    procedure ASyncWithPotExecute(Sender: TObject);
    procedure APathNewFilesFromPotExecute(Sender: TObject);
    procedure APathSyncFilesWithPotExecute(Sender: TObject);
    procedure APathValidFilesExecute(Sender: TObject);
    procedure APathRenameFilesExecute(Sender: TObject);
    procedure APathDeleteFilesExecute(Sender: TObject);
    procedure APathShowFileInExplorerExecute(Sender: TObject);
    procedure APathSelectAllExecute(Sender: TObject);
    procedure APathClearAllExecute(Sender: TObject);
    procedure APathClearFuzzyExecute(Sender: TObject);
    procedure APathCopySourceExecute(Sender: TObject);
    procedure APathRescanExecute(Sender: TObject);
    procedure APathTranslateMissingExecute(Sender: TObject);
    procedure ATranslateMissingExecute(Sender: TObject);
    procedure ATranslateSelectedExecute(Sender: TObject);
    procedure APathRememberExecute(Sender: TObject);
    procedure ATranslateFromMemoryExecute(Sender: TObject);
    procedure ATranslateMissingFromMemoryExecute(Sender: TObject);
    procedure APathTranslateMissingFromMemoryExecute(Sender: TObject);
    { Grids Universal }
    procedure GridsUniversalKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure GridUniversalColRowInserted(Sender: TObject; IsColumn: boolean; sIndex, tIndex: integer);
    procedure GridUniversalExit(Sender: TObject);
    procedure GridUniversalPrepareCanvas(Sender: TObject; aCol, aRow: integer; aState: TGridDrawState);
    { Grid Headers Events }
    procedure GridHeadersValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
    procedure GridHeadersGetCellHint(Sender: TObject; ACol, ARow: integer; var HintText: string);
    procedure GridHeadersSelectCell(Sender: TObject; aCol, aRow: integer; var CanSelect: boolean);
    { Grid Plural Events }
    procedure GridPluralValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
    { Grid Comments Events }
    procedure GridCommentsValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
    procedure GridCommentsGetCellHint(Sender: TObject; ACol, ARow: integer; var HintText: string);
    { Grid Events }
    procedure GridKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure GridHeaderClick(Sender: TObject; IsColumn: boolean; Index: integer);
    procedure GridHeaderSized(Sender: TObject; IsColumn: boolean; Index: integer);
    procedure GridCompareCells(Sender: TObject; ACol, ARow, BCol, BRow: integer; var Result: integer);
    procedure GridColRowInserted(Sender: TObject; IsColumn: boolean; sIndex, tIndex: integer);
    procedure GridMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: integer; MousePos: TPoint; var Handled: boolean);
    procedure GridGetCellHint(Sender: TObject; ACol, ARow: integer; var HintText: string);
    procedure GridSelectCell(Sender: TObject; aCol, aRow: integer; var CanSelect: boolean);
    procedure GridSelection(Sender: TObject; aCol, aRow: integer);
    procedure GridPrepareCanvas(Sender: TObject; aCol, aRow: integer; aState: TGridDrawState);
    procedure GridDrawCell(Sender: TObject; aCol, aRow: integer; aRect: TRect; aState: TGridDrawState);
    procedure GridExit(Sender: TObject);
    procedure GridTopLeftChanged(Sender: TObject);
    procedure GridSelectEditor(Sender: TObject; aCol, aRow: integer; var Editor: TWinControl);
    procedure GridValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
    { Inline Editor Events}
    procedure MemoEnter(Sender: TObject);
    procedure MemoExit(Sender: TObject);
    procedure MemoChange(Sender: TObject);
    procedure MemoKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    { Other Events }
    procedure EditControlSetBounds(Sender: TWinControl; aCol, aRow: integer; OffsetLeft: integer = 0;
      OffsetTop: integer = 3; OffsetRight: integer = -1; OffsetBottom: integer = 0);
    procedure ListPathClick(Sender: TObject);
    procedure ListPathMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: integer);
    procedure ListPathKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure ListPathDrawItem(Control: TWinControl; Index: integer; ARect: TRect; State: TOwnerDrawState);
    procedure FilterChange(Sender: TObject);
    procedure FilterKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure btnFilterClearClick(Sender: TObject);
    procedure ImageSwitchClick(Sender: TObject);
    procedure PanelPageTranslationResize(Sender: TObject);
    procedure PanelSwitchEnter(Sender: TObject);
    procedure PanelSwitchExit(Sender: TObject);
    procedure PanelSwitchPaint(Sender: TObject);
    procedure PopupMemoPopup(Sender: TObject);
    procedure PopupPathClose(Sender: TObject);
    procedure PopupPathPopup(Sender: TObject);
    procedure SpellSourceSpellCheckComplete(Sender: TObject; ErrorCount: integer);
    procedure SpellTranslationSpellCheckComplete(Sender: TObject; ErrorCount: integer);
    procedure SplitterTranslateMoved(Sender: TObject);
    procedure TranslateGetParameter(const AParamName: string; var AValue: string; var AHandled: boolean);
    procedure MemoSourceEnter(Sender: TObject);
    procedure MemoSourceChange(Sender: TObject);
    procedure MemoPluralChange(Sender: TObject);
    procedure MemoTranslationEnter(Sender: TObject);
    procedure MemoTranslationChange(Sender: TObject);
    procedure MemoPanelKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure SettingsFormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure StatusBarMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: integer);
    procedure StatusBarMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
    // Action Languages
    procedure SetInterfaceLanguage(ALangCode: string = string.Empty);
    procedure ALangCustomExecute(Sender: TObject);
    procedure ALangArabicExecute(Sender: TObject);
    procedure ALangBelarusianExecute(Sender: TObject);
    procedure ALangBulgarianExecute(Sender: TObject);
    procedure ALangChineseExecute(Sender: TObject);
    procedure ALangCzechExecute(Sender: TObject);
    procedure ALangDanishExecute(Sender: TObject);
    procedure ALangDutchExecute(Sender: TObject);
    procedure ALangEnglishExecute(Sender: TObject);
    procedure ALangFinnishExecute(Sender: TObject);
    procedure ALangFrenchExecute(Sender: TObject);
    procedure ALangGermanExecute(Sender: TObject);
    procedure ALangGreekExecute(Sender: TObject);
    procedure ALangHebrewExecute(Sender: TObject);
    procedure ALangHindiExecute(Sender: TObject);
    procedure ALangIndonesianExecute(Sender: TObject);
    procedure ALangItalianExecute(Sender: TObject);
    procedure ALangJapaneseExecute(Sender: TObject);
    procedure ALangKoreanExecute(Sender: TObject);
    procedure ALangPolishExecute(Sender: TObject);
    procedure ALangPortugueseExecute(Sender: TObject);
    procedure ALangPortugueseBrazilExecute(Sender: TObject);
    procedure ALangRomanianExecute(Sender: TObject);
    procedure ALangRussianExecute(Sender: TObject);
    procedure ALangSpanishExecute(Sender: TObject);
    procedure ALangSwedishExecute(Sender: TObject);
    procedure ALangTurkishExecute(Sender: TObject);
    procedure ALangUkrainianExecute(Sender: TObject);
    procedure ALangVietnameseExecute(Sender: TObject);
    {%EndRegion}
  private
    FRichEditor: TRichMemoCellEditor;
    FQACheckOptionsByLang: TObjectDictionary;
    FPoFile: TPoFile;
    FPoFileBackup: TPoFile;
    FFileName: string;
    FLanguage: string;
    FInitialized: boolean;
    FCommandLineFile: string;
    FUpdatingGrid: boolean;
    FPathIndex: integer;
    FLastPathIndex: integer;
    FLastRow: integer;
    FPanelFocused: boolean;
    FPoFiles: TStringList;
    FFileStatuses: TPOFileStatusArray;
    FSelectPathTimer: TTimer;
    FPathMouseSelecting: boolean;
    FPathPopupActive: boolean;
    FFilterUpdating: boolean;
    FFilterPending: boolean;
    FAnalizeGeneration: integer;
    FFormSettingsLeft: integer;
    FFormSettingsTop: integer;
    FFormSettingsWidth: integer;
    FFormSettingsHeight: integer;
    FFormSettingsSplit: integer;
    FSettingsPage: integer;
    FChanged: boolean;
    FSaving: boolean;
    FPath: string;
    FAutoCheckUpdates: boolean;
    FSortOrder: TSortOrder;
    FSortColumn: integer;
    FSplitRatio: double;
    FWordWrap: boolean;
    FRememberLastFile: boolean;
    FSwitchToTable: boolean;
    FShowSuccess: boolean;
    FShowArrow: boolean;
    FLastFile: string;
    FMaxRowHeight: integer;
    FTranslatorName: string;
    FTranslatorEmail: string;
    FLanguageCodes: TStringList;
    FPluralForms: TStringList;
    FRecentFiles: TStringList;
    FTM: TPoTranslationMemory;
    FTMAutoPopulateOnSave: boolean;
    FLastFileMTime: TDateTime;
    FLastFileSize: int64;
    FSnapshotFileName: string;
    FHasFileSnapshot: boolean;
    FCheckingFileChange: boolean;
    FBatchRunning: boolean;
    FCancelRequested: boolean;

    // Properties Methods
    procedure SetChanged(Value: boolean);
    procedure SetLanguage(const Value: string);
    procedure SetSplitRatio(Value: double);
    procedure SetWordWrap(Value: boolean);
    function GetGridEditorZoom: double;
    procedure SetGridEditorZoom(Value: double);

    // Methods File Operations
    function PromptSaveChanges: TModalResult;
    procedure HandleCommandLineParameters;
    function ValidateFileForOpen(const AFileName: string): boolean;
    function OpenFile(const AFileName: string; CheckCanClose: boolean = True): boolean;
    function OpenPath(const APath: string; Force: boolean = False): boolean;
    procedure LoadPath(Data: PtrInt);
    procedure ClosePath;
    procedure UpdatePath;
    procedure SyncPath;
    procedure SelectPath;
    function LoadFile(AFileName: string): boolean;
    function SaveFile(AFileName: string; Fast: boolean = False): boolean;
    procedure TakeFileSnapshot(const AFileName: string = '');
    procedure ClearFileSnapshot;
    function FileChangedOnDisk: boolean;
    function AskFileChanged(AIsSave: boolean = True): TModalResult;
    // Methods
    procedure UpdateInterface;
    procedure UpdateFileStatus(const AFileName: string);
    procedure UpdateSwitch(aRow: integer = -1);
    procedure UpdateQACheck(aRow: integer = -1);
    procedure UpdateSpellCheckMemo(Data: PtrInt);
    procedure SwitchCheck;
    function CanActionEnable: boolean;
    function RowEntry(aRow: integer = -1): TPOEntry;
    procedure DelayedSetMemoFocus(Data: PtrInt);
    procedure FixSplitters(Data: PtrInt);
    function CutGridsSelection: boolean;
    function CopyGridsSelection: boolean;
    function PasteGridsSelection: boolean;
    function DeleteGridsSelection: boolean;
    function SelectGridsAll: boolean;
    function EntryMatchesFilter(Entry: TPOEntry; const AFilter: string): boolean;
    function GetEntiryIndex(aRow: integer = -1): integer;
    function GetParameterValue(AName: string; out ResultOk: boolean): string;
    function DetectLanguage(const AFileName: string): string;
    procedure SaveRow(aRow: integer = -1);   // Save grid row data to model; -1 = current row
    procedure SaveGridHeaders;
    procedure FillGridPlural(aRow: integer = -1);
    procedure SaveGridPlural(aRow: integer = -1);
    procedure FillGridComments(aRow: integer = -1);
    procedure SaveGridComments(aRow: integer = -1);
    function GetHeaderPickList(const AHeaderName: string; AList: TStrings): boolean;

    // QA Check Options
    procedure SetDefaultQACheckOptions;
    procedure LoadQACheckOptionsForLanguage(const ALang: string);
    procedure SaveCurrentQACheckOptions;
    procedure ApplyQACheckOptionsToMenu;
    procedure RecheckAllQA;

    // Recent files
    procedure RebuildRecentMenu;
    procedure OpenRecentFile(Sender: TObject);
    procedure ClearRecentFiles(Sender: TObject);

    // Translation memory
    procedure RememberCurrentFileIntoMemory;
    function GetTMEnabled: boolean;
    procedure SetTMEnabled(Value: boolean);
  public
    function IsCanClose(Fast: boolean = False): boolean;
    procedure AddRecentFile(const AFileName: string);
    procedure BeginBatch;
    procedure EndBatch;
    procedure ConfigureTM(const ASourceLang, ATargetLang: string);
    procedure ReloadTM;
    procedure AnalizePath(AIndex: integer = -1; ADraw: boolean = False);
    procedure SaveGrid;
    procedure FillGrid;
    procedure FillGridHeaders;
    procedure UpdateValid(aRow: integer = -1);
    procedure UpdateTranslatePanel(aRow: integer = -1);
    procedure UpdateStatusBar;
    function NewFile(AFileName: string = string.Empty): boolean;
    procedure UpdateCaption;
    function CreatePoFileFromPot(const APotFileName, ACode: string; out ANewFileName: string): boolean;
    procedure ReloadCurrentFile(const AFileName: string);
    procedure ApplyFont(const AFont: TFont);
    procedure ApplyFileHeaders(APoFile: TPOFile; const AFileName: string);

    property Changed: boolean read FChanged write SetChanged;
    property Language: string read FLanguage write SetLanguage;
    property Path: string read FPath write FPath;
    property AutoCheckUpdates: boolean read FAutoCheckUpdates write FAutoCheckUpdates;
    property TranslatorName: string read FTranslatorName write FTranslatorName;
    property TranslatorEmail: string read FTranslatorEmail write FTranslatorEmail;
    property SortOrder: TSortOrder read FSortOrder write FSortOrder;
    property SortColumn: integer read FSortColumn write FSortColumn;
    property SplitRatio: double read FSplitRatio write SetSplitRatio;
    property PoFiles: TStringList read FPoFiles write FPoFiles;
    property RecentFiles: TStringList read FRecentFiles;
    property FileStatuses: TPOFileStatusArray read FFileStatuses write FFileStatuses;
    property WordWrap: boolean read FWordWrap write SetWordWrap;
    property GridEditorZoom: double read GetGridEditorZoom write SetGridEditorZoom;
    property QACheckOptionsByLang: TObjectDictionary read FQACheckOptionsByLang;
    property RememberLastFile: boolean read FRememberLastFile write FRememberLastFile;
    property SwitchToTable: boolean read FSwitchToTable write FSwitchToTable;
    property ShowSuccess: boolean read FShowSuccess write FShowSuccess;
    property ShowArrow: boolean read FShowArrow write FShowArrow;
    property LastFile: string read FLastFile write FLastFile;
    // Exposed for TBatchOp
    property FileName: string read FFileName write FFileName;
    property PoFile: TPoFile read FPoFile;
    property TM: TPoTranslationMemory read FTM;
    property TMEnabled: boolean read GetTMEnabled write SetTMEnabled;
    property TMAutoPopulateOnSave: boolean read FTMAutoPopulateOnSave write FTMAutoPopulateOnSave;
    property PathIndex: integer read FPathIndex write FPathIndex;
    property LastPathIndex: integer read FLastPathIndex write FLastPathIndex;
    // Settings sizes
    property FormSettingsLeft: integer read FFormSettingsLeft write FFormSettingsLeft;
    property FormSettingsTop: integer read FFormSettingsTop write FFormSettingsTop;
    property FormSettingsWidth: integer read FFormSettingsWidth write FFormSettingsWidth;
    property FormSettingsHeight: integer read FFormSettingsHeight write FFormSettingsHeight;
    property FormSettingsSplit: integer read FFormSettingsSplit write FFormSettingsSplit;
    property CancelRequested: boolean read FCancelRequested;
  end;

var
  formPoBatch: TformPoBatch;

implementation

uses Consts, FormSettings, Settings, StringGridHelper, StringHelper, ColorHelper, ControlsHelper,
  DarkUtils, CheckUpdates, OSUtils, RichMemoHelper, Localize, PascalUtils, BatchOp, DialogUtils;

  {$R *.lfm}

  { TformPoBatch }

  {%Region -fold Form Events}

procedure TformPoBatch.FormCreate(Sender: TObject);
var
  HeaderList: TStringList;
  LangDisplay: TStringList;
begin
  // Enable file dropping
  AllowDropFiles := True;

  // Initialize state
  FInitialized := False;
  FAutoCheckUpdates := True;
  FFileName := string.Empty;
  FPath := string.Empty;
  FPoFiles := TStringList.Create;
  FRecentFiles := TStringList.Create;
  FQACheckOptionsByLang := TObjectDictionary.Create;
  SetLength(FFileStatuses, 0);
  FCommandLineFile := string.Empty;
  FTranslatorName := string.Empty;
  FTranslatorEmail := string.Empty;
  FRememberLastFile := True;
  FSwitchToTable := True;
  FShowSuccess := True;
  FShowArrow := True;
  FLastFile := string.Empty;
  FSortColumn := -1;
  FSortOrder := soAscending;
  FLastPathIndex := -1;
  FLastRow := -1;
  FSplitRatio := 0.5;
  FPathIndex := -1;
  FLastPathIndex := -1;
  FWordWrap := True;
  FPathMouseSelecting := False;
  FPathPopupActive := False;
  FSaving := False;
  FFilterUpdating := False;
  FFilterPending := False;
  FAnalizeGeneration := 0;

  FFormSettingsLeft := 0;
  FFormSettingsTop := 0;
  FFormSettingsWidth := 0;
  FFormSettingsHeight := 0;
  FFormSettingsSplit := 0;
  FSettingsPage := 0;

  {$IFDEF WINDOWS}
  PanelCheck.Height := 35;
  {$ELSE}
  PanelCheck.Height := 42;
  {$ENDIF}

  // Initialize components
  SpellSource.DicPath := TOS.GetSettingsDirectory('plaintool', 'dic');
  SpellTranslation.DicPath := TOS.GetSettingsDirectory('plaintool', 'dic');

  Grid.GridLineColor := TDarkUtils.ThemeColor(clLine, clLineDark);
  Grid.AlternateColor := TDarkUtils.ThemeColor(clLightGray, clLightGrayDark);
  GridHeaders.GridLineColor := TDarkUtils.ThemeColor(clLine, clLineDark);
  GridPlural.GridLineColor := TDarkUtils.ThemeColor(clLine, clLineDark);
  GridComments.GridLineColor := TDarkUtils.ThemeColor(clLine, clLineDark);
  ImageSwitch.ImageIndex := TDarkUtils.ThemeValue(0, 2);
  Grid.ExtendedColSizing := True;

  // Create FPoFile object
  FPoFile := TPoFile.Create;
  FPoFileBackup := TPoFile.Create;

  // Create the translation memory; the language pair is configured lazily
  // as soon as a document with a known language is opened or saved
  FTM := TPoTranslationMemory.Create;
  FTM.Directory := TOS.GetSettingsDirectory(APP_NAME, 'TranslationMemory');
  FTM.MaxSourceLength := 100;
  FTM.SkipMultiline := True;
  FTM.ContextSensitive := True;
  FTM.Enabled := True;
  FTMAutoPopulateOnSave := True;

  // File change detection state; the first snapshot is taken on load/save
  FHasFileSnapshot := False;
  FSnapshotFileName := '';
  FLastFileMTime := 0;
  FLastFileSize := 0;
  FCheckingFileChange := False;

  ConfigManager.AppName := APP_NAME;

  // Upper bound for a single row height, so a row cannot grow taller than the visible grid area
  FMaxRowHeight := Screen.Height div 3;
  if FMaxRowHeight < Grid.DefaultRowHeight then
    FMaxRowHeight := Grid.DefaultRowHeight;

  MemoSource.UpdateState(5);
  MemoTranslation.UpdateState(5);
  MemoPlural.UpdateState(5);

  FRichEditor := TRichMemoCellEditor.Create(Grid);
  FRichEditor.PopupMenu := PopupMemo;
  FRichEditor.ScrollBars := ssAutoVertical;

  {$IFDEF WINDOWS}
  // Enable smart word selection mode
  MemoSource.EnableSmartSelection;
  MemoTranslation.EnableSmartSelection;
  MemoPlural.EnableSmartSelection;
  FRichEditor.EnableSmartSelection;
  {$ELSE}
  // Enable custom undo mode
  MemoSource.EnableUndo;
  MemoTranslation.EnableUndo;
  MemoPlural.EnableUndo;
  FRichEditor.EnableUndo;
  {$ENDIF}

  // Headers pick list
  HeaderList := TPOFile.GetHeaderNames;
  try
    GridHeaders.Columns[COLUMN_HEADERS_NAME].PickList.Assign(HeaderList);
  finally
    HeaderList.Free;
  end;

  if Assigned(PopupLineEnding) and (PopupLineEnding.Items.Count >= 3) then
  begin
    PopupLineEnding.Items[0].Tag := Ord(pleCRLF);
    PopupLineEnding.Items[1].Tag := Ord(pleLF);
    PopupLineEnding.Items[2].Tag := Ord(pleCR);
  end;

  // Language codes pick list, switched per-row in GridHeadersSelectCell
  FLanguageCodes := TStringList.Create;
  LangDisplay := TStringList.Create;
  try
    GetLanguageLists(LangDisplay, FLanguageCodes);
  finally
    LangDisplay.Free;
  end;

  // Distinct Plural-Forms values from the language table
  FPluralForms := TStringList.Create;
  GetAllPluralForms(FPluralForms);

  // LoadSettings
  LoadFormSettings(Self);

  // Build the recent files submenu from the loaded list
  RebuildRecentMenu;

  NewFile;

  // Components state after settings loaded
  SpellSource.Enabled := ASpellCheckSource.Checked;
  SpellTranslation.Enabled := ASpellCheckTranslation.Checked;

  // Load the menu state
  MenuAutoCheckUpdates.Checked := FAutoCheckUpdates;
  MenuFormatQAChecks.Enabled := ACheckEnabled.Checked;

  // Handle command line parameters
  HandleCommandLineParameters;

  // Set language
  SetInterfaceLanguage(Localize.Language);
end;

procedure TformPoBatch.FormDestroy(Sender: TObject);
begin
  // Stop any pending timer callback that references this form
  if Assigned(FSelectPathTimer) then
    ClearTimeout(FSelectPathTimer);

  // A failed settings save must never abort the cleanup below
  try
    SaveFormSettings(Self);
  except
    ; // Swallow; leaves the next run without the last layout, but no leaks
  end;

  FreeAndNil(FPoFile);
  FreeAndNil(FPoFileBackup);
  SetLength(FFileStatuses, 0);
  FreeAndNil(FPoFiles);
  FreeAndNil(FRecentFiles);
  FreeAndNil(FQACheckOptionsByLang);
  FreeAndNil(FLanguageCodes);
  FreeAndNil(FPluralForms);
  FreeAndNil(FTM);
end;

procedure TformPoBatch.FormShow(Sender: TObject);
var
  CmdDir: string = string.Empty;
begin
  if not FInitialized then
  begin
    FInitialized := True;

    // Paint Form
    if not Application.Terminated then
    begin
      OnShow := nil;
      Visible := True;
      OnShow := @FormShow;
      Application.ProcessMessages;
    end
    else
      Exit;

    if Grid.Visible and Grid.CanFocus and Grid.CanSetFocus then
      Grid.SetFocus;

    // When a file is passed on the command line, switch the current path to
    // its folder only if a path was already open and the folders differ.
    // A closed path stays closed - the file opens as a standalone document
    if FCommandLineFile <> string.Empty then
    begin
      CmdDir := ExcludeTrailingPathDelimiter(ExpandFileName(ExtractFilePath(FCommandLineFile)));
      if (FPath <> string.Empty) and (CmdDir <> ExcludeTrailingPathDelimiter(FPath)) and DirectoryExists(CmdDir) then
      begin
        FPath := CmdDir;
        FPoFiles.Clear;
        SetLength(FFileStatuses, 0);
        FPathIndex := -1;
        FLastPathIndex := -1;
      end;
    end;

    // Load Path
    Application.QueueAsyncCall(@LoadPath, 0);

    // Open file from command line if specified, otherwise restore the last
    // opened file, or start with a new document
    if FCommandLineFile <> string.Empty then
    begin
      if not OpenFile(FCommandLineFile) then
        NewFile;
    end
    else if FRememberLastFile and (FLastFile <> string.Empty) and FileExists(FLastFile) then
    begin
      if not OpenFile(FLastFile) then
        NewFile;
    end
    else
      NewFile;
  end;

  PanelTranslation.Height := Round((PanelSource.Height + PanelTranslation.Height) * FSplitRatio);

  if AutoCheckUpdates then
    StartUpdateCheck(REPO, APP_NAME);
end;

procedure TformPoBatch.FormCloseQuery(Sender: TObject; var CanClose: boolean);
begin
  // Stop the path timer before any user prompt so it cannot fire
  // during destruction (e.g. while the save dialog is up)
  if Assigned(FSelectPathTimer) then
    ClearTimeout(FSelectPathTimer);

  CanClose := IsCanClose;
end;

procedure TformPoBatch.FormKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  // Never treat AltGr-like input as a shortcut
  if TLocalize.IsCharInputModifier(Shift) then Exit;

  // ESC during a long-running batch operation asks to stop it;
  // the confirmation is shown only once per batch
  if FBatchRunning and not FCancelRequested and (Key = VK_ESCAPE) then
  begin
    Key := 0;
    if MessageDlg(rcancelbatchtitle, rcancelbatchconfirm, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      FCancelRequested := True;
    Exit;
  end;

  // Ctrl+F focuses the filter box and selects its content so typing
  // immediately replaces the previous query
  if (Key = Ord('F')) and (Shift = [ssCtrl]) then
  begin
    if Filter.CanFocus then
    begin
      Filter.SetFocus;
      Filter.SelectAll;
    end;
    Key := 0;
    Exit;
  end;

  if ActiveControl = PanelSwitch then
  begin
    if Key = VK_SPACE then
      SwitchCheck;
  end;
end;

procedure TformPoBatch.FormDropFiles(Sender: TObject; const FileNames: array of string);
begin
  if Length(FileNames) = 0 then
    Exit;

  // Get the first dropped file
  OpenFile(FileNames[0]);
end;

procedure TformPoBatch.FormResize(Sender: TObject);
begin
  // Close the active cell editor: cell rects change during a resize
  // (columns reflow, row heights update) and the editor would be left
  // outside its cell
  if Assigned(Grid) and Grid.EditorMode then
    Grid.EditorMode := False;

  Application.QueueAsyncCall(@FixSplitters, 0);
end;

{%EndRegion}

{%Region -fold Application Events}

procedure TformPoBatch.ApplicationPropActivate(Sender: TObject);
begin
  Invalidate;

  // Ignore the very first activation and any nested activation that can be
  // triggered by our own modal dialogs
  if not FInitialized or FCheckingFileChange then
    Exit;
  if FSaving or Application.Terminated then
    Exit;
  if not FHasFileSnapshot or (FFileName = '') then
    Exit;
  if not FileChangedOnDisk then
    Exit;

  FCheckingFileChange := True;
  try
    if not Changed then
    begin
      // No local edits: reload silently so the editor matches the disk
      if LoadFile(FFileName) then
      begin
        FillGrid;
        FillGridHeaders;
        UpdateTranslatePanel;
        Changed := False;
        StatusBar.Panels[0].Text := rfilereloaded;
      end;
    end
    else
    begin
      // Local edits and the file on disk was modified: ask the user
      case AskFileChanged(False) of
        mrYes:
          // Keep my changes: update the snapshot so the dialog does not
          // repeat on every activation; the user's version will be written
          // on the next save
          TakeFileSnapshot;
        mrNo:
          // Reload: discard local changes and pick up the on-disk version
          if LoadFile(FFileName) then
          begin
            FillGrid;
            FillGridHeaders;
            UpdateTranslatePanel;
            Changed := False;
            StatusBar.Panels[0].Text := rfilereloaded;
          end;
          // mrCancel (or any other result): do nothing, ask again next time
        else
          ;
      end;
    end;
  finally
    FCheckingFileChange := False;
  end;
end;

procedure TformPoBatch.ApplicationPropDeactivate(Sender: TObject);
begin
  Invalidate;
end;

procedure TformPoBatch.ApplicationPropException(Sender: TObject; E: Exception);
begin
  {$IFDEF DEBUG}
  TOS.Log(APP_NAME,
    'Unhandled exception (' + E.ClassName + '): ' + E.Message + LineEnding + TOS.GetExceptionStackTrace(E));
  {$ENDIF}
  MessageDlg(APP_NAME, E.Message, mtWarning, [mbOK], 0);
end;

procedure TformPoBatch.GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
begin
  // Cancel a stuck selection drag in the grid
  Grid.FixStuckSelection(Shift);
end;

{%EndRegion}

{%Region -fold Menu Events}

procedure TformPoBatch.MenuViewHeadersClick(Sender: TObject);
begin
  GridHeaders.Visible := MenuViewHeaders.Checked;
  SplitterHeaders.Visible := MenuViewHeaders.Checked;
  Application.QueueAsyncCall(@FixSplitters, 0);
end;

procedure TformPoBatch.MenuViewTranslatePanelClick(Sender: TObject);
begin
  Grid.EditorMode := False;
  Pages.Visible := MenuViewTranslatePanel.Checked;
  SplitterPages.Visible := MenuViewTranslatePanel.Checked;
  if MenuViewTranslatePanel.Checked then
  begin
    UpdateTranslatePanel;
    SpellSource.CheckNow;
    SpellTranslation.CheckNow;
  end;
  Application.QueueAsyncCall(@FixSplitters, 0);
end;

procedure TformPoBatch.MenuViewColumnContextClick(Sender: TObject);
begin
  Grid.Columns[COLUMN_CONTEXT].Visible := MenuViewColumnContext.Checked;
  if Grid.Columns[COLUMN_CONTEXT].Visible and (Grid.Columns[COLUMN_CONTEXT].Width = 0) then
    Grid.Columns[COLUMN_CONTEXT].Width := 240;
end;

procedure TformPoBatch.MenuViewColumnReferenceClick(Sender: TObject);
begin
  Grid.Columns[COLUMN_REFERENCE].Visible := MenuViewColumnReference.Checked;
  if Grid.Columns[COLUMN_REFERENCE].Visible and (Grid.Columns[COLUMN_REFERENCE].Width = 0) then
    Grid.Columns[COLUMN_REFERENCE].Width := 240;
end;

procedure TformPoBatch.MenuViewColumnPluralClick(Sender: TObject);
begin
  Grid.Columns[COLUMN_PLURAL].Visible := MenuViewColumnPlural.Checked;
  if Grid.Columns[COLUMN_PLURAL].Visible and (Grid.Columns[COLUMN_PLURAL].Width = 0) then
    Grid.Columns[COLUMN_PLURAL].Width := 240;
end;

procedure TformPoBatch.MenuBuyMeACoffeeClick(Sender: TObject);
begin
  AppDialogs.ShowDonate;
end;

procedure TformPoBatch.MenuCheckForUpdatesClick(Sender: TObject);
var
  LatestVersion: string;
begin
  CheckGithubLatestVersion(LatestVersion, REPO, APP_NAME);
end;

procedure TformPoBatch.MenuAutoCheckUpdatesClick(Sender: TObject);
begin
  FAutoCheckUpdates := MenuAutoCheckUpdates.Checked;
end;

procedure TformPoBatch.MenuHelpGNUgettextClick(Sender: TObject);
begin
  OpenUrl((Sender as TMenuItem).Hint);
end;

procedure TformPoBatch.MenuAboutClick(Sender: TObject);
begin
  AppDialogs.ShowAbout;
end;

procedure TformPoBatch.MenuLineEndingClick(Sender: TObject);
var
  NewStyle: TPOLineEndingStyle;
begin
  if not Assigned(FPoFile) then
    Exit;
  if not (Sender is TMenuItem) then
    Exit;

  NewStyle := TPOLineEndingStyle(TMenuItem(Sender).Tag);
  if FPoFile.LineEndingStyle = NewStyle then
    Exit;

  // Only the save-time style changes; the next save must use the new
  // breaks, so mark the document as modified
  FPoFile.LineEndingStyle := NewStyle;
  Changed := True;
  UpdateStatusBar;
end;

{%EndRegion}

{%Region -fold Action Events}

procedure TformPoBatch.ANewExecute(Sender: TObject);
begin
  if not IsCanClose then Exit;

  NewFile;
end;

procedure TformPoBatch.ANewWindowExecute(Sender: TObject);
var
  Process: TProcess;
begin
  if Screen.ActiveForm <> Self then exit;

  SaveFormSettings(self); // Save setting for new process

  Process := TProcess.Create(nil); // Create a new process
  try
    Process.Executable := ParamStr(0); // Set the executable to the current application
    Process.Options := []; // No wait, open and forget
    Process.Execute; // Execute the new instance
  finally
    Process.Free; // Free the process object
  end;
end;

procedure TformPoBatch.ANewFromPotExecute(Sender: TObject);
var
  PotFileName: string;
  Code: string = string.Empty;
begin
  // Ask to save current changes if modified - abort if user cancels
  if not IsCanClose(True) then
    Exit;

  // Let the user choose a POT file
  dialogOpen.FilterIndex := 2;
  if not dialogOpen.Execute then
    Exit;

  PotFileName := dialogOpen.FileName;
  if not FileExists(PotFileName) then
  begin
    ShowMessageFmt(rpotnotfound, [PotFileName]);
    Exit;
  end;

  // Ask the user to choose the target language for the new PO file
  if not SelectLanguage(Code, [cqoEditable]) then
    Exit;

  // Load the POT content into the model, this also refreshes the current state
  if not LoadFile(PotFileName) then
    Exit;

  // Fill in the standard headers in the canonical order and set the chosen language
  FPoFile.ApplyDefaultHeaders(Code, 'PoBatch ' + GetAppVersion);

  Language := Code;
  LoadQACheckOptionsForLanguage(FLanguage);
  ApplyQACheckOptionsToMenu;

  // The result is a new unsaved document, so clear the file name
  FFileName := string.Empty;

  // Take a snapshot of the initial state for the undo action
  FPoFileBackup.Assign(FPoFile);
  Changed := True;

  // Refresh grids and UI to reflect the loaded POT
  FillGrid;
  FillGridHeaders;
  UpdateTranslatePanel;
  SyncPath;
  UpdateInterface;
end;

procedure TformPoBatch.AOpenExecute(Sender: TObject);
begin
  if not IsCanClose then Exit;

  dialogOpen.FilterIndex := 1;
  if dialogOpen.Execute then
    OpenFile(dialogOpen.FileName, False);
end;

procedure TformPoBatch.ASaveExecute(Sender: TObject);
begin
  if FFileName = string.Empty then
  begin
    // No filename yet, use Save As dialog
    ASaveAs.Execute;
  end
  else
  begin
    // Save to current file
    if SaveFile(FFileName) then
    begin
      Changed := False;
      UpdateFileStatus(FFileName);
    end;
  end;
end;

procedure TformPoBatch.ASaveAsExecute(Sender: TObject);
var
  TempFileName: string;
begin
  // Set initial filename in dialog
  if FFileName <> string.Empty then
    dialogSave.FileName := ExtractFileName(FFileName)
  else
    dialogSave.FileName := 'untitled.po';

  if dialogSave.Execute then
  begin
    TempFileName := dialogSave.FileName;

    // Ensure file has extension
    if ExtractFileExt(TempFileName) = string.Empty then
      TempFileName := TempFileName + '.po';

    if SaveFile(TempFileName) then
    begin
      FFileName := TempFileName;
      AddRecentFile(FFileName);
      Changed := False;
      if ExtractFilePath(TempFileName) = IncludeTrailingPathDelimiter(FPath) then
      begin
        if OpenPath(FPath, True) then
        begin
          UpdatePath;
          AnalizePath(-1, True);
        end;
      end;
    end;
  end;
end;

procedure TformPoBatch.AOpenPathExecute(Sender: TObject);
var
  DefaultDir: string = string.Empty;
begin
  // Start the folder dialog at the folder of the currently opened file,
  // falling back to the last opened path when there is no file
  if FFileName <> string.Empty then
    DefaultDir := ExtractFilePath(FFileName)
  else
    DefaultDir := FPath;

  DefaultDir := ExcludeTrailingPathDelimiter(DefaultDir);
  if (DefaultDir <> string.Empty) and DirectoryExists(DefaultDir) then
    dialogPath.InitialDir := DefaultDir;

  if dialogPath.Execute then
  begin
    if not OpenPath(dialogPath.FileName, True) then
    begin
      ShowMessage(rnopofilesfound);
      Exit;
    end;
    FPath := dialogPath.FileName;
    SetLength(FFileStatuses, 0);
    UpdatePath;
    AnalizePath(-1, True);
  end;
end;

procedure TformPoBatch.AClosePathExecute(Sender: TObject);
begin
  ClosePath;
end;

procedure TformPoBatch.AExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TformPoBatch.AUndoChangesExecute(Sender: TObject);
begin
  if not Changed then
    Exit;

  if MessageDlg(rdiscardchanges, mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  Grid.EditorMode := False;
  FPoFile.Assign(FPoFileBackup);
  FPoFile.QAChecksEnabled := ACheckEnabled.Checked;
  FillGrid;
  FillGridHeaders;
  UpdateTranslatePanel;
  Changed := False;
end;

procedure TformPoBatch.ACutExecute(Sender: TObject);
begin
  CutGridsSelection;
end;

procedure TformPoBatch.ACopyExecute(Sender: TObject);
begin
  CopyGridsSelection;
end;

procedure TformPoBatch.APasteExecute(Sender: TObject);
begin
  PasteGridsSelection;
end;

procedure TformPoBatch.ADeleteExecute(Sender: TObject);
begin
  DeleteGridsSelection;
end;

procedure TformPoBatch.ASelectAllExecute(Sender: TObject);
begin
  SelectGridsAll;
end;

procedure TformPoBatch.ACutUpdate(Sender: TObject);
begin
  ACut.Enabled := CanActionEnable;
end;

procedure TformPoBatch.ACopyUpdate(Sender: TObject);
begin
  ACopy.Enabled := CanActionEnable;
end;

procedure TformPoBatch.APasteUpdate(Sender: TObject);
begin
  APaste.Enabled := CanActionEnable;
end;

procedure TformPoBatch.ADeleteUpdate(Sender: TObject);
begin
  ADelete.Enabled := CanActionEnable;
end;

procedure TformPoBatch.ASelectAllUpdate(Sender: TObject);
begin
  ASelectAll.Enabled := CanActionEnable;
end;

procedure TformPoBatch.AMemoUndoExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    AMemo.Undo;
  end;
end;

procedure TformPoBatch.AMemoCutExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    if not AMemo.ReadOnly then
    begin
      AMemo.CutToClipboard;
      AMemo.UpdateState;
    end;
  end;
end;

procedure TformPoBatch.AMemoCopyExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    AMemo.CopyToClipboard;
  end;
end;

procedure TformPoBatch.AMemoPasteExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    if not AMemo.ReadOnly then
    begin
      AMemo.PasteFromClipboard;
      AMemo.UpdateState;
    end;
  end;
end;

procedure TformPoBatch.AMemoClearExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    if not AMemo.ReadOnly then
      AMemo.ClearSelection;
  end;
end;

procedure TformPoBatch.AMemoSelectAllExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    AMemo.SelectAll;
  end;
end;

procedure TformPoBatch.AMemoBidiRightToLeftExecute(Sender: TObject);
var
  AMemo: TRichMemo = nil;
begin
  // Use PopupComponent if the action was triggered from the context menu
  if PopupMemo.PopupComponent is TRichMemo then
    AMemo := TRichMemo(PopupMemo.PopupComponent)
  else if Self.ActiveControl is TRichMemo then
    AMemo := TRichMemo(Self.ActiveControl);

  if Assigned(AMemo) then
  begin
    if AMemoBidiRightToLeft.Checked then
      AMemo.BiDiMode := bdRightToLeft
    else
      AMemo.BiDiMode := bdLeftToRight;

    AMemo.ApplyBidiMode;
  end;
end;

procedure TformPoBatch.AMemoDefaultZoomExecute(Sender: TObject);
var
  AMemo: TRichMemo;
begin
  if Self.ActiveControl is TRichMemo then
  begin
    AMemo := Self.ActiveControl as TRichMemo;
    AMemo.ZoomFactor := 1;
  end;
end;

procedure TformPoBatch.AWordWrapGridExecute(Sender: TObject);
begin
  WordWrap := MenuWordWrapGrid.Checked;
end;

procedure TformPoBatch.AWordWrapTranslatePanelExecute(Sender: TObject);
begin
  MemoSource.WordWrap := MenuWordWrapTranslatePanel.Checked;
  MemoPlural.WordWrap := MenuWordWrapTranslatePanel.Checked;
  MemoTranslation.WordWrap := MenuWordWrapTranslatePanel.Checked;
end;

procedure TformPoBatch.ASpellCheckSourceExecute(Sender: TObject);
begin
  SpellSource.Enabled := ASpellCheckSource.Checked;
  if not SpellSource.Enabled then
    SpellSource.ClearErrors;
end;

procedure TformPoBatch.ASpellCheckTranslationExecute(Sender: TObject);
begin
  SpellTranslation.Enabled := ASpellCheckTranslation.Checked;
  if not SpellTranslation.Enabled then
    SpellTranslation.ClearErrors;
end;

procedure TformPoBatch.ACheckEnabledExecute(Sender: TObject);
begin
  // Mirror the master switch onto the model. The per-language options in
  // FQACheckOptions stay untouched, so the individual ACheck* checkboxes
  // keep their state when the master switch is toggled back on
  FPoFile.QAChecksEnabled := ACheckEnabled.Checked;

  // The submenu with individual toggles is only usable when the master
  // switch is on
  MenuFormatQAChecks.Enabled := ACheckEnabled.Checked;

  RecheckAllQA;
end;

procedure TformPoBatch.ACheckCaseFirstCharExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.CaseFirstChar := ACheckCaseFirstChar.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckCaseAllUpperExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.CaseAllUpper := ACheckCaseAllUpper.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckNewlinesExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.Newlines := ACheckNewlines.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckPunctBracketExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.PunctBracket := ACheckPunctBracket.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckPunctEndExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.PunctEnd := ACheckPunctEnd.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckSpaceAfterPunctExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.SpaceAfterPunct := ACheckSpaceAfterPunct.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckSpaceBeforePunctExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.SpaceBeforePunct := ACheckSpaceBeforePunct.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckSpaceDoubleExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.SpaceDouble := ACheckSpaceDouble.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckSpaceLeadingExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.SpaceLeading := ACheckSpaceLeading.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckSpaceTrailingExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.SpaceTrailing := ACheckSpaceTrailing.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckPlaceholderMissingExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.PlaceholderMissing := ACheckPlaceholderMissing.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckPlaceholderExtraExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.PlaceholderExtra := ACheckPlaceholderExtra.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.ACheckPluralCountExecute(Sender: TObject);
var
  Opt: TQACheckOptions;
begin
  Opt := FPoFile.QACheckOptions;
  Opt.PluralCount := ACheckPluralCount.Checked;
  FPoFile.QACheckOptions := Opt;
  SaveCurrentQACheckOptions;
  RecheckAllQA;
end;

procedure TformPoBatch.AEditPluralFormExecute(Sender: TObject);
var
  OldValue, Value: string;
begin
  Value := Grid.Cells[CELL_PLURAL, Grid.Row];
  OldValue := Value;
  Grid.EditorMode := False;

  TDialogUtils.InputQueryLite(rpluralformtitle, rpluralformenter, Value);
  if (Value = string.empty) and ((OldValue = string.Empty) or (MessageDlg(rdeletepluraltitle, rdeletepluralconfirm,
    mtConfirmation, mbYesNo, 0) <> mrYes)) then
    Exit;

  if (OldValue <> Value) then
  begin
    Grid.Cells[CELL_PLURAL, Grid.Row] := Value;
    UpdateTranslatePanel;
    Changed := True;
  end;
end;

procedure TformPoBatch.AEditTranslationOnlyExecute(Sender: TObject);
begin
  GridHeaders.EditorMode := False;
  GridHeaders.Columns[COLUMN_HEADERS_NAME].ReadOnly := AEditTranslationOnly.Checked;

  Grid.EditorMode := False;
  Grid.Columns[COLUMN_VALID].ReadOnly := True;
  Grid.Columns[COLUMN_TEXT].ReadOnly := AEditTranslationOnly.Checked;
  Grid.Columns[COLUMN_REFERENCE].ReadOnly := AEditTranslationOnly.Checked;
  Grid.Columns[COLUMN_CONTEXT].ReadOnly := AEditTranslationOnly.Checked;
  Grid.Columns[COLUMN_PLURAL].ReadOnly := AEditTranslationOnly.Checked;
  Grid.Columns[COLUMN_FUZZY].ReadOnly := AEditTranslationOnly.Checked;

  MemoSource.ReadOnly := AEditTranslationOnly.Checked;
  MemoPlural.ReadOnly := AEditTranslationOnly.Checked;

  AEditPluralForm.Enabled := not AEditTranslationOnly.Checked;

  GridPlural.EditorMode := False;
  GridComments.EditorMode := False;

  if AEditTranslationOnly.Checked then
  begin
    GridHeaders.Options := GridHeaders.Options - [goAutoAddRows];
    Grid.Options := Grid.Options - [goAutoAddRows];
    GridPlural.Options := GridPlural.Options - [goAutoAddRows];
    GridComments.Options := GridComments.Options - [goAutoAddRows];
    GridComments.Options := GridComments.Options - [goEditing];
  end
  else
  begin
    GridHeaders.Options := GridHeaders.Options + [goAutoAddRows];
    Grid.Options := Grid.Options + [goAutoAddRows];
    GridPlural.Options := GridPlural.Options + [goAutoAddRows];
    GridComments.Options := GridComments.Options + [goAutoAddRows];
    GridComments.Options := GridComments.Options + [goEditing];
  end;
end;

procedure TformPoBatch.ASettingsExecute(Sender: TObject);
begin
  // If the settings form is visible, just raise it up
  if Assigned(formSettingsPoBatch) and formSettingsPoBatch.Visible then
  begin
    formSettingsPoBatch.BringToFront;
    if formSettingsPoBatch.CanSetFocus then
      formSettingsPoBatch.SetFocus;
    Exit;
  end;

  formSettingsPoBatch := TformSettingsPoBatch.Create(Application);
  formSettingsPoBatch.OnClose := @SettingsFormClose;

  formSettingsPoBatch.Position := poDesigned;
  if FormSettingsLeft > 0 then
    formSettingsPoBatch.Left := FormSettingsLeft
  else
    formSettingsPoBatch.Position := poDesktopCenter;
  if FormSettingsTop > 0 then
    formSettingsPoBatch.Top := FormSettingsTop
  else
    formSettingsPoBatch.Position := poDesktopCenter;
  if FormSettingsWidth > 0 then
    formSettingsPoBatch.Width := FormSettingsWidth;
  if FormSettingsHeight > 0 then
    formSettingsPoBatch.Height := FormSettingsHeight;
  if FormSettingsSplit > 0 then
    formSettingsPoBatch.ListPages.Width := FormSettingsSplit;

  formSettingsPoBatch.PagesSettings.ActivePageIndex := FSettingsPage;
  formSettingsPoBatch.ListPages.ItemIndex := FSettingsPage;

  formSettingsPoBatch.Show;
end;

procedure TformPoBatch.AGoToExecute(Sender: TObject);
var
  Value: string = string.Empty;
  TargetIndex: integer = 0;
  i: integer = 0;
  Found: boolean = False;
begin
  if Grid.RowCount <= Grid.FixedRows then
    Exit;

  if not TDialogUtils.InputQueryLite(rgotoentrytitle, rgotoentryprompt, Value, True) then
    Exit;

  if not TryStrToInt(Value, TargetIndex) then
  begin
    MessageDlg(rerrortitle, Format(rinvalidnumber, [Value]), mtWarning, [mbOK], 0);
    Exit;
  end;

  for i := Grid.FixedRows to Grid.RowCount - 1 do
    if StrToIntDef(Grid.Cells[0, i], -1) = TargetIndex then
    begin
      Grid.Row := i;
      Found := True;
      Break;
    end;

  if not Found then
    MessageDlg(rerrortitle, Format(rnotfoundentry, [Value]), mtWarning, [mbOK], 0)
  else
  begin
    if Grid.CanFocus then
      Grid.SetFocus;
    UpdateTranslatePanel;
  end;
end;

procedure TformPoBatch.ARememberFileExecute(Sender: TObject);
var
  TempPoFile: TPoFile;
  AFileName, FileSrc, FileTgt: string;
  ImportResult: TTMImportResult;
begin
  if not Assigned(FTM) then
    Exit;

  // Do not bother the user with a file dialog when the memory is off
  if not FTM.Enabled then
  begin
    MessageDlg(rerrortitle, rmemorydisabled, mtWarning, [mbOK], 0);
    Exit;
  end;

  // Let the user choose a single PO file
  dialogOpen.FilterIndex := 1;
  if not dialogOpen.Execute then
    Exit;

  AFileName := dialogOpen.FileName;
  if not FileExists(AFileName) then
  begin
    MessageDlg(rerrortitle, Format(rerrornotexistine, [AFileName]), mtError, [mbOK], 0);
    Exit;
  end;

  TempPoFile := TPoFile.Create;
  try
    try
      TempPoFile.LoadFromFile(AFileName);
    except
      on E: Exception do
      begin
        MessageDlg(rloaderrortitle, Format(rloaderrormsg, [E.Message]), mtError, [mbOK], 0);
        Exit;
      end;
    end;

    // Resolve the language pair from the file headers
    FileTgt := Trim(TempPoFile.HeaderValue['Language']);
    FileSrc := Trim(TempPoFile.HeaderValue['X-Source-Language']);
    if FileSrc = '' then
      FileSrc := 'en';

    if FileTgt = '' then
    begin
      MessageDlg(rerrortitle, Format(rrememberfilelangnotset, [ExtractFileName(AFileName)]),
        mtWarning, [mbOK], 0);
      Exit;
    end;

    // Switch the memory to this file's language pair and import its entries
    ConfigureTM(FileSrc, FileTgt);
    FTM.ImportFromPoObject(TempPoFile, ImportResult);

    // Flush new entries to disk so they survive the next Load
    if FTM.Dirty then
      FTM.Save;

    if ShowSuccess then
      MessageDlg(rrememberfiletitle,
        Format(rrememberfiledone, [ImportResult.Imported, ImportResult.Skipped]),
        mtInformation, [mbOK], 0);
  finally
    TempPoFile.Free;
  end;
end;

procedure TformPoBatch.ARememberPathExecute(Sender: TObject);
var
  DefaultDir: string = string.Empty;
  FileList: TStringList;
begin
  if not Assigned(FTM) then
    Exit;

  // Do not bother the user with a folder dialog when the memory is off
  if not FTM.Enabled then
  begin
    MessageDlg(rerrortitle, rmemorydisabled, mtWarning, [mbOK], 0);
    Exit;
  end;

  // Start the folder dialog at the folder of the currently opened file,
  // falling back to the last opened path when there is no file
  if FFileName <> string.Empty then
    DefaultDir := ExtractFilePath(FFileName)
  else
    DefaultDir := FPath;

  DefaultDir := ExcludeTrailingPathDelimiter(DefaultDir);
  if (DefaultDir <> string.Empty) and DirectoryExists(DefaultDir) then
    dialogPath.InitialDir := DefaultDir;

  if not dialogPath.Execute then
    Exit;

  // Scan the chosen folder without touching the current path or file list
  FileList := TStringList.Create;
  try
    // Only .po files can contribute translations
    TOS.FindFilesByMasks(dialogPath.FileName, ['*.po'], FileList);
    if FileList.Count = 0 then
    begin
      ShowMessage(rnopofilesfound);
      Exit;
    end;

    // Reuse the existing batch routine, passing the explicit file list
    TBatchOp.RememberFiles(Self, True, FileList);
  finally
    FileList.Free;
  end;
end;

{%EndRegion}

{%Region -fold Action Languages}

procedure TformPoBatch.SetInterfaceLanguage(ALangCode: string = string.Empty);
var
  LangCode: string;
  PoText: string;
begin
  LangCode := ALangCode;
  PoText := string.Empty;

  ALangArabic.Checked := False;
  ALangBelarusian.Checked := False;
  ALangBulgarian.Checked := False;
  ALangChinese.Checked := False;
  ALangCzech.Checked := False;
  ALangDanish.Checked := False;
  ALangDutch.Checked := False;
  ALangEnglish.Checked := False;
  ALangFinnish.Checked := False;
  ALangFrench.Checked := False;
  ALangGerman.Checked := False;
  ALangGreek.Checked := False;
  ALangHebrew.Checked := False;
  ALangHindi.Checked := False;
  ALangIndonesian.Checked := False;
  ALangItalian.Checked := False;
  ALangJapanese.Checked := False;
  ALangKorean.Checked := False;
  ALangPolish.Checked := False;
  ALangPortuguese.Checked := False;
  ALangPortugueseBrazil.Checked := False;
  ALangRomanian.Checked := False;
  ALangRussian.Checked := False;
  ALangSpanish.Checked := False;
  ALangSwedish.Checked := False;
  ALangTurkish.Checked := False;
  ALangUkrainian.Checked := False;
  ALangVietnamese.Checked := False;
  ALangCustom.Checked := False;

  if Localize.CustomPoFile <> string.Empty then
  begin
    PoText := TLocalize.LoadCustomPoFile(Localize.CustomPoFile);
    if PoText = string.Empty then
    begin
      Localize.CustomPoFile := string.Empty;
      LangCode := TLocalize.GetOSLanguage;
    end
    else
      LangCode := TLocalize.GetLangCodeFromPoFile(Localize.CustomPoFile);
  end;

  if (LangCode <> string.Empty) then
  begin
    Localize.Language := LangCode;
    TLocalize.ApplicationTranslate(APP_NAME, TLocalize.DEFAULT_LANG);
    if not TLocalize.ApplicationTranslate(APP_NAME, Localize.Language, nil, PoText) then
      Localize.Language := TLocalize.DEFAULT_LANG;

    TLocalize.UpdatePackageTranslations(APP_NAME, 'checkupdates', Localize.Language, ['CheckUpdates']);

    ConfigManager.RelocalizeConfigEditor;
    Translate.RelocalizeSearchForm;

    // Update form text
    UpdateInterface;
  end;

  if Localize.CustomPoFile = string.Empty then
  begin
    case Localize.Language of
      'ar': ALangArabic.Checked := True;
      'be': ALangBelarusian.Checked := True;
      'bg': ALangBulgarian.Checked := True;
      'zh': ALangChinese.Checked := True;
      'cs': ALangCzech.Checked := True;
      'da': ALangDanish.Checked := True;
      'nl': ALangDutch.Checked := True;
      'en': ALangEnglish.Checked := True;
      'fi': ALangFinnish.Checked := True;
      'fr': ALangFrench.Checked := True;
      'de': ALangGerman.Checked := True;
      'el': ALangGreek.Checked := True;
      'he': ALangHebrew.Checked := True;
      'hi': ALangHindi.Checked := True;
      'id': ALangIndonesian.Checked := True;
      'it': ALangItalian.Checked := True;
      'ja': ALangJapanese.Checked := True;
      'ko': ALangKorean.Checked := True;
      'pl': ALangPolish.Checked := True;
      'pt': ALangPortuguese.Checked := True;
      'pt-BR': ALangPortugueseBrazil.Checked := True;
      'ro': ALangRomanian.Checked := True;
      'ru': ALangRussian.Checked := True;
      'es': ALangSpanish.Checked := True;
      'sv': ALangSwedish.Checked := True;
      'tr': ALangTurkish.Checked := True;
      'uk': ALangUkrainian.Checked := True;
      'vi': ALangVietnamese.Checked := True;
      else
      // nolang
    end;
  end
  else
    ALangCustom.Checked := True;
end;

procedure TformPoBatch.ALangCustomExecute(Sender: TObject);
begin
  if not dialogOpen.Execute then
    Exit;

  Localize.CustomPoFile := dialogOpen.FileName;
  SetInterfaceLanguage;
end;

procedure TformPoBatch.ALangArabicExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('ar');
end;

procedure TformPoBatch.ALangBelarusianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('be');
end;

procedure TformPoBatch.ALangBulgarianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('bg');
end;

procedure TformPoBatch.ALangChineseExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('zh');
end;

procedure TformPoBatch.ALangCzechExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('cs');
end;

procedure TformPoBatch.ALangDanishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('da');
end;

procedure TformPoBatch.ALangDutchExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('nl');
end;

procedure TformPoBatch.ALangEnglishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('en');
end;

procedure TformPoBatch.ALangFinnishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('fi');
end;

procedure TformPoBatch.ALangFrenchExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('fr');
end;

procedure TformPoBatch.ALangGermanExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('de');
end;

procedure TformPoBatch.ALangGreekExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('el');
end;

procedure TformPoBatch.ALangHebrewExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('he');
end;

procedure TformPoBatch.ALangHindiExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('hi');
end;

procedure TformPoBatch.ALangIndonesianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('id');
end;

procedure TformPoBatch.ALangItalianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('it');
end;

procedure TformPoBatch.ALangJapaneseExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('ja');
end;

procedure TformPoBatch.ALangKoreanExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('ko');
end;

procedure TformPoBatch.ALangPolishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('pl');
end;

procedure TformPoBatch.ALangPortugueseExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('pt');
end;

procedure TformPoBatch.ALangPortugueseBrazilExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('pt-BR');
end;

procedure TformPoBatch.ALangRomanianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('ro');
end;

procedure TformPoBatch.ALangRussianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('ru');
end;

procedure TformPoBatch.ALangSpanishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('es');
end;

procedure TformPoBatch.ALangSwedishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('sv');
end;

procedure TformPoBatch.ALangTurkishExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('tr');
end;

procedure TformPoBatch.ALangUkrainianExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('uk');
end;

procedure TformPoBatch.ALangVietnameseExecute(Sender: TObject);
begin
  Localize.CustomPoFile := string.Empty;
  SetInterfaceLanguage('vi');
end;

{%EndRegion}

{%Region -fold Action Batch Operations}

procedure TformPoBatch.ACopySourceTextExecute(Sender: TObject);
begin
  TBatchOp.CopySourceToTranslation(Self);
end;

procedure TformPoBatch.AClearIdenticalExecute(Sender: TObject);
begin
  TBatchOp.ClearIdenticalTranslations(Self);
end;

procedure TformPoBatch.AMarkAsValidExecute(Sender: TObject);
begin
  TBatchOp.MarkSelectedValid(Self);
end;

procedure TformPoBatch.ASyncWithPotExecute(Sender: TObject);
begin
  TBatchOp.SyncCurrentWithPot(Self);
end;

procedure TformPoBatch.APathNewFilesFromPotExecute(Sender: TObject);
begin
  TBatchOp.NewFilesFromPot(Self);
end;

procedure TformPoBatch.APathSyncFilesWithPotExecute(Sender: TObject);
begin
  TBatchOp.SyncFilesWithPot(Self);
end;

procedure TformPoBatch.APathCopySourceExecute(Sender: TObject);
begin
  TBatchOp.CopySourceInFiles(Self);
end;

procedure TformPoBatch.APathClearFuzzyExecute(Sender: TObject);
begin
  TBatchOp.ClearInFiles(Self, True);
end;

procedure TformPoBatch.APathClearAllExecute(Sender: TObject);
begin
  TBatchOp.ClearInFiles(Self, False);
end;

procedure TformPoBatch.APathValidFilesExecute(Sender: TObject);
begin
  TBatchOp.MarkFilesValid(Self);
end;

procedure TformPoBatch.APathRenameFilesExecute(Sender: TObject);
begin
  TBatchOp.RenameFiles(Self);
end;

procedure TformPoBatch.APathDeleteFilesExecute(Sender: TObject);
begin
  TBatchOp.DeleteFiles(Self);
end;

procedure TformPoBatch.APathTranslateMissingExecute(Sender: TObject);
begin
  TBatchOp.PathTranslateEmpty(Self);
end;

procedure TformPoBatch.APathShowFileInExplorerExecute(Sender: TObject);
begin
  TOS.ShowFileInExplorer(FFileName);
end;

procedure TformPoBatch.APathRescanExecute(Sender: TObject);
begin
  if FPath = string.Empty then
    Exit;

  // Discard the cached file list so OpenPath performs a full rescan from disk
  FPoFiles.Clear;
  SetLength(FFileStatuses, 0);

  if OpenPath(FPath, True) then
  begin
    UpdatePath;
    AnalizePath(-1, True);
  end
  else
  begin
    // The folder no longer contains any PO or POT files - close the path
    FPath := string.Empty;
    UpdatePath;
    UpdateInterface;
  end;
end;

procedure TformPoBatch.APathSelectAllExecute(Sender: TObject);
begin
  ListPath.SelectAll;
end;

procedure TformPoBatch.ATranslateSelectedExecute(Sender: TObject);
begin
  TBatchOp.Translate(Self);
end;

procedure TformPoBatch.ATranslateMissingExecute(Sender: TObject);
begin
  // Missing translations are looked up across the whole file, not just selection
  TBatchOp.Translate(Self, True, False);
end;

procedure TformPoBatch.APathRememberExecute(Sender: TObject);
begin
  TBatchOp.RememberFiles(Self);
end;

procedure TformPoBatch.ATranslateFromMemoryExecute(Sender: TObject);
begin
  TBatchOp.TranslateFromMemory(Self, False, True);
end;

procedure TformPoBatch.ATranslateMissingFromMemoryExecute(Sender: TObject);
begin
  // Missing translations are processed in the whole file, not just selection
  TBatchOp.TranslateFromMemory(Self, True, False);
end;

procedure TformPoBatch.APathTranslateMissingFromMemoryExecute(Sender: TObject);
begin
  TBatchOp.PathTranslateEmptyFromMemory(Self);
end;

{%EndRegion}

{%Region -fold Grids Universal Events}

procedure TformPoBatch.GridsUniversalKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
var
  SelRow: integer;
  GridAny: TStringGrid;
begin
  // Never treat AltGr-like input as a shortcut
  if TLocalize.IsCharInputModifier(Shift) then Exit;

  GridAny := (Sender as TStringGrid);
  if not Assigned(GridAny) then exit;

  if not AEditTranslationOnly.Checked and (ssCtrl in Shift) and (Key = VK_DELETE) then
  begin
    Key := 0; // swallow the key to prevent default handling

    SelRow := GridAny.Row;
    // Do not delete fixed rows
    if SelRow < GridAny.FixedRows then Exit;

    // Ask for confirmation before deleting
    if MessageDlg(rdeleterowtitle, rdeleterowconfirm, mtConfirmation, mbYesNo, 0) <> mrYes then
      Exit;

    // Remove the selected row from the GridAny
    GridAny.DeleteRow(SelRow);

    Changed := True;
  end
  else
  // Plain Delete clears cell contents
  if Key = VK_DELETE then
  begin
    if DeleteGridsSelection then
      Key := 0;
  end
  else
  if not AEditTranslationOnly.Checked and (Key = VK_INSERT) and not (ssShift in Shift) and not (ssCtrl in Shift) then
  begin
    GridAny.InsertColRow(False, GridAny.Row + 1);
    GridAny.Row := GridAny.ROw + 1;
    Changed := True;
  end
  else
  if (Assigned(GridAny.InplaceEditor)) and not GridAny.InplaceEditor.Focused then
  begin
    if (ssCtrl in Shift) and (Key = VK_X) then
    begin
      CutGridsSelection;
      Key := 0;
    end
    else
    if ((ssCtrl in Shift) and (Key = VK_C)) or ((ssCtrl in Shift) and (Key = VK_INSERT)) then
    begin
      CopyGridsSelection;
      Key := 0;
    end
    else
    if ((ssCtrl in Shift) and (Key = VK_V)) or ((ssShift in Shift) and (Key = VK_INSERT)) then
    begin
      PasteGridsSelection;
      Key := 0;
    end;
  end;
end;

procedure TformPoBatch.GridUniversalColRowInserted(Sender: TObject; IsColumn: boolean; sIndex, tIndex: integer);
begin
  if not IsColumn then
    Changed := True;
end;

procedure TformPoBatch.GridUniversalExit(Sender: TObject);
begin
  (Sender as TStringGrid).Invalidate;
end;

procedure TformPoBatch.GridUniversalPrepareCanvas(Sender: TObject; aCol, aRow: integer; aState: TGridDrawState);
var
  GridAny: TStringGrid;
begin
  GridAny := (Sender as TStringGrid);
  if not Assigned(GridAny) then exit;

  // Do not paint the blue selection background under an active cell editor
  if GridAny.EditorMode and (aCol = GridAny.Col) and (aRow = GridAny.Row) then
  begin
    GridAny.Canvas.Brush.Color := clWindow;
    GridAny.Canvas.Font.Color := clWindowText;
    Exit;
  end;

  // Paint row highlight and unfocused selection with the dim color;
  // focused selection keeps the default clHighlight from TStringGrid.
  // While a modal dialog is shown the grid loses focus, so paint the
  // selection explicitly to avoid the default gray "inactive" look
  if (not (gdSelected in aState) and (gdRowHighlight in aState)) or ((gdSelected in aState) and
    (not GridAny.Focused) and (Application.ModalLevel = 0)) then
  begin
    GridAny.Canvas.Brush.Color := TDarkUtils.ThemeColor(clRowHighlight, clRowHighlightDark);
    GridAny.Canvas.Font.Color := clWindowText;
  end
  else if (gdSelected in aState) and (not GridAny.Focused) and (Application.ModalLevel > 0) then
  begin
    GridAny.Canvas.Brush.Color := clHighlight;
    GridAny.Canvas.Font.Color := clHighlightText;
  end;
end;

{%EndRegion}

{%Region -fold Grid Headers Events}

procedure TformPoBatch.GridHeadersValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
var
  NewLang: string;
begin
  if OldValue = NewValue then
    Exit;

  Changed := True;

  // Push the edited Language header into the model right away so the
  // translator and QA checks see it without reopening the file
  if (aCol = CELL_HEADERS_VALUE) and SameText(GridHeaders.Cells[CELL_HEADERS_NAME, aRow], 'Language') then
  begin
    NewLang := Trim(NewValue);
    FPoFile.HeaderValue['Language'] := NewLang;
    Language := NewLang;
    LoadQACheckOptionsForLanguage(FLanguage);
    ApplyQACheckOptionsToMenu;
    RecheckAllQA;
  end;
end;

procedure TformPoBatch.GridHeadersGetCellHint(Sender: TObject; ACol, ARow: integer; var HintText: string);
begin
  HintText := GridHeaders.Cells[ACol, ARow];
end;

procedure TformPoBatch.GridHeadersSelectCell(Sender: TObject; aCol, aRow: integer; var CanSelect: boolean);
var
  HeaderName: string;
begin
  // Pick lists are switched per row: Language and Plural-Forms use the
  // language table, the remaining known headers use the predefined values
  // from PoWrap; everything else stays a plain editor
  if (aCol = CELL_HEADERS_VALUE) and (aRow >= GridHeaders.FixedRows) then
  begin
    HeaderName := GridHeaders.Cells[CELL_HEADERS_NAME, aRow];
    if SameText(HeaderName, 'Language') then
      GridHeaders.Columns[COLUMN_HEADERS_VALUE].PickList.Assign(FLanguageCodes)
    else if SameText(HeaderName, 'Plural-Forms') then
      GridHeaders.Columns[COLUMN_HEADERS_VALUE].PickList.Assign(FPluralForms)
    else if not GetHeaderPickList(HeaderName, GridHeaders.Columns[COLUMN_HEADERS_VALUE].PickList) then
      GridHeaders.Columns[COLUMN_HEADERS_VALUE].PickList.Clear;
  end
  else
    GridHeaders.Columns[COLUMN_HEADERS_VALUE].PickList.Clear;
end;

{%EndRegion}

{%Region -fold Grid Plural Events}

procedure TformPoBatch.GridPluralValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
begin
  if OldValue <> NewValue then
  begin
    Changed := True;
    GridPlural.Cells[aCol, aRow] := NewValue;
    SaveGridPlural;
    UpdateValid;

    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);
  end;
end;

{%EndRegion}

{%Region -fold Grid Comments Events}

procedure TformPoBatch.GridCommentsValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
begin
  if OldValue <> NewValue then
  begin
    Changed := True;
    GridComments.Cells[aCol, aRow] := NewValue;
    SaveGridComments;
    UpdateValid;
    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);
  end;
end;

procedure TformPoBatch.GridCommentsGetCellHint(Sender: TObject; ACol, ARow: integer; var HintText: string);
begin
  if ACol = 1 then
    HintText := TPoFile.GetCommentTypeName(GridComments.Cells[ACol, ARow])
  else
    HintText := GridComments.Cells[ACol, ARow];
end;

{%EndRegion}

{%Region -fold Grid Events}

procedure TformPoBatch.GridKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
var
  SelIndexes: array of integer = ();
  i, Count: integer;
begin
  // Never treat AltGr-like input as a shortcut
  if TLocalize.IsCharInputModifier(Shift) then Exit;

  // Delete rows via Ctrl+Del (only when not in translation-only mode)
  if not AEditTranslationOnly.Checked and (ssCtrl in Shift) and (Key = VK_DELETE) then
  begin
    if MessageDlg(rdeleterowsconfirm, mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;

    // Collect persistent entry indexes from column 0 of the selected rows
    Count := Grid.Selection.Bottom - Grid.Selection.Top + 1;
    SetLength(SelIndexes, Count);
    for i := Grid.Selection.Top to Grid.Selection.Bottom do
      SelIndexes[i - Grid.Selection.Top] := StrToIntDef(Grid.Cells[0, i], -1);

    // Save any unsaved changes from the grid back to FPoFile
    SaveGrid;

    // Delete the entries from FPoFile (handles index ordering internally)
    FPoFile.DeleteEntriesByIndexes(SelIndexes);

    Changed := True;
    FillGrid;   // rebuild the grid from updated FPoFile (preserves filter & sort)
    Key := 0;
  end
  else
  // Plain Delete clears cell contents
  if Key = VK_DELETE then
  begin
    if DeleteGridsSelection then
      Key := 0;
  end
  else
  if not AEditTranslationOnly.Checked and (Key = VK_INSERT) and not (ssShift in Shift) and not (ssCtrl in Shift) then
  begin
    Grid.InsertColRow(False, Grid.Row + 1);
    Grid.Row := Grid.Row + 1;
    Changed := True;
  end
  else
  if (ssCtrl in Shift) and (Key = VK_X) then
  begin
    CutGridsSelection;
    Key := 0;
  end
  else
  if ((ssCtrl in Shift) and (Key = VK_C)) or ((ssCtrl in Shift) and (Key = VK_INSERT)) then
  begin
    CopyGridsSelection;
    Key := 0;
  end
  else
  if ((ssCtrl in Shift) and (Key = VK_V)) or ((ssShift in Shift) and (Key = VK_INSERT)) then
  begin
    PasteGridsSelection;
    Key := 0;
  end;
end;

procedure TformPoBatch.GridHeaderClick(Sender: TObject; IsColumn: boolean; Index: integer);
begin
  if not IsColumn then Exit;

  // Click on the fixed row-number column (Index=0) resets sorting
  if Index = 0 then
  begin
    FSortColumn := -1;
    FSortOrder := soAscending;
    // Pass 0 instead of -1 to force the helper to sort by column 0
    Grid.ApplySort(0, FSortOrder);
    Exit;
  end;

  // Ctrl + Click on any column resets sorting to original order
  if GetKeyState(VK_CONTROL) and $8000 <> 0 then
  begin
    FSortColumn := -1;
    FSortOrder := soAscending;
    // Pass 0 instead of -1 to force the helper to sort by column 0
    Grid.ApplySort(0, FSortOrder);
    Exit;
  end;

  // Toggle direction if same column, otherwise start ascending
  if Index = FSortColumn then
  begin
    if FSortOrder = soAscending then
      FSortOrder := soDescending
    else
      FSortOrder := soAscending;
  end
  else
  begin
    FSortColumn := Index;
    FSortOrder := soAscending;
  end;

  FLastRow := -1;
  Grid.ApplySort(FSortColumn, FSortOrder);
end;

procedure TformPoBatch.GridHeaderSized(Sender: TObject; IsColumn: boolean; Index: integer);
begin
  Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor);
end;

procedure TformPoBatch.GridCompareCells(Sender: TObject; ACol, ARow, BCol, BRow: integer; var Result: integer);
var
  ValA, ValB: string;
  NumA, NumB: integer;
begin
  // Column 0 holds the permanent entry index; compare it numerically so the
  // order is 1, 2, 3... instead of 1, 10, 100, 101, 11...
  if ACol = 0 then
  begin
    NumA := StrToIntDef(Grid.Cells[0, ARow], 0);
    NumB := StrToIntDef(Grid.Cells[0, BRow], 0);
    Result := NumA - NumB;
    if FSortOrder = soDescending then
      Result := -Result;
    Exit;
  end;

  // 1. Primary key: the column the user clicked
  ValA := Grid.Cells[ACol, ARow];
  ValB := Grid.Cells[ACol, BRow];
  Result := CompareStr(ValA, ValB);

  if (FSortOrder = soDescending) and (Result <> 0) then
    Result := -Result;

  // 2. Secondary key: when sorting by the valid column, use fuzzy as a
  // tie-breaker so that fuzzy entries bubble to the top of the invalid
  // group. Only applied when the primary keys are equal.
  if (Result = 0) and (FSortColumn = CELL_VALID) then
  begin
    ValA := Grid.Cells[CELL_FUZZY, ARow];
    ValB := Grid.Cells[CELL_FUZZY, BRow];
    Result := CompareStr(ValA, ValB);
    if (FSortOrder = soDescending) and (Result <> 0) then
      Result := -Result;
  end;

  // 3. Final tie-breaker: row number stored in Cells[0, row]
  if Result = 0 then
  begin
    ValA := Grid.Cells[0, ARow];
    ValB := Grid.Cells[0, BRow];
    NumA := StrToIntDef(ValA, 0);
    NumB := StrToIntDef(ValB, 0);
    Result := NumA - NumB;
  end;
end;

procedure TformPoBatch.GridColRowInserted(Sender: TObject; IsColumn: boolean; sIndex, tIndex: integer);
var
  NewEntry: TPOEntry;
  NewIndex: integer;
begin
  if IsColumn or FUpdatingGrid then Exit;   // ignore column inserts and programmatic updates

  // Create a new translatable entry and add it to the end of the model
  NewEntry := TPOEntry.Create;
  NewEntry.MsgId := string.Empty;
  NewEntry.MsgStrSimple := string.Empty;
  NewEntry.IsFuzzy := False;
  NewIndex := FPoFile.Entries.Add(NewEntry);   // returns the new index

  // Put the permanent index into column 0 of the newly inserted row
  Grid.Cells[0, tIndex] := IntToStr(NewIndex);

  Changed := True;
end;

procedure TformPoBatch.GridMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: integer; MousePos: TPoint; var Handled: boolean);
var
  ScrollBar: TControlScrollBar = nil;
  LinesToScroll: integer = 0;
  NewPos: integer = 0;
  MaxPos: integer = 0;
begin
  // Ctrl is reserved for zoom, so let the event go further up
  if ssCtrl in Shift then
  begin
    Handled := False;
    Exit;
  end;

  // Scroll the editor only if it is visible, active, and the cursor is above it.
  if (Assigned(FRichEditor)) and FRichEditor.Visible and FRichEditor.Focused and
    FRichEditor.ClientRect.Contains(FRichEditor.ScreenToClient(Mouse.CursorPos)) then
  begin
    ScrollBar := FRichEditor.VertScrollBar;

    // And only if the scrollbar is really shown on screen
    if ScrollBar.IsScrollBarVisible then
    begin
      // One notch scrolls several lines; tune the multiplier for comfortable speed
      LinesToScroll := (WheelDelta div 120) * ScrollBar.Increment * 3;

      MaxPos := ScrollBar.Range - ScrollBar.Page;
      if MaxPos < 0 then
        MaxPos := 0;

      NewPos := ScrollBar.Position - LinesToScroll;
      if NewPos < 0 then
        NewPos := 0;
      if NewPos > MaxPos then
        NewPos := MaxPos;

      ScrollBar.Position := NewPos;
      Handled := True;
      Exit;
    end;
  end;

  Handled := False;
end;

procedure TformPoBatch.GridTopLeftChanged(Sender: TObject);
begin
  Grid.EditorMode := False;
end;

procedure TformPoBatch.GridExit(Sender: TObject);
begin
  (Sender as TStringGrid).Invalidate;
end;

procedure TformPoBatch.GridGetCellHint(Sender: TObject; ACol, ARow: integer; var HintText: string);
begin
  if ACol = CELL_TEXT then
    HintText := Grid.Cells[ACol, ARow] + ifthen(Grid.Cells[CELL_CONTEXT, ARow].IsEmpty, string.Empty, sLineBreak) +
      Grid.Cells[CELL_CONTEXT, ARow]
  else
    HintText := Grid.Cells[ACol, ARow];
end;

procedure TformPoBatch.GridSelectCell(Sender: TObject; aCol, aRow: integer; var CanSelect: boolean);
begin
  if aRow <> FLastRow then
    FLastRow := aRow;
end;

procedure TformPoBatch.GridSelection(Sender: TObject; aCol, aRow: integer);
begin
  UpdateTranslatePanel(aRow);
end;

procedure TformPoBatch.GridPrepareCanvas(Sender: TObject; aCol, aRow: integer; aState: TGridDrawState);
var
  TS: TTextStyle;
  CustomColor: TColor = clWindow;
begin
  TS := Grid.Canvas.TextStyle;
  TS.Wordbreak := FWordWrap;
  TS.SingleLine := False;

  // Align text to the right and set RTL base direction for the translation column
  if (aCol = CELL_TRANSLATION) and (GetLanguageDirection(FLanguage) = ldRTL) then
  begin
    TS.Alignment := taRightJustify;
    TS.RightToLeft := True;
  end
  else
  begin
    TS.Alignment := taLeftJustify;
    TS.RightToLeft := False;
  end;

  Grid.Canvas.TextStyle := TS;

  // Color Cells
  if Grid.EditorMode and (aCol = Grid.Col) and (aRow = Grid.Row) then
  begin
    Grid.Canvas.Brush.Color := clWindow;
    Grid.Canvas.Font.Color := clWindowText;
    Exit;
  end;

  // Paint row highlight and unfocused selection with the dim color;
  // focused selection keeps the default clHighlight from TStringGrid.
  // While a modal dialog is shown the grid loses focus, so paint the
  // selection explicitly to avoid the default gray "inactive" look
  if (not (gdSelected in aState) and (gdRowHighlight in aState)) or ((gdSelected in aState) and (not Grid.Focused) and
    (Application.ModalLevel = 0)) then
  begin
    Grid.Canvas.Brush.Color := TDarkUtils.ThemeColor(clRowHighlight, clRowHighlightDark);
    Grid.Canvas.Font.Color := clWindowText;
  end
  else if (gdSelected in aState) and (not Grid.Focused) and (Application.ModalLevel > 0) then
  begin
    Grid.Canvas.Brush.Color := clHighlight;
    Grid.Canvas.Font.Color := clHighlightText;
  end;

  if Grid.Cells[CELL_FUZZY, aRow] = '1' then
    CustomColor := TDarkUtils.ThemeColor(clInfo, clInfoDark);

  if (CustomColor <> clWindow) and (Grid.Canvas.Brush.Color <> clNone) then
  begin
    if (gdSelected in aState) then
      Grid.Canvas.Brush.Color := Grid.Canvas.Brush.Color.BlendColor(CustomColor, 40)
    else
      Grid.Canvas.Brush.Color := CustomColor;
  end;
end;

procedure TformPoBatch.GridDrawCell(Sender: TObject; aCol, aRow: integer; aRect: TRect; aState: TGridDrawState);
var
  CellText: string;
  MsgCtxt: string;
begin
  CellText := Grid.Cells[aCol, aRow];

  // Draw the sort indicator on top of the header cell
  if (aRow = 0) and (aCol = FSortColumn) then
    Grid.DrawSortIndicator(Grid.Canvas, aRect, aCol, FSortColumn, FSortOrder);

  // Skip fixed cells
  if (aCol < Grid.FixedCols) or (aRow < Grid.FixedRows) then
    Exit;

  // Only these columns use custom drawing
  if not (aCol in [CELL_TEXT, CELL_TRANSLATION, CELL_CONTEXT, CELL_PLURAL, CELL_REFERENCE]) then
    Exit;

  MsgCtxt := ifthen(aCol = CELL_TEXT, Grid.Cells[CELL_CONTEXT, aRow], string.Empty);

  // Need custom drawing if:
  // - filter is active
  // - or text contains line breaks
  if (Filter.Text = string.Empty) and (MsgCtxt = string.empty) and (Pos(#10, CellText) = 0) and (Pos(#13, CellText) = 0) then
    Exit;

  Grid.Canvas.FillRect(aRect);

  // Insets are scaled so the drawn text stays aligned with the cell editor
  // which uses the same 3px left/top and 2px right/bottom offsets
  Grid.DrawHighlightedText(
    Grid.Canvas,
    Rect(aRect.Left + Scale96ToForm(3), aRect.Top + Scale96ToForm(3), aRect.Right - Scale96ToForm(2), aRect.Bottom - Scale96ToForm(2)),
    GridDrawColors(TDarkUtils.ThemeColor(clInfo, clInfoDark), clMaroon, ifthen(gdSelected in AState,
    clWindowText, TDarkUtils.ThemeColor(clFontBlue, clFontBlueDark)), TDarkUtils.ThemeColor(clSoftBlue, clSoftBlueDark)),
    CellText,
    Filter.Text,
    MsgCtxt,
    FWordWrap,
    True,
    (aCol = CELL_TRANSLATION) and (GetLanguageDirection(FLanguage) = ldRTL)
    );
end;

procedure TformPoBatch.GridSelectEditor(Sender: TObject; aCol, aRow: integer; var Editor: TWinControl);
begin
  if (aCol in [CELL_TEXT, CELL_TRANSLATION, CELL_CONTEXT, CELL_PLURAL, CELL_REFERENCE]) then
  begin
    Editor := FRichEditor;

    // The translation column inherits the language direction, others stay LTR
    if (aCol = CELL_TRANSLATION) and (GetLanguageDirection(FLanguage) = ldRTL) then
      FRichEditor.BiDiMode := bdRightToLeft
    else
      FRichEditor.BiDiMode := bdLeftToRight;

    FRichEditor.OnEnter := @MemoEnter;
    FRichEditor.OnExit := @MemoExit;
    FRichEditor.OnChange := @MemoChange;
    FRichEditor.OnKeyDown := @MemoKeyDown;
  end;
end;

procedure TformPoBatch.GridValidateEntry(Sender: TObject; aCol, aRow: integer; const OldValue: string; var NewValue: string);
begin
  // Read the actual editor content directly
  if Assigned(FRichEditor) and FRichEditor.Visible then
    NewValue := FRichEditor.Lines.Text;

  if not OldValue.EqualNormalized(NewValue) then
    Changed := True;
end;

{%EndRegion}

{%Region -fold Inline Editor Events}

procedure TformPoBatch.MemoEnter(Sender: TObject);
begin
  FRichEditor.ApplyBidiMode;
  FRichEditor.ClearUndoHistory;

  FRichEditor.Color := clWindow;
  FRichEditor.Font.Color := clWindowText;

  Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);

  Application.QueueAsyncCall(@UpdateSpellCheckMemo, 1);

  FRichEditor.UpdateState(1, True);
  Grid.Invalidate;
end;

procedure TformPoBatch.MemoExit(Sender: TObject);
begin
  Application.QueueAsyncCall(@UpdateSpellCheckMemo, 0);

  Grid.EditorMode := False;

  if (Grid.Col = CELL_TRANSLATION) or ((not MenuEditTranslationOnly.Checked) and
    (Grid.Col in [CELL_TEXT, CELL_CONTEXT, CELL_PLURAL, CELL_REFERENCE])) then
  begin
    UpdateTranslatePanel;
    UpdateValid;
  end;

  Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);

  Grid.Invalidate;
end;

procedure TformPoBatch.MemoChange(Sender: TObject);
begin
  Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);
end;

procedure TformPoBatch.MemoKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  // Never treat AltGr-like input as a shortcut
  if TLocalize.IsCharInputModifier(Shift) then Exit;

  if Key = VK_ESCAPE then
  begin
    Grid.EditorMode := False;
    Key := 0;
  end
  else
  if Key = VK_RETURN then
  begin
    if (ssCtrl in Shift) or (ssShift in Shift) then
    begin
      FRichEditor.SelText := sLineBreak;
      FRichEditor.SelStart := FRichEditor.SelStart + 1;
      FRichEditor.SelLength := 0;
      Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor,
        Grid.Row);
    end
    else
    begin
      Grid.Cells[Grid.Col, Grid.Row] := FRichEditor.Lines.Text;
      UpdateValid;
      Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor,
        Grid.Row);
      Changed := True;
      Grid.EditorMode := False;
      UpdateStatusBar;
    end;
    Key := 0;
  end
  else if ((Key = Ord('V')) and (ssCtrl in Shift)) or ((Key = VK_INSERT) and (ssShift in Shift)) then
  begin
    // Standard paste for now, will be replaced later
    if Sender is TRichMemo then
    begin
      TRichMemo(Sender).PasteWithLineEnding;
      Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor,
        Grid.Row);
      Key := 0;
    end
    else
    if Sender is TMemo then
    begin
      TMemo(Sender).PasteWithLineEnding;
      Key := 0;
    end;
  end
  else if ((Key = Ord('X')) and (ssCtrl in Shift)) or ((Key = VK_DELETE) and (ssShift in Shift)) then
  begin
    // Cut selection without trailing line breaks
    if Sender is TRichMemo then
    begin
      TRichMemo(Sender).CutToClipboardNoTrailingLineBreak;
      Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor,
        Grid.Row);
      Key := 0;
    end;
  end
  else if (Key = Ord('Z')) and (ssCtrl in Shift) then
  begin
    // Undo last action in the rich memo
    if Sender is TRichMemo then
    begin
      TRichMemo(Sender).UndoEx;
      Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor,
        Grid.Row);
      Key := 0;
    end;
  end
  else if (Key = Ord('Y')) and (ssCtrl in Shift) then
  begin
    // Redo last undone action in the rich memo
    if Sender is TRichMemo then
    begin
      TRichMemo(Sender).RedoEx;
      Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor,
        Grid.Row);
      Key := 0;
    end;
  end;
end;

{%EndRegion}

{%Region -fold Control Events}

procedure TformPoBatch.EditControlSetBounds(Sender: TWinControl; aCol, aRow: integer; OffsetLeft: integer;
  OffsetTop: integer; OffsetRight: integer; OffsetBottom: integer);
var
  Rect: TRect;
begin
  if Assigned(Sender) then
  begin
    Rect := Grid.CellRect(aCol, aRow);
    Sender.SetBounds(Rect.Left + OffsetLeft, Max(Rect.Top, Grid.RowHeights[0]) + OffsetTop,
      Rect.Right - Rect.Left + OffsetRight,
      Rect.Bottom - Rect.Top + OffsetBottom);
  end;
end;

procedure TformPoBatch.ListPathClick(Sender: TObject);
begin
  if ListPath.ItemIndex = FLastPathIndex then Exit;

  ClearTimeout(FselectPathTimer);
  SetTimeout(FSelectPathTimer, 50, @SelectPath);
end;

procedure TformPoBatch.ListPathMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: integer);
var
  idx: integer;
begin
  // Get item under mouse
  idx := ListPath.ItemAtPos(Point(X, Y), True);
  if idx <> -1 then
  begin
    if Button = mbRight then
    begin
      // Do nothing if right-clicked on already selected item with multi-selection
      if ListPath.Selected[idx] and (ListPath.SelCount > 1) then
        Exit;
      // Do not reload when right-clicking the file that is already open,
      // matching the left-click behaviour
      if idx = FLastPathIndex then
        Exit;
      // ContextMemoClear and set selection to force visual update (fixes initial zero-state highlight)
      ListPath.ClearSelection;
      ListPath.Selected[idx] := True;
      ListPath.ItemIndex := idx; // also set focus rectangle
      SelectPath;
      if idx <> FLastPathIndex then
        FPathMouseSelecting := True;
    end
    else
    begin
      if idx <> FLastPathIndex then
        FPathMouseSelecting := True;
      // other mouse buttons (e.g., left) can be processed here
    end;
  end;
end;

procedure TformPoBatch.ListPathKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  // Never treat AltGr-like input as a shortcut
  if TLocalize.IsCharInputModifier(Shift) then Exit;

  if (Key = Ord('A')) and (ssCtrl in Shift) then
  begin
    ListPath.SelectAll;
    Key := 0; // suppress default handling (e.g., beep)
  end;
end;

procedure TformPoBatch.ListPathDrawItem(Control: TWinControl; Index: integer; ARect: TRect; State: TOwnerDrawState);
var
  Status: TPoFileStatus;
  BgColor: TColor;
  MarkerColor: TColor;
  BrightSelection: boolean;
  ListBox: TListBox;
  ItemText: string;
  TextLeft, TextW, MarkerLeft, MarkerSize, CY: integer;

  function IsModifiedListItem(AIndex: integer): boolean;
  begin
    // Marks the list entry that holds the currently opened document while it
    // has unsaved changes
    Result := False;
    if not Changed then Exit;
    if FFileName = string.Empty then Exit;
    if (AIndex < 0) or (AIndex >= FPoFiles.Count) then Exit;
    if FPoFiles.IndexOf(FFileName) = AIndex then
      Result := True;
  end;

  function IsCurrentListItem(AIndex: integer): boolean;
  begin
    // Marks the list entry that holds the currently opened document
    Result := False;
    if FFileName = string.Empty then Exit;
    if (AIndex < 0) or (AIndex >= FPoFiles.Count) then Exit;
    Result := FPoFiles.IndexOf(FFileName) = AIndex;
  end;

  // Draws a simple left-pointing right isosceles triangle (90 degree tip)
  // using standard GDI Polygon; the 45-degree edges get an extra silver
  // line offset by 1 px, which visually antialiases the staircase gaps
  procedure DrawTriangle(ATipX, ATipY, ASize: integer; AFill, ABorder: TColor);
  var
    Points: array[0..2] of TPoint;
    HalfSize: integer;
  begin
    HalfSize := ASize div 2;
    Points[0] := Point(ATipX, ATipY);
    Points[1] := Point(ATipX + HalfSize, ATipY - HalfSize);
    Points[2] := Point(ATipX + HalfSize, ATipY + HalfSize);

    // Fill the triangle and draw the normal 1 px border
    ListBox.Canvas.Brush.Style := bsSolid;
    ListBox.Canvas.Brush.Color := AFill;
    ListBox.Canvas.Pen.Style := psSolid;
    ListBox.Canvas.Pen.Color := ABorder;
    ListBox.Canvas.Pen.Width := 1;
    ListBox.Canvas.Polygon(Points);

    // Soften the 45-degree edges: draw a second 1 px line shifted outward
    // using a silver tone, which fills the staircase gaps left by GDI
    ListBox.Canvas.Pen.Color := clGray;

    // Upper edge: shift up by 1 px
    ListBox.Canvas.MoveTo(Points[0].X, Points[0].Y - 1);
    ListBox.Canvas.LineTo(Points[1].X, Points[1].Y - 1);

    // Lower edge: shift down by 1 px
    ListBox.Canvas.MoveTo(Points[0].X, Points[0].Y + 1);
    ListBox.Canvas.LineTo(Points[2].X, Points[2].Y + 1);
  end;

begin
  if (Index < 0) or (Index >= Length(FFileStatuses)) then Exit;

  // Guard against a race between Items and FFileStatuses: an Index that
  // is valid for the status array must still exist in the list itself
  ListBox := Control as TListBox;
  if (not Assigned(ListBox)) or (Index >= ListBox.Items.Count) then Exit;

  // Bright selection while the list has focus, a modal dialog is shown
  // or the list popup is open; a real focus loss dims the row highlight
  BrightSelection := ListBox.Focused or (Application.ModalLevel > 0) or FPathPopupActive;

  with ListBox.Canvas do
  begin
    // Determine background color based on file status
    Status := FFileStatuses[Index];
    case Status of
      psCorrect: BgColor := TDarkUtils.ThemeColor(clSoftGreen, clSoftGreenDark);   // light green
      psFuzzy: BgColor := TDarkUtils.ThemeColor(clInfo, clInfoDark);   // light yellow
      psEmptyTranslation: BgColor := clWindow;  // default (white)
      else
        BgColor := clWindow;
    end;

    // Selected items use the system highlight color when bright and the
    // dim row highlight when the list has really lost focus
    if odSelected in State then
    begin
      if BrightSelection then
        BgColor := clHighlight
      else
        BgColor := TDarkUtils.ThemeColor(clRowHighlight, clRowHighlightDark);
    end;

    // Fill background
    Brush.Style := bsSolid;
    Brush.Color := BgColor;
    FillRect(ARect);

    // Set text color: white for a bright selection, black otherwise
    if (odSelected in State) and BrightSelection then
      Font.Color := clHighlightText
    else
      Font.Color := clWindowText;

    // Draw the filename first; the modified marker is part of the text,
    // and the status triangle goes after it for the currently opened file
    ItemText := ListBox.Items[Index];
    if IsModifiedListItem(Index) then
      ItemText := ItemText + '*';
    TextLeft := ARect.Left + 4;
    TextOut(TextLeft, ARect.Top + 2, ItemText);

    // Draw a small arrowhead after the name of the currently opened file
    if IsCurrentListItem(Index) then
    begin
      TextW := TextWidth(ItemText);
      // Slightly larger size for better visibility
      MarkerSize := TextHeight('M') * 3 div 4;
      if MarkerSize < 9 then
        MarkerSize := 9;

      MarkerLeft := TextLeft + TextW + 4;
      // Vertically center the tip on the text line; the +1 nudges it
      // down to match the visual center of the capital letters
      CY := ARect.Top + 2 + TextHeight('M') div 2 + 1;

      // The triangle fill mirrors the status; the default clWindow for an
      // untranslated file is replaced with a neutral gray so it stays
      // visible on the blue selection background
      case Status of
        psCorrect: MarkerColor := TDarkUtils.ThemeColor(clSoftGreen, clSoftGreenDark);
        psFuzzy: MarkerColor := TDarkUtils.ThemeColor(clInfo, clInfoDark);
        else
          MarkerColor := ListPath.Color;
      end;
      if formPoBatch.ShowArrow then
        DrawTriangle(MarkerLeft, CY, MarkerSize, MarkerColor, clWindowText);
    end;

    // Draw focus rectangle if the control is focused and item is selected
    if odFocused in State then
      DrawFocusRect(ARect);
  end;
end;

procedure TformPoBatch.ListPathExit(Sender: TObject);
begin
  // Force a full repaint so every selected item picks up the dim color
  ListPath.Invalidate;
end;

procedure TformPoBatch.FilterChange(Sender: TObject);
begin
  // Reentrancy guard: fast typing fires OnChange while a previous pass is
  // still running because UpdateTranslatePanel calls Application.ProcessMessages.
  // The nested call only marks that another pass is required; the outer loop
  // will rerun with the already-updated Filter.Text
  if FFilterUpdating then
  begin
    FFilterPending := True;
    Exit;
  end;

  FFilterUpdating := True;
  try
    repeat
      FFilterPending := False;
      SaveGrid;
      FillGrid;
    until not FFilterPending;
    UpdateTranslatePanel;
  finally
    FFilterUpdating := False;
  end;
end;

procedure TformPoBatch.FilterKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  // Down arrow moves focus to the grid, which follows the filter in tab order
  if Key = VK_DOWN then
  begin
    if Grid.CanFocus then
    begin
      Grid.SetFocus;
      // Ensure a data row is selected when the grid receives focus
      if (Grid.Row < Grid.FixedRows) and (Grid.RowCount > Grid.FixedRows) then
        Grid.Row := Grid.FixedRows;
    end;
    Key := 0; // swallow the key so the filter edit does not scroll
  end;
end;

procedure TformPoBatch.btnFilterClearClick(Sender: TObject);
begin
  Filter.Text := string.Empty;
  filterChange(Self);
end;

procedure TformPoBatch.ImageSwitchClick(Sender: TObject);
begin
  SwitchCheck;
end;

procedure TformPoBatch.PanelPageTranslationResize(Sender: TObject);
begin
  PanelTranslation.Height := Round((PanelSource.Height + PanelTranslation.Height) * FSplitRatio);
  MemoPlural.Width := PanelSource.Width div 2;
  GridPlural.Width := PanelTranslation.Width div 2;
end;

procedure TformPoBatch.PanelSwitchEnter(Sender: TObject);
begin
  FPanelFocused := True;
  PanelSwitch.Invalidate;
end;

procedure TformPoBatch.PanelSwitchExit(Sender: TObject);
begin
  FPanelFocused := False;
  PanelSwitch.Invalidate;
end;

procedure TformPoBatch.PanelSwitchPaint(Sender: TObject);
begin
  if FPanelFocused then
    PanelSwitch.Canvas.DrawFocusRect(PanelSwitch.ClientRect);
end;

procedure TformPoBatch.PopupMemoPopup(Sender: TObject);
var
  AMemo: TRichMemo = nil;
begin
  // Determine which memo triggered the popup
  if PopupMemo.PopupComponent is TRichMemo then
    AMemo := TRichMemo(PopupMemo.PopupComponent)
  else if Self.ActiveControl is TRichMemo then
    AMemo := TRichMemo(Self.ActiveControl);

  // Sync the action checked state with the memo's current BidiMode
  if Assigned(AMemo) then
    AMemoBidiRightToLeft.Checked := AMemo.BiDiMode = bdRightToLeft
  else
    AMemoBidiRightToLeft.Checked := False;
end;

procedure TformPoBatch.PopupPathPopup(Sender: TObject);
begin
  FPathPopupActive := True;
  ListPath.Invalidate;
end;

procedure TformPoBatch.PopupPathClose(Sender: TObject);
begin
  FPathPopupActive := False;
  ListPath.Invalidate;
end;

procedure TformPoBatch.SplitterTranslateMoved(Sender: TObject);
begin
  FSplitRatio := PanelTranslation.Height / (PanelSource.Height + PanelTranslation.Height);
end;

procedure TformPoBatch.TranslateGetParameter(const AParamName: string; var AValue: string; var AHandled: boolean);
var
  Ok: boolean = False;
begin
  AValue := GetParameterValue(AParamName, Ok);
  AHandled := Ok;
end;

procedure TformPoBatch.SpellSourceSpellCheckComplete(Sender: TObject; ErrorCount: integer);
begin
  if (Grid.Col = CELL_TEXT) and (SpellSource.RichMemo = FRichEditor) then
    SpellSource.ApplyErrorsTo(MemoSource);
end;

procedure TformPoBatch.SpellTranslationSpellCheckComplete(Sender: TObject; ErrorCount: integer);
begin
  if MemoTranslation.Visible and (Grid.Col = CELL_TRANSLATION) and (SpellTranslation.RichMemo = FRichEditor) then
    SpellTranslation.ApplyErrorsTo(MemoTranslation);
end;

procedure TformPoBatch.MemoSourceEnter(Sender: TObject);
begin
  Application.QueueAsyncCall(@UpdateSpellCheckMemo, 0);
end;

procedure TformPoBatch.MemoSourceChange(Sender: TObject);
begin
  if Grid.RowCount <= Grid.FixedRows then Exit;

  if not MemoSource.Focused then Exit;

  if not MemoSource.Text.EqualNormalized(Grid.Cells[CELL_TEXT, Grid.Row]) then
  begin
    Grid.Cells[CELL_TEXT, Grid.Row] := MemoSource.Text;
    Changed := True;
    UpdateValid;
    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);
  end;
end;

procedure TformPoBatch.MemoPluralChange(Sender: TObject);
begin
  if Grid.RowCount <= Grid.FixedRows then Exit;

  if not MemoPlural.Focused then Exit;

  if not MemoPlural.Text.EqualNormalized(Grid.Cells[CELL_PLURAL, Grid.Row]) then
  begin
    Grid.Cells[CELL_PLURAL, Grid.Row] := MemoPlural.Text;
    Changed := True;
    UpdateValid;
    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);
  end;
end;

procedure TformPoBatch.MemoTranslationEnter(Sender: TObject);
begin
  if MemoTranslation.Visible then
    Application.QueueAsyncCall(@UpdateSpellCheckMemo, 0);
end;

procedure TformPoBatch.MemoTranslationChange(Sender: TObject);
begin
  if Grid.RowCount <= Grid.FixedRows then Exit;

  if not MemoTranslation.Visible and not MemoTranslation.Focused then Exit;

  if not MemoTranslation.Text.EqualNormalized(Grid.Cells[CELL_TRANSLATION, Grid.Row]) then
  begin
    Grid.Cells[CELL_TRANSLATION, Grid.Row] := MemoTranslation.Text;
    Changed := True;
    UpdateValid;
    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor, Grid.Row);
  end;
end;

procedure TformPoBatch.MemoPanelKeyDown(Sender: TObject; var Key: word; Shift: TShiftState);
begin
  // Handle ctrl and shift shortcuts for the panel memos
  if not ((ssCtrl in Shift) or (ssShift in Shift)) then
    Exit;

  // Never treat AltGr-like input as a shortcut
  if TLocalize.IsCharInputModifier(Shift) then
    Exit;

  if not (Sender is TRichMemo) then
    Exit;

  if (ssCtrl in Shift) then
  begin
    case Key of
      VK_V:
      begin
        // Ctrl+V, paste text from clipboard without trailing line breaks
        TRichMemo(Sender).PasteWithLineEnding;
        Key := 0;
      end;
      VK_Z:
      begin
        // Ctrl+Z, undo last action
        TRichMemo(Sender).UndoEx;
        Key := 0;
      end;
      VK_Y:
      begin
        // Ctrl+Y, redo last undone action
        TRichMemo(Sender).RedoEx;
        Key := 0;
      end;
      else
        ;
    end;
  end
  else if (ssShift in Shift) and (Key = VK_INSERT) then
  begin
    // Shift+Insert, paste text from clipboard without trailing line breaks
    TRichMemo(Sender).PasteWithLineEnding;
    Key := 0;
  end;
end;

procedure TformPoBatch.SettingsFormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  try
    // Save changes immediately
    SaveFormSettings(Self);

    FSettingsPage := formSettingsPoBatch.PagesSettings.ActivePageIndex;
  finally
    CloseAction := caFree;
    formSettingsPoBatch := nil;
  end;
end;

procedure TformPoBatch.StatusBarMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: integer);
var
  I, PanelLeft: integer;
begin
  if Button <> mbRight then
    Exit;
  if not Assigned(FPoFile) then
    Exit;
  if not Assigned(PopupLineEnding) then
    Exit;

  // Only the line ending panel (index 3) opens the style menu
  PanelLeft := 0;
  for I := 0 to StatusBar.Panels.Count - 1 do
  begin
    if (X >= PanelLeft) and (X < PanelLeft + StatusBar.Panels[I].Width) then
    begin
      if (I = 3) and (PopupLineEnding.Items.Count >= 3) then
      begin
        // Reflect the current style in the checkmarks
        PopupLineEnding.Items[0].Checked := FPoFile.LineEndingStyle = pleCRLF;
        PopupLineEnding.Items[1].Checked := FPoFile.LineEndingStyle = pleLF;
        PopupLineEnding.Items[2].Checked := FPoFile.LineEndingStyle = pleCR;
        with StatusBar.ClientToScreen(Point(X, Y)) do
          PopupLineEnding.PopUp(X, Y);
      end;
      Break;
    end;
    Inc(PanelLeft, StatusBar.Panels[I].Width);
  end;
end;

procedure TformPoBatch.StatusBarMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
var
  I, PanelLeft: integer;
  HintText: string;
begin
  HintText := string.Empty;
  PanelLeft := 0;
  for I := 0 to StatusBar.Panels.Count - 1 do
  begin
    if (X >= PanelLeft) and (X < PanelLeft + StatusBar.Panels[I].Width) then
    begin
      if I = 1 then
        HintText := rstatustranslatedhint
      else if I = 2 then
        HintText := rstatusinvalidhint
      else if I = 3 then
        HintText := rstatuslineendinghint;
      Break;
    end;
    Inc(PanelLeft, StatusBar.Panels[I].Width);
  end;
  StatusBar.Hint := HintText;
end;

{%EndRegion}

{%Region -fold Properties Methods}

procedure TformPoBatch.SetChanged(Value: boolean);
begin
  FChanged := Value;
  AUndoChanges.Enabled := FChanged;
  UpdateInterface;
end;

procedure TformPoBatch.SetLanguage(const Value: string);
var
  SrcLang: string = 'en';
  SavedOnChange: TNotifyEvent = nil;
begin
  if FLanguage = Value then Exit;
  FLanguage := Value;

  // Reapplying the direction can fire OnChange while the memo still holds
  // the previous document's text; suppress it so the stale text cannot
  // leak into the freshly loaded model via MemoTranslationChange
  SavedOnChange := MemoTranslation.OnChange;
  MemoTranslation.OnChange := nil;
  try
    // Update text direction for translation controls based on the new language
    if GetLanguageDirection(Value) = ldRTL then
    begin
      MemoTranslation.BiDiMode := bdRightToLeft;
      Grid.Columns[COLUMN_TRANSLATION].Alignment := taRightJustify;
    end
    else
    begin
      MemoTranslation.BiDiMode := bdLeftToRight;
      Grid.Columns[COLUMN_TRANSLATION].Alignment := taLeftJustify;
    end;
    MemoTranslation.ApplyBidiMode;
  finally
    MemoTranslation.OnChange := SavedOnChange;
  end;

  // Update the translation of AppDiaolog dialog forms
  AppDialogs.UpdateCaptions;

  // Keep spell checker dictionary in sync with the document language
  if Assigned(SpellTranslation) then
    SpellTranslation.Language := Value;

  // Configure the translate service; source language comes from the PO
  // header when present, otherwise English is assumed
  if Assigned(Translate) then
  begin
    if Assigned(FPoFile) then
    begin
      SrcLang := Trim(FPoFile.HeaderValue['X-Source-Language']);
      if SrcLang = string.Empty then
        SrcLang := 'en';
    end;
    Translate.SourceLanguage := SrcLang;
    Translate.TargetLanguage := Value;
  end;
end;

procedure TformPoBatch.SetSplitRatio(Value: double);
begin
  FSplitRatio := Value;
end;

procedure TformPoBatch.SetWordWrap(Value: boolean);
begin
  FWordWrap := Value;

  FRichEditor.WordWrap := FWordWrap;
  if FWordWrap then
    FRichEditor.ScrollBars := ssAutoVertical
  else
    FRichEditor.ScrollBars := ssAutoBoth;

  Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor);
end;

function TformPoBatch.GetGridEditorZoom: double;
begin
  if Assigned(FRichEditor) then
    Result := FRichEditor.ZoomFactor
  else
    Result := 1;
end;

procedure TformPoBatch.SetGridEditorZoom(Value: double);
begin
  if Assigned(FRichEditor) then
    FRichEditor.ZoomFactor := Value;
end;

{%EndRegion}

{%Region -fold Methods File Operations}

function TformPoBatch.IsCanClose(Fast: boolean = False): boolean;
var
  mr: TModalResult;
begin
  Result := True;
  if FSaving then
  begin
    Result := False;
    Exit;
  end;

  if Changed then
  begin
    mr := PromptSaveChanges;

    case mr of
      mrYes:
      begin
        // Try to save
        if FFileName = string.Empty then
        begin
          // No filename, show Save As dialog
          dialogSave.FileName := string.Empty;
          if dialogSave.Execute then
          begin
            if not SaveFile(dialogSave.FileName, Fast) then
              Result := False  // Save was cancelled or failed
            else
            begin
              FFileName := dialogSave.FileName;
              Changed := False;
            end;
          end
          else
            Result := False;  // User cancelled Save As dialog
        end
        else
        begin
          // Save to current file
          if not SaveFile(FFileName, Fast) then
            Result := False  // Save failed
          else
            Changed := False;
        end;
      end;
      mrNo:
      begin
        // Don't save, just close
        Result := True;
      end;
      mrCancel:
      begin
        // Cancel closing
        Result := False;
      end;
      else
        ;
    end;
  end;
end;

function TformPoBatch.PromptSaveChanges: TModalResult;
var
  FileNameDisplay: string;
begin
  if FFileName = string.Empty then
    FileNameDisplay := runtitled
  else
    FileNameDisplay := ExtractFileName(FFileName);

  Result := MessageDlg(rsavechangestitle, Format(rsavechangesmsg, [FileNameDisplay]), mtConfirmation, [mbYes, mbNo, mbCancel], 0);
end;

procedure TformPoBatch.HandleCommandLineParameters;
var
  i: integer;
  Param: string;
  ValidExtensions: array of string;
  FileExt: string;
  j: integer;
begin
  ValidExtensions := ['.po', '.pot'];

  // Skip the first parameter (executable path)
  for i := 1 to ParamCount do
  begin
    Param := ParamStr(i);

    // Skip empty parameters and command-line switches. A leading '/' is
    // a switch only on Windows: on Unix-like systems it starts an absolute
    // path, so it must reach the FileExists check below
    if (Param = string.Empty) or (Param[1] = '-') then
      Continue;
    {$IFDEF WINDOWS}
    if Param[1] = '/' then
      Continue;
    {$ENDIF}

    // Check if parameter is a file
    if FileExists(Param) then
    begin
      // Check file extension
      FileExt := LowerCase(ExtractFileExt(Param));
      for j := 0 to High(ValidExtensions) do
      begin
        if FileExt = ValidExtensions[j] then
        begin
          FCommandLineFile := Param;
          Break;
        end;
      end;

      if FCommandLineFile <> string.Empty then
        Break;
    end
    else
    begin
      // Parameter might be a file path with spaces (passed without quotes)
      // Try to see if it's a partial path
      if Pos(' ', Param) > 0 then
      begin
        // This might be part of a path with spaces, we could try to reconstruct
        // For simplicity, we'll just store the first parameter that looks like a file
        FCommandLineFile := Param;
        // Note: In real application, you might want to handle quoted paths properly
      end;
    end;
  end;
end;

function TformPoBatch.ValidateFileForOpen(const AFileName: string): boolean;
var
  ValidExtensions: array of string;
  FileExt: string;
  i: integer;
begin
  Result := False;

  // Check if file exists
  if not FileExists(AFileName) then
  begin
    MessageDlg(rerrortitle, Format(rerrornotexist, [AFileName]),
      mtError, [mbOK], 0);
    Exit;
  end;

  // Check if file is valid (optional - you can remove this if you want to accept any file)
  ValidExtensions := ['.po', '.pot'];
  FileExt := LowerCase(ExtractFileExt(AFileName));

  for i := 0 to High(ValidExtensions) do
  begin
    if FileExt = ValidExtensions[i] then
    begin
      Result := True;
      Exit;
    end;
  end;

  // If file extension is not in our list, ask for confirmation
  if MessageDlg(ropenfiletitle, Format(ropenfileunknown, [ExtractFileName(AFileName)]), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    Result := True;
  end;
end;

function TformPoBatch.NewFile(AFileName: string = string.Empty): boolean;
begin
  Result := True;
  try
    FPoFile.Reset;
    FPoFile.HeaderValue['X-Generator'] := AppName + ' ' + GetAppVersion;
    Language := string.Empty;
    SetDefaultQACheckOptions;
    ApplyQACheckOptionsToMenu;
    FFileName := AFileName;

    // Run QA checks once for the whole file
    FPoFile.QAChecksEnabled := ACheckEnabled.Checked;
    FPoFile.CheckAllQA;

    Changed := False;
    FPoFileBackup.Assign(FPoFile);
    FillGrid;
    FillGridHeaders;
    UpdateTranslatePanel;
    SyncPath;

    // A new document has no file on disk yet
    ClearFileSnapshot;
  except
    Result := False;
    raise;
  end;
end;

function TformPoBatch.OpenFile(const AFileName: string; CheckCanClose: boolean = True): boolean;
begin
  Result := False;

  // Validate file before opening
  if not ValidateFileForOpen(AFileName) then
    Exit;

  // Check if we need to save current changes
  if CheckCanClose and not IsCanClose then
    Exit;

  // Try to load the file
  if LoadFile(AFileName) then
  begin
    FFileName := AFileName;
    AddRecentFile(FFileName);
    Changed := False;
    FillGrid;
    FillGridHeaders;
    SyncPath;

    if Grid.RowCount > 1 then
    begin
      Grid.Row := 1;
      FLastRow := 1;
      UpdateTranslatePanel;
    end;

    Result := True;
  end;
end;

function TformPoBatch.OpenPath(const APath: string; Force: boolean = False): boolean;
var
  TempFiles: TStringList;
  i: integer;
begin
  Result := False;
  if not DirectoryExists(APath) then Exit;

  // Cancel any pending analysis from a previously opened path
  Inc(FAnalizeGeneration);

  if (PoFiles.Count = 0) or Force then
  begin
    TempFiles := TStringList.Create;
    try
      // Scan for both .po and .pot files
      TOS.FindFilesByMasks(APath, ['*.po', '*.pot'], TempFiles);

      // If no files found, leave the current state unchanged
      if TempFiles.Count = 0 then
        Exit;

      // Success: replace the old list with the new one
      FPoFiles.Assign(TempFiles);
      FPathIndex := -1;
      SetLength(FFileStatuses, 0);
    finally
      TempFiles.Free;
    end;
  end
  else
  begin
    // Files came from settings, drop entries that no longer exist on disk
    // and keep FFileStatuses aligned with the shortened list
    for i := FPoFiles.Count - 1 downto 0 do
      if not FileExists(FPoFiles[i]) then
      begin
        FPoFiles.Delete(i);
        if i < Length(FFileStatuses) then
          Delete(FFileStatuses, i, 1);

        // Adjust the index of the currently opened file
        if FPathIndex = i then
          FPathIndex := -1
        else
        if FPathIndex > i then
          Dec(FPathIndex);
      end;

    // Pick up files that appeared in the directory since the cache was saved
    TempFiles := TStringList.Create;
    try
      TOS.FindFilesByMasks(APath, ['*.po', '*.pot'], TempFiles);
      for i := 0 to TempFiles.Count - 1 do
        if FPoFiles.IndexOf(TempFiles[i]) < 0 then
        begin
          FPoFiles.Add(TempFiles[i]);
          SetLength(FFileStatuses, Length(FFileStatuses) + 1);
          // Status is recomputed by AnalizePath right after OpenPath returns
          FFileStatuses[High(FFileStatuses)] := psEmptyTranslation;
        end;
    finally
      TempFiles.Free;
    end;
  end;

  ListPath.Items.Clear;
  for i := 0 to FPoFiles.Count - 1 do
    ListPath.Items.Add(ExtractFileName(FPoFiles[i]));
  FLastPathIndex := -1;   // no file is selected in the new folder

  UpdateInterface;
  SyncPath;

  Result := True;
end;

procedure TformPoBatch.AnalizePath(AIndex: integer = -1; ADraw: boolean = False);
var
  Gen, i: integer;
begin
  Gen := FAnalizeGeneration;
  try
    // We analyze each file and save the status
    if AIndex < 0 then
    begin
      SetLength(FFileStatuses, FPoFiles.Count);
      for i := 0 to FPoFiles.Count - 1 do
      begin
        if Gen <> FAnalizeGeneration then Exit;
        if i >= FPoFiles.Count then Exit;

        FFileStatuses[i] := TPOFile.GetFileStatus(FPoFiles[i]);
        if ADraw then ListPath.Invalidate;
        Application.ProcessMessages;
      end;
    end
    else
    begin
      if (AIndex < 0) or (AIndex >= FPoFiles.Count) or (AIndex >= Length(FFileStatuses)) then
        Exit;

      FFileStatuses[AIndex] := TPOFile.GetFileStatus(FPoFiles[AIndex]);
      if ADraw then ListPath.Repaint;
    end;
  finally
    ListPath.Invalidate;
  end;
end;

procedure TformPoBatch.LoadPath(Data: PtrInt);
begin
  if (Path <> string.Empty) then
  begin
    if OpenPath(Path) then
    begin
      UpdatePath;
      AnalizePath(-1, True);
    end
    else
    begin
      Path := string.Empty;
      UpdateInterface; // refresh caption and UI after clearing invalid path
    end;
  end;
end;

procedure TformPoBatch.ClosePath;
begin
  FPath := string.Empty;
  UpdatePath;
  UpdateInterface;
end;

procedure TformPoBatch.UpdatePath;
var
  Enable: boolean;
begin
  Enable := FPath <> string.Empty;
  ListPath.Visible := Enable;
  SplitterPath.Visible := Enable;
  MenuFilePathClose.Enabled := Enable;
  if not Enabled then
    FLastPathIndex := -1;
  UpdateCaption;
end;

procedure TformPoBatch.SyncPath;
var
  Idx: integer;
begin
  ListPath.ItemIndex := -1;
  FLastPathIndex := -1;
  if (Path = string.Empty) or (FFileName = string.Empty) then Exit;
  if ExtractFilePath(FFileName) <> IncludeTrailingPathDelimiter(Path) then Exit;

  Idx := FPoFiles.IndexOf(FFileName);
  if Idx < 0 then Exit;

  if ListPath.Items.Count > Idx then
  begin
    ListPath.Selected[Idx] := True;
    ListPath.ItemIndex := Idx;
    ListPath.Invalidate;
  end;
  FLastPathIndex := Idx;
end;

procedure TformPoBatch.SelectPath;
var
  Idx: integer;
  FullPath: string;
  SavedRow: integer;
  SavedScroll: TGridScrollState;
begin
  Idx := ListPath.ItemIndex;
  if Idx < 0 then Exit;   // no file selected

  // Save current row and scroll before any changes
  SavedRow := Grid.Row;
  SavedScroll := Grid.SaveScrollState;

  // Remember the previous valid selection
  FPathIndex := FLastPathIndex;

  // Tentatively accept the new index (will be confirmed or reverted)
  FLastPathIndex := Idx;

  if Idx >= FPoFiles.Count then Exit;   // safety check
  FullPath := FPoFiles[Idx];

  // Attempt to load the file
  Self.LockUpdate;
  Grid.OnSelectCell := nil;
  try
    // Ask to save current changes – if user cancels, revert the selection
    if not IsCanClose(True) then
    begin
      ListPath.ItemIndex := FPathIndex;
      FLastPathIndex := FPathIndex;
      Exit;
    end;

    if LoadFile(FullPath) then
    begin
      FFileName := FullPath;
      Changed := False;
      FillGrid;
      FillGridHeaders;
      if Grid.RowCount > 1 then
      begin
        // Try to restore saved row, default to 1 if out of range
        if SavedRow < Grid.RowCount then
          Grid.Row := SavedRow
        else
          Grid.Row := 1;
        // Restore the full viewport scroll (row, column and pixel offsets)
        Grid.RestoreScrollState(SavedScroll);
        FLastRow := Grid.Row;
        FPathIndex := ListPath.ItemIndex;
        // Reuse the already loaded model instead of re-reading the file
        if (FPathIndex >= 0) and (FPathIndex < Length(FFileStatuses)) then
        begin
          FFileStatuses[FPathIndex] := TPOFile.ComputeStatusFromModel(FPoFile);
          ListPath.Invalidate;
        end;
      end;
      UpdateTranslatePanel;
    end
    else
    begin
      // Loading failed – revert to the previous selection
      ListPath.ItemIndex := FPathIndex;
      FLastPathIndex := FPathIndex;
    end;
  finally
    Self.UnlockUpdate;

    if FPathMouseSelecting then
    begin
      FPathMouseSelecting := False;
      if FSwitchToTable and Grid.CanFocus then
        Grid.SetFocus;
      Grid.Invalidate;
    end;

    Grid.OnSelectCell := @GridSelectCell;
  end;
end;

function TformPoBatch.LoadFile(AFileName: string): boolean;
var
  Input: TStringList;
  Stream: TStringStream;
begin
  Result := False;

  if not FileExists(AFileName) then
  begin
    MessageDlg(rerrortitle, Format(rerrornotexistine, [AFileName]), mtError, [mbOK], 0);
    Exit;
  end;

  // Check if file is readable
  try
    if FileSize(AFileName) > 50 * 1024 * 1024 then // 50 MB limit
    begin
      if MessageDlg(rlargefiletitle, Format(rlargefileconfirm, [FileSize(AFileName) div 1024 div 1024]),
        mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
        Exit;
    end;
  except
    ; // Ignore file size check errors
  end;

  Input := TStringList.Create;
  try
    Input.TrailingLineBreak := TOS.FileEndsWithLineBreak(AFileName);
    try
      // Load file with UTF-8 encoding (try UTF-8 first, fallback to ANSI)
      try
        Input.LoadFromFile(AFileName, TEncoding.UTF8);
      except
        // If UTF-8 fails, try ANSI
        Input.LoadFromFile(AFileName);
      end;

      // Load into FPoFile
      Stream := TStringStream.Create(Input.Text, TEncoding.UTF8);
      try
        FPoFile.LoadFromStream(Stream);
      finally
        Stream.Free;
      end;

      // Switch to the QA options remembered for this language
      Language := DetectLanguage(AFileName);
      LoadQACheckOptionsForLanguage(FLanguage);
      ApplyQACheckOptionsToMenu;

      // Preserve the master switch across file loads
      FPoFile.QAChecksEnabled := ACheckEnabled.Checked;

      // Run QA checks once for the whole file
      FPoFile.CheckAllQA;

      FPoFileBackup.Assign(FPoFile);

      // Remember the on-disk state so SaveFile can detect external changes
      TakeFileSnapshot(AFileName);

      UpdateInterface;
      Result := True;
    except
      on E: Exception do
      begin
        MessageDlg(rloaderrortitle, Format(rloaderrormsg, [E.Message]),
          mtError, [mbOK], 0);
        Result := False;
      end;
    end;
  finally
    Input.Free;
  end;
end;

function TformPoBatch.SaveFile(AFileName: string; Fast: boolean = False): boolean;
var
  Output: TStringList;
  Stream: TStringStream;
begin
  Result := False;
  if FSaving then Exit; // already saving

  // Validate filename
  if Trim(AFileName) = string.Empty then
  begin
    MessageDlg(rerrortitle, rerrorinvalidfilename, mtError, [mbOK], 0);
    Exit;
  end;

  // Detect the case when the target file was modified by another application
  // since it was opened; only applies when overwriting the same file
  if FHasFileSnapshot and FileChangedOnDisk and SameFileName(AFileName, FFileName) then
  begin
    case AskFileChanged(True) of
      mrYes:
        ; // Overwrite: proceed with the normal save
      mrNo:
      begin
        // Reload: discard local changes and load the on-disk version
        Result := LoadFile(AFileName);
        if Result then
        begin
          FillGrid;
          FillGridHeaders;
          UpdateTranslatePanel;
          Changed := False;
        end;
        Exit;
      end;
      else
        // Cancel (or any other result): leave the file untouched
        Exit(False);
    end;
  end;

  FSaving := True;
  try
    SaveGrid;
    SaveGridHeaders;
    ApplyFileHeaders(FPoFile, AFileName);

    if not Fast then FillGridHeaders;

    Screen.Cursor := crHourGlass;
    Output := TStringList.Create;
    try
      try
        // Save FPoFile content into a string first
        begin
          Stream := TStringStream.Create(string.Empty, TEncoding.UTF8);
          try
            FPoFile.SaveToStream(Stream);         // serialize all entries to UTF-8 stream
            Output.Text := Stream.DataString;     // get resulting string
          finally
            Stream.Free;
          end;
        end;

        // Ensure the file ends with a line break (PO/POT standard)
        Output.TrailingLineBreak := True;

        // Ensure directory exists
        ForceDirectories(ExtractFilePath(AFileName));

        // TStringList.Text assignment above normalizes the line breaks, so
        // the actual break style must be re-applied before writing to disk;
        // otherwise SaveToFile falls back to the platform default
        case FPoFile.LineEndingStyle of
          pleCRLF: Output.LineBreak := #13#10;
          pleCR: Output.LineBreak := #13;
          else
            Output.LineBreak := #10;
        end;

        // Save file with UTF-8 encoding (without BOM)
        Output.SaveToFile(AFileName, TEncoding.UTF8);
        FPoFileBackup.Assign(FPoFile);

        // Refresh the snapshot so the next save sees a clean on-disk state
        TakeFileSnapshot(AFileName);

        // Push the saved translations into the memory so they become
        // available for future lookups; failures must not break the save
        try
          RememberCurrentFileIntoMemory;
        except
          ; // Ignore TM errors on save
        end;

        AnalizePath(FPathIndex);
        if not Fast then
        begin
          UpdateInterface;
          UpdateTranslatePanel;
        end;

        Result := True;
      except
        on E: Exception do
        begin
          MessageDlg(rsaveerrortitle, Format(rsaveerrormsg, [E.Message]),
            mtError, [mbOK], 0);
          Result := False;
        end;
      end;
    finally
      Screen.Cursor := crDefault;
      Output.Free;
    end;
  finally
    FSaving := False;
  end;
end;

procedure TformPoBatch.ApplyFileHeaders(APoFile: TPOFile; const AFileName: string);
var
  OffsetMinutes: integer = 0;
  TZSign: char = '+';
  RevisionDate: string = '';
begin
  if not Assigned(APoFile) then
    Exit;

  APoFile.HeaderValue['X-Generator'] := AppName + ' ' + GetAppVersion;

  // Overwrite Last-Translator with the configured values when at least one is set
  if (Trim(FTranslatorName) <> string.Empty) or (Trim(FTranslatorEmail) <> string.Empty) then
  begin
    if (Trim(FTranslatorName) <> string.Empty) and (Trim(FTranslatorEmail) <> string.Empty) then
      APoFile.HeaderValue['Last-Translator'] := Trim(FTranslatorName) + ' <' + Trim(FTranslatorEmail) + '>'
    else if Trim(FTranslatorEmail) <> string.Empty then
      APoFile.HeaderValue['Last-Translator'] := Trim(FTranslatorEmail)
    else
      APoFile.HeaderValue['Last-Translator'] := Trim(FTranslatorName);
  end;

  // Only refresh PO-Revision-Date when overwriting an existing file, so a
  // PO file created from a POT keeps the (usually empty) date from the template
  if FileExists(AFileName) then
  begin
    OffsetMinutes := GetLocalTimeOffset;
    if OffsetMinutes < 0 then
    begin
      TZSign := '-';
      OffsetMinutes := -OffsetMinutes;
    end;
    RevisionDate := FormatDateTime('yyyy-mm-dd hh:nn', Now) + TZSign + Format('%.2d%.2d',
      [OffsetMinutes div 60, OffsetMinutes mod 60]);
    APoFile.HeaderValue['PO-Revision-Date'] := RevisionDate;
  end;
end;

procedure TformPoBatch.TakeFileSnapshot(const AFileName: string = '');
var
  AName: string;
  CurAge: longint;
begin
  AName := AFileName;
  if AName = '' then
    AName := FFileName;
  if (AName = '') or not FileExists(AName) then
  begin
    ClearFileSnapshot;
    Exit;
  end;
  CurAge := FileAge(AName);
  if CurAge <= 0 then
  begin
    ClearFileSnapshot;
    Exit;
  end;
  FLastFileMTime := FileDateToDateTime(CurAge);
  FLastFileSize := FileUtil.FileSize(AName);
  FSnapshotFileName := AName;
  FHasFileSnapshot := True;
end;

procedure TformPoBatch.ClearFileSnapshot;
begin
  FHasFileSnapshot := False;
  FSnapshotFileName := '';
  FLastFileMTime := 0;
  FLastFileSize := 0;
end;

function TformPoBatch.FileChangedOnDisk: boolean;
var
  CurAge: longint;
  CurSize: int64;
  CurMTime: TDateTime;
begin
  Result := False;
  if not FHasFileSnapshot or (FFileName = '') then
    Exit;

  // The snapshot belongs to a specific file. If the user has switched the
  // target file (e.g. during CreatePoFileFromPot), the snapshot is stale
  // and the check must be skipped
  if not SameFileName(FSnapshotFileName, FFileName) then
    Exit;

  if not FileExists(FFileName) then
    Exit(True);
  CurAge := FileAge(FFileName);
  if CurAge <= 0 then
    Exit(True);
  CurSize := FileUtil.FileSize(FFileName);
  CurMTime := FileDateToDateTime(CurAge);
  Result := (CurSize <> FLastFileSize) or (CurMTime <> FLastFileMTime);
end;

function TformPoBatch.AskFileChanged(AIsSave: boolean = True): TModalResult;
var
  Msg, CapYes, CapNo: string;
begin
  // The message and button captions differ depending on the context:
  // saving means the user explicitly wants to write, activation just
  // means they returned to the window
  Msg := Format(rfilechangedmsg, [ExtractFileName(FFileName)]) + #13#10#13#10;
  if AIsSave then
  begin
    Msg := Msg + rfilechangedmsgsave;
    CapYes := rfilechangedoverwrite;
    CapNo := rfilechangedreload;
  end
  else
  begin
    Msg := Msg + rfilechangedmsgactivate;
    CapYes := rfilechangedkeepchanges;
    CapNo := rfilechangedreloaddisk;
  end;

  // QuestionDlg accepts only pairs of ModalResult and Caption.
  // The first button becomes the default, the button with mrCancel
  // becomes the cancel button (Esc).
  Result := QuestionDlg(rfilechangedtitle, Msg, mtConfirmation, [mrYes, CapYes, mrNo, CapNo, mrCancel, rfilechangedcancel], 0);
end;

function TformPoBatch.CreatePoFileFromPot(const APotFileName, ACode: string; out ANewFileName: string): boolean;
var
  BaseName: string;
begin
  // Creates a single PO file from the POT template for the given language code;
  // returns the full path of the new file in ANewFileName on success.
  Result := False;
  ANewFileName := string.Empty;

  // Build the target file name as <base>.<lang>.po in the POT directory
  BaseName := ChangeFileExt(ExtractFileName(APotFileName), '');
  ANewFileName := IncludeTrailingPathDelimiter(ExtractFilePath(APotFileName)) + BaseName + '.' + ACode + '.po';

  // Load the POT content into the model
  if not LoadFile(APotFileName) then
    Exit;

  // Fill in the standard headers in the canonical order and set the chosen language
  FPoFile.ApplyDefaultHeaders(ACode, 'PoBatch ' + GetAppVersion);

  Language := ACode;
  FFileName := ANewFileName;

  // Populate the grid from the freshly loaded POT before saving, otherwise
  // SaveGrid inside SaveFile would push the previous document back into the model
  FillGrid;
  FillGridHeaders;

  // Save the new file to disk
  if not SaveFile(ANewFileName) then
    Exit;

  Result := True;
end;

procedure TformPoBatch.ReloadCurrentFile(const AFileName: string);
begin
  if LoadFile(AFileName) then
  begin
    Changed := False;
    FillGrid;
    FillGridHeaders;
    UpdateTranslatePanel;
  end;
end;

procedure TformPoBatch.AddRecentFile(const AFileName: string);
var
  FullPath: string;
  Idx: integer;
begin
  if AFileName = string.Empty then
    Exit;

  FullPath := ExpandFileName(AFileName);
  if not FileExists(FullPath) then
    Exit;

  // Move existing entry to the top, or insert a new one
  Idx := FRecentFiles.IndexOf(FullPath);
  if Idx >= 0 then
    FRecentFiles.Delete(Idx);
  FRecentFiles.Insert(0, FullPath);

  // Trim the list to the configured limit
  while FRecentFiles.Count > MAX_RECENT_FILES do
    FRecentFiles.Delete(FRecentFiles.Count - 1);

  RebuildRecentMenu;
end;

procedure TformPoBatch.RebuildRecentMenu;
var
  Item: TMenuItem;
  i: integer;
  DisplayPath: string;
begin
  if not Assigned(MenuFileOpenRecent) then
    Exit;

  // Drop all previous dynamic entries
  while MenuFileOpenRecent.Count > 0 do
    MenuFileOpenRecent.Items[0].Free;

  MenuFileOpenRecent.Enabled := FRecentFiles.Count > 0;

  for i := 0 to FRecentFiles.Count - 1 do
  begin
    // Escape ampersands so they are not treated as accelerators
    DisplayPath := StringReplace(FRecentFiles[i], '&', '&&', [rfReplaceAll]);

    Item := TMenuItem.Create(MenuFileOpenRecent);
    if i < 9 then
      Item.Caption := '&' + IntToStr(i + 1) + ' ' + DisplayPath
    else
      Item.Caption := IntToStr(i + 1) + ' ' + DisplayPath;
    Item.Hint := FRecentFiles[i];
    Item.Tag := i;
    Item.OnClick := @OpenRecentFile;
    MenuFileOpenRecent.Add(Item);
  end;

  if FRecentFiles.Count > 0 then
  begin
    Item := TMenuItem.Create(MenuFileOpenRecent);
    Item.Caption := '-';
    MenuFileOpenRecent.Add(Item);

    Item := TMenuItem.Create(MenuFileOpenRecent);
    Item.Caption := ropenrecentclear;
    Item.OnClick := @ClearRecentFiles;
    MenuFileOpenRecent.Add(Item);
  end;
end;

procedure TformPoBatch.OpenRecentFile(Sender: TObject);
var
  Idx: integer;
  FullPath: string;
begin
  if not (Sender is TMenuItem) then
    Exit;

  Idx := TMenuItem(Sender).Tag;
  if (Idx < 0) or (Idx >= FRecentFiles.Count) then
    Exit;

  FullPath := FRecentFiles[Idx];
  if not FileExists(FullPath) then
  begin
    // Silently drop entries whose files no longer exist
    FRecentFiles.Delete(Idx);
    RebuildRecentMenu;
    Exit;
  end;

  OpenFile(FullPath);
end;

procedure TformPoBatch.ClearRecentFiles(Sender: TObject);
begin
  FRecentFiles.Clear;
  RebuildRecentMenu;
end;

{%EndRegion}

{%Region -fold Methods}

procedure TformPoBatch.UpdateCaption;
var
  BaseTitle: string;
  AppName: string;
  FileInPath: boolean;
begin
  AppName := 'PoBatch';

  if FFileName = string.Empty then
  begin
    // No file loaded – show path (if any) with "Untitled"
    if FPath <> string.Empty then
      BaseTitle := Format(rpathuntitled, [FPath])
    else
      BaseTitle := runtitled;
  end
  else
  begin
    // Check whether the opened file resides inside the currently open folder
    FileInPath := (FPath <> string.Empty) and (ExtractFilePath(FFileName) = IncludeTrailingPathDelimiter(FPath));

    if (FPath <> string.Empty) and not FileInPath then
      // File belongs to the open folder: display folder and file name only
      BaseTitle := FPath + ', ' + FFileName
    else
      // File is outside the open folder (or no folder open): show full file path
      BaseTitle := FFileName;
  end;

  // Append modification marker and application name
  if Changed then
    Caption := BaseTitle + '* - ' + AppName
  else
    Caption := BaseTitle + ' - ' + AppName;

  // Taskbar title (same logic, without the app name suffix)
  Application.Title := BaseTitle;
  if Changed then
    Application.Title := Application.Title + '*';
end;

procedure TformPoBatch.UpdateInterface;
begin
  UpdateCaption;
  ListPath.ItemHeight := Self.Canvas.TextHeight('Hg') + 4;
  ListPath.Invalidate;   // repaint the list (e.g. modified marker)
  Application.QueueAsyncCall(@FixSplitters, 0);
end;

procedure TformPoBatch.UpdateFileStatus(const AFileName: string);
var
  Idx: integer;
begin
  // Only if a folder is open and we have a valid file
  if (FPath = string.Empty) or (AFileName = string.Empty) then Exit;
  if ExtractFilePath(AFileName) <> IncludeTrailingPathDelimiter(FPath) then Exit;

  Idx := FPoFiles.IndexOf(AFileName);
  if (Idx < 0) or (Idx >= Length(FFileStatuses)) then Exit;

  FFileStatuses[Idx] := TPOFile.GetFileStatus(AFileName);
  ListPath.Invalidate;   // repaint the list
end;

procedure TformPoBatch.UpdateSwitch(aRow: integer = -1);
var
  StartRow, EndRow, Row: integer;
  HasFuzzy: boolean;
begin
  if aRow = -1 then aRow := Grid.Row;

  PanelCheck.Visible := Grid.RowCount > Grid.FixedRows;

  // Determine the range of rows to inspect
  if Grid.Selection.Top <> Grid.Selection.Bottom then
  begin
    StartRow := Grid.Selection.Top;
    EndRow := Grid.Selection.Bottom;
  end
  else
  begin
    StartRow := aRow;
    EndRow := aRow;
  end;

  // Safety clamp: selection may exceed actual row count
  if EndRow >= Grid.RowCount then
    EndRow := Grid.RowCount - 1;
  if StartRow < Grid.FixedRows then
    StartRow := Grid.FixedRows;

  // Check if any selected row has the fuzzy flag set to '1'
  HasFuzzy := False;
  for Row := StartRow to EndRow do
  begin
    if (Row >= Grid.FixedRows) and ((Grid.Cells[CELL_FUZZY, Row] = '0') or (Grid.Cells[CELL_FUZZY, Row] = '1')) then
    begin
      if Grid.Cells[CELL_FUZZY, Row] = '1' then
      begin
        HasFuzzy := True;
        Break;
      end;
    end;
  end;

  // Update the switch image and styling based on the presence of any fuzzy row
  if (PanelCheck.Visible) and (Grid.Row > -1) then
  begin
    if HasFuzzy then
    begin
      ImageSwitch.Tag := 1;
      ImageSwitch.ImageIndex := TDarkUtils.ThemeValue(1, 3);
    end
    else
    begin
      ImageSwitch.Tag := 0;
      ImageSwitch.ImageIndex := TDarkUtils.ThemeValue(0, 2);
    end;

    PanelCheck.Color := ifthen(ImageSwitch.Tag = 1, TDarkUtils.ThemeColor(clInfo, clInfoDark), clWindow);
    if ImageSwitch.Tag = 0 then
      LabelSwitch.Font.Color := TDarkUtils.ThemeColor(clMidGray, clMidGrayDark)
    else
      LabelSwitch.Font.Color := clWindowText;
  end
  else
  begin
    ImageSwitch.Tag := 0;
    ImageSwitch.ImageIndex := TDarkUtils.ThemeValue(0, 2);
    PanelCheck.Color := clWindow;
    LabelSwitch.Font.Color := TDarkUtils.ThemeColor(clMidGray, clMidGrayDark);
  end;
end;

procedure TformPoBatch.UpdateValid(aRow: integer = -1);
var
  Entry: TPOEntry;
begin
  SaveRow(aRow);
  if aRow = -1 then aRow := Grid.Row;
  Entry := RowEntry(aRow);
  if Assigned(Entry) then
  begin
    // Refresh QA results before computing the valid flag
    FPoFile.CheckEntryQA(Entry);
    Grid.Cells[CELL_VALID, aRow] := IfThen(Entry.IsValid, '1', '0');
  end;
end;

procedure TformPoBatch.UpdateQACheck(aRow: integer = -1);
var
  Entry, SelEntry: TPOEntry;
  I, Count, Row: integer;
  BgColor: TColor;
  StartRow, EndRow: integer;
  HasIssues: boolean;
begin
  MemoQA.Lines.BeginUpdate;
  try
    MemoQA.Lines.Clear;

    if aRow = -1 then
      aRow := Grid.Row;

    if (aRow < Grid.FixedRows) or (aRow >= Grid.RowCount) then
    begin
      BgColor := clWindow;
      PanelQA.Color := BgColor;
      MemoQA.Color := BgColor;
      ImageQA.Visible := False;
      Exit;
    end;

    Entry := RowEntry(aRow);
    if not Assigned(Entry) then
    begin
      BgColor := clWindow;
      PanelQA.Color := BgColor;
      MemoQA.Color := BgColor;
      ImageQA.Visible := False;
      Exit;
    end;

    // Refresh QA results for this entry before showing them
    FPoFile.CheckEntryQA(Entry);

    Count := Length(Entry.QACheckResults);
    for I := 0 to Count - 1 do
      MemoQA.Lines.Add(Entry.QACheckResults[I]);

    // Determine the range of rows to inspect for issue highlighting
    if Grid.Selection.Top <> Grid.Selection.Bottom then
    begin
      StartRow := Grid.Selection.Top;
      EndRow := Grid.Selection.Bottom;
    end
    else
    begin
      StartRow := aRow;
      EndRow := aRow;
    end;

    // Clamp to valid data rows
    if StartRow < Grid.FixedRows then
      StartRow := Grid.FixedRows;
    if EndRow >= Grid.RowCount then
      EndRow := Grid.RowCount - 1;

    // Highlight the whole panel when any selected row has QA issues
    HasIssues := False;
    for Row := StartRow to EndRow do
    begin
      SelEntry := RowEntry(Row);
      if Assigned(SelEntry) then
      begin
        FPoFile.CheckEntryQA(SelEntry);
        if SelEntry.IsFuzzy or (Length(SelEntry.QACheckResults) > 0) then
        begin
          HasIssues := True;
          Break;
        end;
      end;
    end;

    if HasIssues then
      BgColor := TDarkUtils.ThemeColor(clInfo, clInfoDark)
    else
      BgColor := clWindow;

    PanelQA.Color := BgColor;
    MemoQA.Color := BgColor;

    // Show the warning icon only when the current entry has QA issues
    ImageQA.ImageIndex := TDarkUtils.ThemeValue(0, 1);
    ImageQA.Visible := Count > 0;
  finally
    MemoQA.Lines.EndUpdate;
  end;
end;

procedure TformPoBatch.UpdateTranslatePanel(aRow: integer = -1);
var
  OriginalOnChange: TNotifyEvent;
  NewText: string;
  SavedZoom: double = 0;
begin
  if aRow = -1 then aRow := Grid.Row;
  UpdateQACheck(aRow);
  UpdateSwitch(aRow);
  UpdateStatusBar;

  // We proceed further only if the translation panel is visible
  if not Pages.Visible then Exit;

  // Source memo
  NewText := Grid.Cells[CELL_TEXT, aRow];
  if not MemoSource.Text.EqualNormalized(NewText) then
  begin
    OriginalOnChange := MemoSource.OnChange;
    MemoSource.OnChange := nil;
    SavedZoom := MemoSource.ZoomFactor;
    try
      MemoSource.Text := NewText;
    finally
      MemoSource.OnChange := OriginalOnChange;
      MemoSource.ZoomFactor := SavedZoom;
    end;
    MemoSource.ClearUndoHistory;
  end;
  MemoSource.UpdateState(5);

  // Plural memo
  NewText := Grid.Cells[CELL_PLURAL, aRow];
  if not MemoPlural.Text.EqualNormalized(NewText) then
  begin
    MemoPlural.OnChange := nil;
    SavedZoom := MemoPlural.ZoomFactor;
    try
      MemoPlural.Text := NewText;
    finally
      MemoPlural.OnChange := @MemoPluralChange;
      MemoPlural.ZoomFactor := SavedZoom;
    end;
    MemoPlural.ClearUndoHistory;
  end;
  MemoPlural.Visible := MemoPlural.Text <> string.Empty;
  ShapePlural.Visible := MemoPlural.Text <> string.Empty;
  MemoPlural.UpdateState(5);

  if MemoPlural.Visible then
  begin
    FillGridPlural(aRow);
    GridPlural.Visible := True;
    // Zero the width so the memo cannot take space even when its window
    // stays shown despite Visible being False
    MemoTranslation.Width := 0;
    MemoTranslation.Visible := False;
    MemoTranslation.Clear;
    GridPlural.Align := alClient;
    // Keep the grid above the memo in case the hidden window is still painted
    GridPlural.BringToFront;
  end
  else
  begin
    GridPlural.Visible := False;
    MemoTranslation.Align := alClient;
    MemoTranslation.BringToFront;
    MemoTranslation.Visible := True;

    NewText := Grid.Cells[CELL_TRANSLATION, aRow];
    if not MemoTranslation.Text.EqualNormalized(NewText) then
    begin
      OriginalOnChange := MemoTranslation.OnChange;
      MemoTranslation.OnChange := nil;
      SavedZoom := MemoTranslation.ZoomFactor;
      try
        MemoTranslation.Text := NewText;
      finally
        MemoTranslation.OnChange := OriginalOnChange;
        MemoTranslation.ZoomFactor := SavedZoom;
      end;
      MemoTranslation.ClearUndoHistory;
    end;
    MemoTranslation.UpdateState(5);
  end;
  FillGridComments(aRow);
  Application.QueueAsyncCall(@FixSplitters, 0);
end;

procedure TformPoBatch.UpdateSpellCheckMemo(Data: PtrInt);
begin
  if Data = 1 then
  begin
    // Switch spell check to active memo (only when it changes)
    if (Grid.Col = CELL_TEXT) and (SpellSource.RichMemo <> FRichEditor) then
      SpellSource.RichMemo := FRichEditor;
    if (Grid.Col = CELL_TRANSLATION) and (SpellTranslation.RichMemo <> FRichEditor) then
      SpellTranslation.RichMemo := FRichEditor;
  end
  else
  begin
    // Switch spell check to bottom memo
    if SpellSource.RichMemo = FRichEditor then
      SpellSource.RichMemo := MemoSource;
    if SpellTranslation.RichMemo = FRichEditor then
      SpellTranslation.RichMemo := MemoTranslation;
  end;
end;

procedure TformPoBatch.UpdateStatusBar;
var
  I, J: integer;
  Entry: TPOEntry;
  Total, Translated, Remaining, Percent: integer;
  Invalid, Empty, Fuzzy, QA: integer;
  IsEmpty: boolean;
begin
  if not Assigned(StatusBar) or (StatusBar.Panels.Count < 4) then
    Exit;

  Total := 0;
  Empty := 0;
  Invalid := 0;
  Fuzzy := 0;
  QA := 0;

  if Assigned(FPoFile) then
    for I := 0 to FPoFile.Entries.Count - 1 do
    begin
      Entry := FPoFile.Entries[I];
      // Skip the header entry
      if Entry.MsgId = string.Empty then
        Continue;

      Inc(Total);

      // An entry counts as translated when at least one form has content
      if Entry.IsPlural then
      begin
        IsEmpty := True;
        for J := 0 to Entry.MsgStrCount - 1 do
          if Entry.MsgStr[J] <> string.Empty then
          begin
            IsEmpty := False;
            Break;
          end;
      end
      else
        IsEmpty := Entry.MsgStrSimple = string.Empty;

      if IsEmpty then
        Inc(Empty);

      if not Entry.IsValid then
        Inc(Invalid);

      if Entry.IsFuzzy then
        Inc(Fuzzy);

      if Length(Entry.QACheckResults) > 0 then
        Inc(QA);
    end;

  Translated := Total - Empty;
  Remaining := Empty;

  if Total > 0 then
    Percent := Round(Translated * 100 / Total)
  else
    Percent := 0;

  StatusBar.Panels[1].Text := Format(rstatustranslated, [Translated, Total, Percent, Remaining]);
  StatusBar.Panels[2].Text := Format(rstatusinvalid, [Invalid, Fuzzy, QA, Empty]);

  // Line ending style, displayed like Notepad does
  if Assigned(FPoFile) then
  begin
    case FPoFile.LineEndingStyle of
      pleCRLF: StatusBar.Panels[3].Text := rstatuscrlf;
      pleCR: StatusBar.Panels[3].Text := rstatuscr;
      else
        StatusBar.Panels[3].Text := rstatuslf;
    end;
  end
  else
    StatusBar.Panels[3].Text := string.Empty;
end;

procedure TformPoBatch.SwitchCheck;
var
  StartRow, EndRow, Row: integer;
begin
  // toggle switch image and remember new state
  if ImageSwitch.Tag = 0 then
  begin
    ImageSwitch.Tag := 1;
    ImageSwitch.ImageIndex := TDarkUtils.ThemeValue(1, 3);
  end
  else
  begin
    ImageSwitch.Tag := 0;
    ImageSwitch.ImageIndex := TDarkUtils.ThemeValue(0, 2);
  end;

  // apply to all selected rows
  if Grid.Selection.Top = Grid.Selection.Bottom then
  begin
    StartRow := Grid.Row;
    EndRow := Grid.Row;
  end
  else
  begin
    StartRow := Grid.Selection.Top;
    EndRow := Grid.Selection.Bottom;
  end;

  for Row := StartRow to EndRow do
  begin
    if Row >= Grid.FixedRows then
    begin
      Grid.Cells[CELL_FUZZY, Row] := ImageSwitch.Tag.ToString;
      UpdateValid(Row);
    end;
  end;

  UpdateSwitch;
  UpdateTranslatePanel;

  Changed := True;
  Grid.Invalidate;
end;

function TformPoBatch.CanActionEnable: boolean;
begin
  // Do not let main form actions intercept keys when another form has focus
  if Screen.ActiveCustomForm <> Self then Exit(False);

  //jcf:format=off
  Result :=
    not (Assigned(FRichEditor) and FRichEditor.Focused) and
    not (Assigned(MemoSource) and MemoSource.Focused) and
    not (Assigned(MemoPlural) and MemoPlural.Focused) and
    not (Assigned(MemoTranslation) and MemoTranslation.Focused) and
    not (Assigned(MemoQA) and MemoQA.Focused) and
    not (Assigned(Filter) and Filter.Focused) and
    not (Assigned(GridHeaders.InplaceEditor) and GridHeaders.InplaceEditor.Focused) and
    not (Assigned(GridPlural.InplaceEditor) and GridPlural.InplaceEditor.Focused) and
    not (Assigned(GridComments.InplaceEditor) and GridComments.InplaceEditor.Focused);
  //jcf:format=on
end;

function TformPoBatch.RowEntry(aRow: integer = -1): TPOEntry;
var
  Row: integer;
  EntryIndex: integer;
begin
  Result := nil;
  // Safety check: model must exist
  if not Assigned(FPoFile) then
    Exit;

  Row := ifthen(aRow = -1, Grid.Row, aRow);
  // Ignore header row or invalid selection
  if (Row < Grid.FixedRows) or (Row >= Grid.RowCount) then
    Exit;

  // Column 0 stores the permanent index in PoFile.Entries
  EntryIndex := StrToIntDef(Grid.Cells[0, Row], -1);
  if (EntryIndex < 0) or (EntryIndex >= FPoFile.Entries.Count) then
  begin
    EntryIndex := FPoFile.Entries.Add(TPOEntry.Create);
    Grid.Cells[0, Row] := EntryIndex.ToString;
  end;

  Result := FPoFile.Entries[EntryIndex];
end;

procedure TformPoBatch.DelayedSetMemoFocus(Data: PtrInt);
begin
  if Assigned(FRichEditor) and (FRichEditor.CanFocus) then
  begin
    FRichEditor.SetFocus;
    if Data = 1 then
      FRichEditor.SelectAll
    else
    if (FRichEditor.SelLength = 0) then
      FRichEditor.SelStart := FRichEditor.GetTextLen;
  end;
end;

procedure TformPoBatch.FixSplitters(Data: PtrInt);
const
  MinRows = 3;
begin
  ListPath.Left := 0;
  SplitterPath.Left := ListPath.Left + ListPath.Width;

  // Clamp both panels so a DPI change cannot push the splitters off screen:
  // headers get at most half the client area, and the bottom panel leaves
  // at least a few rows for the main grid
  GridHeaders.Height := Max(Min(GridHeaders.Height, (ClientHeight - StatusBar.Height)), GridHeaders.DefaultRowHeight *
    GridHeaders.FixedRows);
  Pages.Height := Max(Min(Pages.Height, ClientHeight - StatusBar.Height - GridHeaders.Height - Grid.DefaultRowHeight * MinRows),
    Grid.DefaultRowHeight * MinRows);

  GridHeaders.Top := 0;
  PanelFilter.Top := 0;
  SplitterHeaders.Top := GridHeaders.Top + GridHeaders.Height;

  // During extreme resize the form height can leave the valid range, and
  // assigning it to Top raises ELayoutException in the widget set
  if (Height > 0) and (Height <= High(smallint)) then
  begin
    Pages.Top := Height;
    SplitterPages.Top := Pages.Top - 1;
  end;

  ShapePlural.Left := 0;
end;

function TformPoBatch.CutGridsSelection: boolean;
begin
  // Perform copy first, then ContextMemoClear the selection
  Result := CopyGridsSelection;
  if Result then
    Result := DeleteGridsSelection;
end;

function TformPoBatch.CopyGridsSelection: boolean;
begin
  try
    if ActiveControl = Grid then
      Grid.CopyToClipboard(True)
    else if ActiveControl = GridHeaders then
      GridHeaders.CopyToClipboard(True)
    else if ActiveControl = GridPlural then
      GridPlural.CopyToClipboard(True)
    else if ActiveControl = GridComments then
      GridComments.CopyToClipboard(True)
    else
      Exit;
  except
    Result := False;
  end;
  Result := True;
end;

function TformPoBatch.PasteGridsSelection: boolean;
var
  i: integer;
begin
  Result := False;
  if ActiveControl = Grid then
  begin
    Grid.PasteFromClipboard;
    Result := True;
  end
  else if ActiveControl = GridHeaders then
  begin
    GridHeaders.PasteFromClipboard;
    Result := True;
  end
  else if ActiveControl = GridPlural then
  begin
    GridPlural.PasteFromClipboard;
    Result := True;
  end
  else if ActiveControl = GridComments then
  begin
    GridComments.PasteFromClipboard;
    Result := True;
  end;

  if Result then
  begin
    Changed := True;
    if (Grid.Col = CELL_TRANSLATION) or ((Grid.Col = CELL_TEXT) and (not MenuEditTranslationOnly.Checked)) then
    begin
      UpdateTranslatePanel;
      for i := Grid.FixedRows to Grid.RowCount - 1 do
        UpdateValid(i);
    end;
    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor);
    UpdateStatusBar;
  end;
end;

function TformPoBatch.DeleteGridsSelection: boolean;
var
  i: integer;
begin
  Result := False;

  if ActiveControl = Grid then
  begin
    if (not AEditTranslationOnly.Checked or ((Grid.Selection.Left = CELL_TRANSLATION) and
      (Grid.Selection.Right = CELL_TRANSLATION))) then
    begin
      if (Grid.Selection.Height > 0) then
      begin
        Grid.Clean(Max(Grid.Selection.Left, CELL_TEXT), Grid.Selection.Top, Grid.Selection.Right, Grid.Selection.Bottom, [gzNormal]);

        // Refresh the valid flag for every affected row
        for i := Grid.Selection.Top to Grid.Selection.Bottom do
          UpdateValid(i);
      end
      else
      begin
        Grid.Clean(Grid.Col, Grid.Row, Grid.Col, Grid.Row, [gzNormal]);
        UpdateValid;
      end;

      Changed := True;
      Result := True;
    end;
  end
  else
  if ActiveControl = GridHeaders then
  begin
    if (not AEditTranslationOnly.Checked or ((GridHeaders.Selection.Left = CELL_HEADERS_VALUE) and
      (GridHeaders.Selection.Right = CELL_HEADERS_VALUE))) and (GridHeaders.Selection.Height > 0) then
    begin
      if (GridHeaders.Selection.Height > 0) then
        GridHeaders.Clean(GridHeaders.Selection, [gzNormal])
      else
        GridHeaders.Clean(GridHeaders.Col, GridHeaders.Row, GridHeaders.Col, GridHeaders.Row, [gzNormal]);

      Changed := True;
      Result := True;
    end;
  end
  else
  if ActiveControl = GridPlural then
  begin
    if (GridPlural.Selection.Height > 0) then
      GridPlural.Clean(GridPlural.Selection, [gzNormal])
    else
      GridPlural.Clean(GridPlural.Col, GridPlural.Row, GridPlural.Col, GridPlural.Row, [gzNormal]);

    SaveGridPlural;
    UpdateValid;
    Changed := True;
    Result := True;
  end
  else
  if (ActiveControl = GridComments) and (not AEditTranslationOnly.Checked) then
  begin
    if (GridComments.Selection.Height > 0) then
      GridComments.Clean(GridComments.Selection, [gzNormal])
    else
      GridComments.Clean(GridComments.Col, GridComments.Row, GridComments.Col, GridComments.Row, [gzNormal]);

    SaveGridComments;
    UpdateValid;
    Changed := True;
    Result := True;
  end;

  if Result then
    UpdateStatusBar;
end;

function TformPoBatch.SelectGridsAll: boolean;
begin
  if ActiveControl = Grid then
    Grid.Selection := TGridRect.Create(CELL_VALID, 0, CELL_REFERENCE, Grid.RowCount)
  else
  if ActiveControl = GridHeaders then
    GridHeaders.Selection := TGridRect.Create(CELL_HEADERS_NAME, 0, CELL_HEADERS_VALUE, GridHeaders.RowCount)
  else
  if ActiveControl = GridPlural then
    GridPlural.Selection := TGridRect.Create(1, 0, 1, GridPlural.RowCount)
  else
  if ActiveControl = GridComments then
    GridComments.Selection := TGridRect.Create(CELL_COMMENTS_TYPE, 0, CELL_COMMENTS_VALUE, GridPlural.RowCount);
  Result := True;
end;

function TformPoBatch.EntryMatchesFilter(Entry: TPOEntry; const AFilter: string): boolean;
var
  PrevStrings: TStrings;
  LowerFilter: string;
begin
  if AFilter = string.Empty then Exit(True);
  LowerFilter := LowerCase(AFilter);

  if (AFilter = '1') or (AFilter = '=1') then Exit(Entry.IsValid)
  else
  if (AFilter = '0') or (AFilter = '=0') then Exit(not Entry.IsValid);

  // Check original
  if Pos(LowerFilter, LowerCase(Entry.MsgId)) > 0 then Exit(True);

  // Check translation
  if Pos(LowerFilter, LowerCase(Entry.MsgStrSimple)) > 0 then Exit(True);

  // Check context
  if Grid.Columns[COLUMN_CONTEXT].Visible and (Pos(LowerFilter, LowerCase(Entry.MsgCtxt)) > 0) then Exit(True);

  // Check plural
  if Grid.Columns[COLUMN_PLURAL].Visible and (Pos(LowerFilter, LowerCase(Entry.MsgIdPlural)) > 0) then Exit(True);

  // Check reference
  if Grid.Columns[COLUMN_REFERENCE].Visible and (Pos(LowerFilter, LowerCase(Entry.Reference)) > 0) then Exit(True);

  // Check previous text
  PrevStrings := Entry.GetCommentsOfType(poctPrevious);
  try
    Result := Pos(LowerFilter, LowerCase(PrevStrings.Text)) > 0;
  finally
    PrevStrings.Free;
  end;
end;

function TformPoBatch.GetEntiryIndex(aRow: integer = -1): integer;
var
  Row: integer;
begin
  // Determine row to save
  if aRow = -1 then
    Row := Grid.Row
  else
    Row := aRow;

  // Validate that the row is a data row
  if (Row < Grid.FixedRows) or (Row >= Grid.RowCount) then Exit(-1);

  // Column 0 holds the permanent entry index
  Result := StrToIntDef(Grid.Cells[0, Row], -1);
  if (Result < 1) or (Result >= FPoFile.Entries.Count) then Exit(-1);
end;

function TformPoBatch.GetParameterValue(AName: string; out ResultOk: boolean): string;
var
  Value: string;
  SavedCursor: TCursor;
begin
  Result := string.Empty;
  ResultOk := True;

  // Check if application or form is destroying
  if Application.Terminated or (Self = nil) or (Translate.UserParameters = nil) then
    Exit;

  Value := Translate.UserParameters.Values[AName];

  if Value = string.Empty then
  begin
    SavedCursor := Screen.Cursor;
    Screen.Cursor := crDefault;
    try
      if not TDialogUtils.InputQueryLite(rrequiredparamtitle, Format(rrequiredparamprompt, [AName]), Value) then
      begin
        ResultOk := False;
        Exit;
      end;

      // Double check after modal dialog closed
      if Application.Terminated or (Self = nil) or (Translate.UserParameters = nil) then
      begin
        ResultOk := False;
        Exit;
      end;

      Value := Trim(Value);
      if Value <> string.Empty then
        Translate.UserParameters.Values[AName] := Value;
    finally
      // Restore cursor only if Screen object is still valid
      if not Application.Terminated then
        Screen.Cursor := SavedCursor;
    end;
  end;

  Result := Value;
end;

function TformPoBatch.DetectLanguage(const AFileName: string): string;
var
  HeaderLang: string;
  BaseName: string;
  Ext: string;
  Parts: TStringArray;
  LangCode: string;
begin
  Result := '';

  // Prefer the language from the PO header
  HeaderLang := Trim(FPoFile.HeaderValue['Language']);
  if HeaderLang <> '' then
    Exit(HeaderLang);

  // Fall back to the file name, e.g. "file.en.po" or "app.ru_RU.po"
  BaseName := ExtractFileName(AFileName);
  Ext := ExtractFileExt(BaseName);
  if not SameText(Ext, '.po') then
    Exit;

  BaseName := ChangeFileExt(BaseName, '');
  LangCode := '';
  Parts := BaseName.Split('.');
  if Length(Parts) > 1 then
    LangCode := Trim(Parts[High(Parts)]);

  // Sanity check: the candidate must differ from the base name (i.e. the file had a dot)
  if (LangCode <> '') and (LangCode <> BaseName) then
    Result := LangCode;
end;

procedure TformPoBatch.ApplyFont(const AFont: TFont);
begin
  Grid.EditorMode := False;

  // Apply the configured font to the main form and all text controls
  Font.Assign(AFont);

  // Row heights depend on the font metrics, so recalculate every row
  Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight,
    iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor);

  UpdateInterface;
end;

procedure TformPoBatch.ConfigureTM(const ASourceLang, ATargetLang: string);
begin
  if not Assigned(FTM) then
    Exit;
  if (ASourceLang = '') or (ATargetLang = '') then
    Exit;

  // Skip when the pair is already active
  if SameText(FTM.SourceLang, ASourceLang) and SameText(FTM.TargetLang, ATargetLang) then
    Exit;

  // Persist any pending changes before switching to another language pair
  if FTM.Dirty then
  begin
    try
      FTM.Save;
    except
      ; // Ignore save errors, the pending data stays in memory
    end;
  end;

  FTM.SourceLang := ASourceLang;
  FTM.TargetLang := ATargetLang;
  try
    FTM.Load;
  except
    ; // Ignore load errors, memory starts empty
  end;
end;

procedure TformPoBatch.RememberCurrentFileIntoMemory;
var
  I: integer;
  Entry: TPOEntry;
  FileSrc, FileTgt: string;
  Added: integer;
begin
  if not Assigned(FTM) then
    Exit;
  if FTM.Directory = '' then
    Exit;
  if not FTM.Enabled or not FTMAutoPopulateOnSave then
    Exit;

  // Determine the language pair from the current document
  FileSrc := Trim(FPoFile.HeaderValue['X-Source-Language']);
  if FileSrc = '' then
    FileSrc := 'en';
  FileTgt := Trim(FPoFile.HeaderValue['Language']);
  if FileTgt = '' then
    Exit;

  ConfigureTM(FileSrc, FileTgt);

  // Walk the in-memory model directly; no need to re-read from disk
  Added := 0;
  for I := 0 to FPoFile.Entries.Count - 1 do
  begin
    Entry := FPoFile.Entries[I];
    if Entry.MsgId = '' then
      Continue;  // header
    if Entry.Obsolete then
      Continue;
    if Entry.IsPlural then
      Continue;  // plural storage is not supported
    if Entry.IsFuzzy then
      Continue;  // unvalidated fuzzy translations are not stored
    if Trim(Entry.MsgStrSimple) = '' then
      Continue;  // untranslated
    if FTM.Store(Entry.MsgCtxt, Entry.MsgId, Entry.MsgStrSimple, Entry.Reference) then
      Inc(Added);
  end;

  if Added > 0 then
  begin
    try
      FTM.Save;
    except
      ; // Ignore save errors
    end;
  end;
end;

function TformPoBatch.GetTMEnabled: boolean;
begin
  Result := Assigned(FTM) and FTM.Enabled;
end;

procedure TformPoBatch.SetTMEnabled(Value: boolean);
begin
  if Assigned(FTM) then
    FTM.Enabled := Value;
end;

procedure TformPoBatch.ReloadTM;
begin
  if not Assigned(FTM) then
    Exit;
  // Persist pending changes before reloading so they are not lost
  if FTM.Dirty then
  begin
    try
      FTM.Save;
    except
      ; // Ignore save errors
    end;
  end;
  try
    FTM.Load;
  except
    ; // Ignore load errors
  end;
end;

procedure TformPoBatch.BeginBatch;
begin
  // Fresh batch state; the flag survives after EndBatch for the caller to read
  FBatchRunning := True;
  FCancelRequested := False;
end;

procedure TformPoBatch.EndBatch;
begin
  FBatchRunning := False;
end;

{%EndRegion}

{%Region -fold Fill / Save Grids}

procedure TformPoBatch.FillGrid;
var
  i, RowIndex: integer;
  Entry: TPOEntry;
  SavedEntryIndex: integer;    // permanent entry index before refill
  TargetRow: integer;          // row to select after refill
  State: TGridScrollState;
begin
  if not Assigned(FPoFile) then
  begin
    Grid.RowCount := Grid.FixedRows;
    UpdateStatusBar;
    Exit;
  end;

  // Fill main translation grid
  State := Grid.SaveScrollState;
  Grid.BeginUpdate;
  FUpdatingGrid := True;
  try
    // Remember permanent index of the currently selected entry
    SavedEntryIndex := -1;
    if (Grid.Row >= Grid.FixedRows) and (Grid.Row < Grid.RowCount) then
      SavedEntryIndex := StrToIntDef(Grid.Cells[0, Grid.Row], -1);

    // Reset rows, keep only fixed header row
    RowIndex := Grid.FixedRows;
    Grid.RowCount := RowIndex;

    for i := 0 to FPoFile.Entries.Count - 1 do
    begin
      Entry := FPoFile.Entries[i];
      if Entry.MsgId = string.Empty then Continue;  // skip header entry

      // Apply filter if one is set
      if (Filter.Text <> string.Empty) and not EntryMatchesFilter(Entry, Filter.Text) then
        Continue;

      Grid.RowCount := Grid.RowCount + 1;

      // Column 0: permanent index of the entry in the PO list
      Grid.Cells[0, RowIndex] := IntToStr(i);

      // Column 1: valid calculate
      Grid.Cells[CELL_VALID, RowIndex] := IfThen(Entry.IsValid, '1', '0');

      // Column 2: original text (msgid)
      Grid.Cells[CELL_TEXT, RowIndex] := Entry.MsgId;

      // Column 3: translation (msgstr)
      Grid.Cells[CELL_TRANSLATION, RowIndex] := Entry.MsgStrSimple;

      // Column 4: reference (#:)
      Grid.Cells[CELL_REFERENCE, RowIndex] := Entry.Reference;

      // Column 5: context (msgctxt)
      Grid.Cells[CELL_CONTEXT, RowIndex] := Entry.MsgCtxt;

      // Column 6: plural (msgidplural)
      Grid.Cells[CELL_PLURAL, RowIndex] := Entry.MsgIdPlural;

      // Column 7: fuzzy flag (1 if fuzzy, 0 otherwise)
      Grid.Cells[CELL_FUZZY, RowIndex] := IfThen(Entry.IsFuzzy, '1', '0');

      Inc(RowIndex);
    end;

    // Re-apply active column sort if any
    Grid.ApplySort(FSortColumn, FSortOrder);

    Grid.UpdateRowHeights(FWordWrap, FMaxRowHeight, iif(Grid.EditorMode, FRichEditor.Lines.Text, ''), FRichEditor.ZoomFactor);

    // Restore selection to the previously saved entry index, if possible
    TargetRow := Grid.FixedRows;  // fallback to first data row
    if (SavedEntryIndex >= 0) and (Grid.RowCount > Grid.FixedRows) then
    begin
      for i := Grid.FixedRows to Grid.RowCount - 1 do
        if StrToIntDef(Grid.Cells[0, i], -1) = SavedEntryIndex then
        begin
          TargetRow := i;
          Break;
        end;
      // If not found, stay on the first data row
    end;

    // Set the row only if data rows exist
    if Grid.RowCount > Grid.FixedRows then
    begin
      if TargetRow >= Grid.RowCount then
        TargetRow := Grid.RowCount - 1;
      Grid.Row := TargetRow;
    end;
  finally
    Grid.EndUpdate;
    Grid.RestoreScrollState(State);
    FUpdatingGrid := False;
  end;

  UpdateStatusBar;
end;

procedure TformPoBatch.SaveRow(aRow: integer);
var
  Row: integer;
  EntryIndex: integer;
  Entry: TPOEntry;
begin
  if not Assigned(FPoFile) then Exit;

  if aRow = -1 then
    Row := Grid.Row
  else
    Row := aRow;

  EntryIndex := GetEntiryIndex(aRow);
  if EntryIndex < 0 then Exit;

  Entry := FPoFile.Entries[EntryIndex];

  // Update msgid (empty becomes UNDEFINED)
  if Trim(Grid.Cells[CELL_TEXT, Row]) = string.Empty then
    Entry.MsgId := UNDEFINED
  else
    Entry.MsgId := Grid.Cells[CELL_TEXT, Row];

  // Update translation
  Entry.MsgStrSimple := Grid.Cells[CELL_TRANSLATION, Row];

  // Update reference
  Entry.Reference := Grid.Cells[CELL_REFERENCE, Row];

  // Update context
  Entry.MsgCtxt := Grid.Cells[CELL_CONTEXT, Row];

  // Update plural
  Entry.MsgIdPlural := Grid.Cells[CELL_PLURAL, Row];

  // Update fuzzy flag
  Entry.IsFuzzy := (Grid.Cells[CELL_FUZZY, Row] = '1');
end;

procedure TformPoBatch.SaveGrid;
var
  i: integer;
begin
  if not Assigned(FPoFile) then Exit;

  Grid.EditorMode := False;

  // Save all data rows using the common SaveRow method
  for i := Grid.FixedRows to Grid.RowCount - 1 do
    SaveRow(i);

  // Only pull data from the auxiliary grids when the translate panel is
  // visible, otherwise they hold stale values from another row and would
  // overwrite the current entry's msgstr and reference comments
  if Pages.Visible then
  begin
    if GridPlural.Visible then
      SaveGridPlural;
    SaveGridComments;
  end;
end;

procedure TformPoBatch.FillGridHeaders;
var
  Headers: TStrings;
  Key, Value: string;
  i, p: integer;
begin
  if not Assigned(FPoFile) then
  begin
    GridHeaders.RowCount := GridHeaders.FixedRows;
    Exit;
  end;

  // Fill the headers grid
  GridHeaders.BeginUpdate;
  GridHeaders.OnColRowInserted := nil;
  try
    Headers := FPoFile.Headers;
    try
      GridHeaders.RowCount := GridHeaders.FixedRows + Headers.Count;
      for i := 0 to Headers.Count - 1 do
      begin
        // Parse "Key=Value" line
        p := Pos('=', Headers[i]);
        if p > 0 then
        begin
          Key := Copy(Headers[i], 1, p - 1);
          Value := Copy(Headers[i], p + 1, MaxInt);
        end
        else
        begin
          Key := Headers[i];
          Value := string.Empty;
        end;
        // Column 0 is fixed, store key and value in columns 1 and 2
        GridHeaders.Cells[1, GridHeaders.FixedRows + i] := Key;
        GridHeaders.Cells[2, GridHeaders.FixedRows + i] := Value;
      end;
    finally
      Headers.Free;
    end;
  finally
    GridHeaders.OnColRowInserted := @GridUniversalColRowInserted;
    GridHeaders.EndUpdate;
  end;
end;

procedure TformPoBatch.SaveGridHeaders;
var
  Headers: TStringList;
  i: integer;
begin
  if not Assigned(FPoFile) then Exit;

  GridHeaders.EditorMode := False;

  // Save headers from GridHeaders
  Headers := TStringList.Create;
  try
    for i := GridHeaders.FixedRows to GridHeaders.RowCount - 1 do
    begin
      // Skip completely empty rows
      if (Trim(GridHeaders.Cells[1, i]) = string.Empty) and (Trim(GridHeaders.Cells[2, i]) = string.Empty) then
        Continue;
      Headers.Add(GridHeaders.Cells[1, i] + '=' + GridHeaders.Cells[2, i]);
    end;
    FPoFile.Headers := Headers;
  finally
    Headers.Free;
  end;
end;

procedure TformPoBatch.FillGridPlural(aRow: integer = -1);
var
  EntryIndex: integer;
  i: integer;
begin
  GridPlural.RowCount := GridPlural.FixedRows;
  if not Assigned(FPoFile) then Exit;

  EntryIndex := GetEntiryIndex(aRow);
  if EntryIndex < 0 then Exit;

  // Fill the headers grid
  GridPlural.BeginUpdate;
  GridPlural.OnColRowInserted := nil;
  try
    GridPlural.RowCount := GridPlural.FixedRows + Max(FPoFile.Entries[EntryIndex].MsgStrCount, FPoFile.PluralFormsCount);
    for i := 0 to FPoFile.Entries[EntryIndex].MsgStrCount - 1 do
      GridPlural.Cells[1, GridPlural.FixedRows + i] := FPoFile.Entries[EntryIndex].MsgStr[i];
  finally
    GridPlural.OnColRowInserted := @GridUniversalColRowInserted;
    GridPlural.EndUpdate;
  end;
end;

procedure TformPoBatch.SaveGridPlural(aRow: integer = -1);
var
  EntryIndex, Row, i, Count: integer;
  Entry: TPOEntry;
  NewList: TStringList;
begin
  if not Assigned(FPoFile) then
    Exit;

  GridPlural.EditorMode := False;

  if aRow = -1 then
    Row := Grid.Row
  else
    Row := aRow;

  EntryIndex := GetEntiryIndex(Row);
  if EntryIndex < 0 then
    Exit;

  Entry := FPoFile.Entries[EntryIndex];
  Count := GridPlural.RowCount - GridPlural.FixedRows;

  // Build a temporary list from grid cells
  NewList := TStringList.Create;
  try
    for i := 0 to Count - 1 do
      NewList.Add(GridPlural.Cells[1, GridPlural.FixedRows + i]);

    // Replace all msgstr forms in one go via the TStrings property
    Entry.MsgStrList := NewList;

    if (NewList.Count > 0) and (Row >= Grid.FixedRows) then
      Grid.Cells[CELL_TRANSLATION, Row] := NewList[0];
  finally
    NewList.Free;
  end;
end;

procedure TformPoBatch.FillGridComments(aRow: integer);
var
  EntryIndex: integer;
  Comments: TStrings;
  Key, Value: string;
  i, p: integer;
begin
  GridComments.RowCount := GridComments.FixedRows;
  if not Assigned(FPoFile) then Exit;

  EntryIndex := GetEntiryIndex(aRow);
  if EntryIndex < 0 then Exit;

  // Fill the headers grid
  GridComments.BeginUpdate;
  GridComments.OnColRowInserted := nil;
  try
    Comments := FPoFile.Entries[EntryIndex].CommentsStr;
    try
      GridComments.RowCount := GridComments.FixedRows + Comments.Count;
      for i := 0 to Comments.Count - 1 do
      begin
        // Parse "Key=Value" line
        p := Pos('=', Comments[i]);
        if p > 0 then
        begin
          Key := Copy(Comments[i], 1, p - 1);
          Value := Copy(Comments[i], p + 1, MaxInt);
        end
        else
        begin
          Key := Comments[i];
          Value := string.Empty;
        end;
        // Column 0 is fixed, store key and value in columns 1 and 2
        GridComments.Cells[1, GridComments.FixedRows + i] := Key;
        GridComments.Cells[2, GridComments.FixedRows + i] := Value;
      end;
    finally
      Comments.Free;
    end;
  finally
    GridComments.OnColRowInserted := @GridUniversalColRowInserted;
    GridComments.EndUpdate;
  end;
end;

procedure TformPoBatch.SaveGridComments(aRow: integer = -1);
var
  EntryIndex, i, Row: integer;
  Comments: TStringList;
begin
  if not Assigned(FPoFile) then Exit;
  if Grid.RowCount <= Grid.FixedRows then Exit;

  GridComments.EditorMode := False;

  if aRow = -1 then
    Row := Grid.Row
  else
    Row := aRow;

  EntryIndex := GetEntiryIndex(Row);
  if EntryIndex < 0 then
    Exit;

  // Save headers from GridHeaders
  Comments := TStringList.Create;
  try
    for i := GridComments.FixedRows to GridComments.RowCount - 1 do
    begin
      // Skip completely empty rows
      if (Trim(GridComments.Cells[1, i]) = string.Empty) or (Trim(GridComments.Cells[2, i]) = string.Empty) then
        Continue;
      Comments.Add(GridComments.Cells[1, i] + '=' + GridComments.Cells[2, i]);
    end;
    FPoFile.Entries[EntryIndex].CommentsStr := Comments;
  finally
    Comments.Free;
  end;
end;

function TformPoBatch.GetHeaderPickList(const AHeaderName: string; AList: TStrings): boolean;
var
  E: TPOContentTransferEncoding;
  C: TPOCharset;
begin
  Result := True;
  AList.Clear;

  // Language is a dynamic list, so it is handled by the caller
  if SameText(AHeaderName, 'MIME-Version') then
    AList.Add('1.0')
  else if SameText(AHeaderName, 'Content-Transfer-Encoding') then
  begin
    for E := Low(TPOContentTransferEncoding) to High(TPOContentTransferEncoding) do
      AList.Add(ContentTransferEncodingNames[E]);
  end
  else if SameText(AHeaderName, 'Content-Type') then
  begin
    for C := Low(TPOCharset) to High(TPOCharset) do
      AList.Add(ContentTypeValues[C]);
  end
  else
    Result := False;
end;

{%EndRegion}

{%Region -fold QACheckOptions}

procedure TformPoBatch.SetDefaultQACheckOptions;
begin
  FPoFile.QACheckOptions := DefaultQACheckOptions;
end;

procedure TformPoBatch.LoadQACheckOptionsForLanguage(const ALang: string);
var
  Obj: TObject = nil;
  LangKey: string;
begin
  // Language-less files share one common settings bucket under the '*' key
  if ALang = string.Empty then
    LangKey := LANG_KEY_NONE
  else
    LangKey := ALang;

  if Assigned(FQACheckOptionsByLang) and FQACheckOptionsByLang.TryGetValue(LangKey, Obj) and (Obj is TQACheckOptionsHolder) then
    FPoFile.QACheckOptions := TQACheckOptionsHolder(Obj).Options
  else
    SetDefaultQACheckOptions;
end;

procedure TformPoBatch.SaveCurrentQACheckOptions;
var
  LangKey: string;
begin
  if not Assigned(FQACheckOptionsByLang) then
    Exit;

  // Language-less files share one common settings bucket under the '*' key
  if FLanguage = string.Empty then
    LangKey := LANG_KEY_NONE
  else
    LangKey := FLanguage;

  // Keep the map clean: if options match the defaults, no entry is needed
  if QACheckOptionsEqual(FPoFile.QACheckOptions, DefaultQACheckOptions) then
    FQACheckOptionsByLang.Remove(LangKey)
  else
    FQACheckOptionsByLang[LangKey] := TQACheckOptionsHolder.Create(FPoFile.QACheckOptions);
end;

procedure TformPoBatch.ApplyQACheckOptionsToMenu;
var
  Opt: TQACheckOptions;
  LangSuffix: string;
begin
  Opt := FPoFile.QACheckOptions;
  ACheckPlaceholderMissing.Checked := Opt.PlaceholderMissing;
  ACheckPlaceholderExtra.Checked := Opt.PlaceholderExtra;
  ACheckPluralCount.Checked := Opt.PluralCount;
  ACheckCaseFirstChar.Checked := Opt.CaseFirstChar;
  ACheckCaseAllUpper.Checked := Opt.CaseAllUpper;
  ACheckSpaceLeading.Checked := Opt.SpaceLeading;
  ACheckSpaceTrailing.Checked := Opt.SpaceTrailing;
  ACheckSpaceDouble.Checked := Opt.SpaceDouble;
  ACheckSpaceBeforePunct.Checked := Opt.SpaceBeforePunct;
  ACheckSpaceAfterPunct.Checked := Opt.SpaceAfterPunct;
  ACheckPunctEnd.Checked := Opt.PunctEnd;
  ACheckPunctBracket.Checked := Opt.PunctBracket;
  ACheckNewlines.Checked := Opt.Newlines;

  // Show the language code in the menu caption, or a neutral label when
  // the current document has no language code
  if FLanguage <> string.Empty then
    LangSuffix := Format(' (%s)', [FLanguage])
  else
    LangSuffix := ' (-)';
  MenuFormatQAChecks.Caption := rqacheckscaption + LangSuffix;

  // The submenu with individual toggles is only usable when the master
  // switch is on
  MenuFormatQAChecks.Enabled := ACheckEnabled.Checked;
end;

procedure TformPoBatch.RecheckAllQA;
var
  Row: integer;
  Entry: TPOEntry;
begin
  if not Assigned(FPoFile) then
    Exit;
  SaveGrid;
  FPoFile.CheckAllQA;

  // Update only the valid flag in place so that sorting and selection stay
  // untouched; rebuilding the grid would re-sort and could reorder rows
  for Row := Grid.FixedRows to Grid.RowCount - 1 do
  begin
    Entry := RowEntry(Row);
    if Assigned(Entry) then
      Grid.Cells[CELL_VALID, Row] := IfThen(Entry.IsValid, '1', '0');
  end;

  Grid.Invalidate;
  UpdateTranslatePanel;
end;

{%EndRegion}

end.
