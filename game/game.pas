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

unit game;

{$mode ObjFPC}{$H+}

interface

uses
 Classes, SysUtils, Forms, Controls, StdCtrls;

type

 { TfraGame }
 TfraGame = class(TFrame)

  Label1: TLabel;

 private

 public

  bPaused: Boolean;

  constructor Create(TheOwner: TComponent); override;

  procedure Pause(bPause: Boolean);

end;

implementation

{$R *.lfm}

{ TfraGame }

constructor TfraGame.Create(TheOwner: TComponent);

begin

 inherited Create(TheOwner);

 bPaused := True;

end;

procedure TfraGame.Pause(bPause: Boolean);

begin

 bPaused := bPause;

end;

end.
