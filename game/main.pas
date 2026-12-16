{

Copyright (C) 2026  Leosais

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <https://www.gnu.org/licenses/>

}

unit main;

{$mode objfpc}{$H+}

interface

uses
 Classes, SysUtils, Forms, Controls, Graphics, Dialogs, game;

type

 TFrameKind = (fkGame);

 { TfrmMain }
 TfrmMain = class(TForm)

  procedure FormCreate(Sender: TObject);
  procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  procedure FormKeyPress(Sender: TObject; var Key: Word);
  procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  procedure FormPaint(Sender: TObject);
  procedure FormShow(Sender: TObject);

 private

  fStarted: Boolean;
  fCurrent: TFrame;

  procedure SwitchFrame(fraKind: TFrameKind);

 public

end;

var
 frmMain: TfrmMain;

implementation

{$R *.lfm}

{ TfrmMain }


procedure TfrmMain.FormCreate(Sender: TObject);

begin

 fStarted := False;
 fCurrent := NIL;

end;

procedure TfrmMain.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);

begin

 if fCurrent IS TfraGame then
  begin

   (fCurrent AS TfraGame).HandleKeyDown(Key, Shift);

  end;

end;

procedure TfrmMain.FormKeyPress(Sender: TObject; var Key: Word);

begin

 if fCurrent IS TfraGame then
  begin

   (fCurrent AS TfraGame).HandleKeyPress(Key);

  end;

end;

procedure TfrmMain.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState
  );

begin

 if fCurrent IS TfraGame then
  begin

   (fCurrent AS TfraGame).HandleKeyUp(Key, Shift);

  end;

end;

procedure TfrmMain.FormPaint(Sender: TObject);

begin

 if fStarted = True then
  begin

   Exit;

  end;

 if fCurrent IS TfraGame then
  begin

   fStarted := True;

   TfraGame(fCurrent).Pause(False);

  end;

end;

procedure TfrmMain.FormShow(Sender: TObject);

begin

 SwitchFrame(fkGame);

end;

procedure TfrmMain.SwitchFrame(fraKind: TFrameKind);

begin

 if fCurrent <> NIL then
  begin

   fCurrent.Visible := False;

   FreeAndNil(fCurrent);

  end;

 CASE fraKind OF

  fkGame:
   begin

    fCurrent := TfraGame.Create(Self);

   end;

  else
   begin

    Exit;

   end;

 END;

 fCurrent.Parent := Self;

 fCurrent.Align := alClient;
 fCurrent.Visible := True;

 fStarted := False;

end;

end.
