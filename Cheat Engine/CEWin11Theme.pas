unit CEWin11Theme;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, StdCtrls, ExtCtrls,
  ComCtrls, Buttons, Menus;

procedure ApplyWin11DarkTheme(AForm: TCustomForm);

implementation

uses
  BetterControls;

{$ifdef windows}
uses
  Windows;

function DwmSetWindowAttribute(hwnd: HWND; dwAttribute: DWORD;
  pvAttribute: Pointer; cbAttribute: DWORD): HRESULT; stdcall;
  external 'dwmapi.dll';

function SetWindowTheme(hwnd: HWND; pszSubAppName,
  pszSubIdList: PWideChar): HRESULT; stdcall; external 'uxtheme.dll';

const
  DWMWA_USE_IMMERSIVE_DARK_MODE_OLD = 19;
  DWMWA_USE_IMMERSIVE_DARK_MODE = 20;
  DWMWA_WINDOW_CORNER_PREFERENCE = 33;
  DWMWCP_ROUND = 2;
{$endif}

const
  // TColor is stored as BGR; these values render as the listed RGB palette.
  CE_BG       = TColor($00181818);
  CE_SURFACE  = TColor($00202020);
  CE_SURFACE2 = TColor($00292929);
  CE_INPUT    = TColor($001B1B1B);
  CE_BORDER   = TColor($003A3A3A);
  CE_TEXT     = TColor($00FFFFFF);
  CE_MUTED    = TColor($00A8A8A8);
  CE_ACCENT   = TColor($00FFCD60); // RGB #60CDFF

procedure ApplyDarkControl(AControl: TControl);
var
  I: Integer;
  C: TControl;
{$ifdef windows}
  W: HWND;
{$endif}
begin
  if AControl = nil then Exit;

  AControl.Font.Name := 'Segoe UI';
  AControl.Font.Color := CE_TEXT;

  if AControl is TPanel then
  begin
    TPanel(AControl).Color := CE_SURFACE;
    TPanel(AControl).ParentBackground := False;
    TPanel(AControl).BevelOuter := bvNone;
    TPanel(AControl).BorderStyle := bsNone;
  end
  else if AControl is TCustomEdit then
  begin
    TCustomEdit(AControl).Color := CE_INPUT;
    TCustomEdit(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TCustomMemo then
  begin
    TCustomMemo(AControl).Color := CE_INPUT;
    TCustomMemo(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TCustomComboBox then
  begin
    TCustomComboBox(AControl).Color := CE_INPUT;
    TCustomComboBox(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TCustomListView then
  begin
    TCustomListView(AControl).Color := CE_SURFACE;
    TCustomListView(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TCustomTreeView then
  begin
    TCustomTreeView(AControl).Color := CE_SURFACE;
    TCustomTreeView(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TCustomListBox then
  begin
    TCustomListBox(AControl).Color := CE_SURFACE;
    TCustomListBox(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TCustomPageControl then
    AControl.Color := CE_SURFACE
  else if AControl is TGroupBox then
  begin
    TGroupBox(AControl).Color := CE_SURFACE;
    TGroupBox(AControl).Font.Color := CE_TEXT;
  end
  else if AControl is TLabel then
  begin
    TLabel(AControl).Font.Color := CE_TEXT;
    TLabel(AControl).Transparent := True;
  end
  else if AControl is TCheckBox then
    TCheckBox(AControl).Font.Color := CE_TEXT
  else if AControl is TRadioButton then
    TRadioButton(AControl).Font.Color := CE_TEXT
  else if AControl is TButton then
  begin
    TButton(AControl).Font.Color := CE_TEXT;
    TButton(AControl).Color := CE_SURFACE2;
  end
  else if AControl is TSpeedButton then
    TSpeedButton(AControl).Font.Color := CE_TEXT
  else if AControl is TProgressBar then
    AControl.Color := CE_SURFACE;

{$ifdef windows}
  if AControl is TWinControl then
  begin
    W := TWinControl(AControl).Handle;
    if W <> 0 then
    begin
      if AControl is TCustomListView then
        SetWindowTheme(W, 'DarkMode_Explorer', nil)
      else if AControl is TCustomTreeView then
        SetWindowTheme(W, 'DarkMode_Explorer', nil);
    end;
  end;
{$endif}

  if AControl is TWinControl then
    for I := 0 to TWinControl(AControl).ControlCount - 1 do
    begin
      C := TWinControl(AControl).Controls[I];
      ApplyDarkControl(C);
    end;
end;

procedure ApplyWin11DarkTheme(AForm: TCustomForm);
{$ifdef windows}
var
  DarkMode: LongInt;
  Corner: LongInt;
  HR: HRESULT;
{$endif}
begin
  if AForm = nil then Exit;

  AForm.Color := CE_BG;
  AForm.Font.Name := 'Segoe UI';
  AForm.Font.Size := 9;
  AForm.Font.Color := CE_TEXT;

  // Keep CE's existing custom controls in the same palette as standard LCL controls.
  ColorSet.FontColor := CE_TEXT;
  ColorSet.TextBackground := CE_BG;
  ColorSet.EditBackground := CE_INPUT;
  ColorSet.InactiveFontColor := CE_MUTED;
  ColorSet.ButtonFaceColorDefault := CE_SURFACE2;
  ColorSet.ButtonFaceColorHover := TColor($003A3024);
  ColorSet.ButtonFaceColorDown := TColor($004A3828);
  ColorSet.ButtonFaceColorDisabled := CE_SURFACE;
  ColorSet.ButtonBorderColor := CE_BORDER;
  ColorSet.ButtonBorderColorHover := CE_ACCENT;
  ColorSet.ButtonInactiveBorderColor := CE_BORDER;
  ColorSet.CheckboxFillColor := CE_SURFACE2;
  ColorSet.InactiveCheckboxFillColor := CE_SURFACE;
  ColorSet.CheckboxCheckMarkColor := CE_ACCENT;
  ColorSet.InactiveCheckboxCheckMarkColor := CE_MUTED;

  ApplyDarkControl(AForm);

{$ifdef windows}
  if AForm.HandleAllocated then
  begin
    DarkMode := 1;
    Corner := DWMWCP_ROUND;

    HR := DwmSetWindowAttribute(AForm.Handle,
      DWMWA_USE_IMMERSIVE_DARK_MODE, @DarkMode, SizeOf(DarkMode));
    if HR <> S_OK then
      DwmSetWindowAttribute(AForm.Handle,
        DWMWA_USE_IMMERSIVE_DARK_MODE_OLD, @DarkMode, SizeOf(DarkMode));

    DwmSetWindowAttribute(AForm.Handle, DWMWA_WINDOW_CORNER_PREFERENCE,
      @Corner, SizeOf(Corner));
    SetWindowTheme(AForm.Handle, 'DarkMode_Explorer', nil);
  end;
{$endif}
end;

end.
