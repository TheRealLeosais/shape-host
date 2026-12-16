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
 Classes, SysUtils, Forms, Controls, LCLType, ExtCtrls;

type

 { TfraGame }
 TfraGame = class(TFrame)

  Shape: TShape;
  shpFloor: TShape;

  tmrJump: TTimer;

  procedure tmrJumpTimer(Sender: TObject);

 private

  fCrouching: Boolean;
  fGrounded: Boolean;

  fJump: Integer;

 public

  fPaused: Boolean;

  constructor Create(TheOwner: TComponent); override;

  procedure HandleKeyDown(var Key: Word; Shift: TShiftState);
  procedure HandleKeyPress(var Key: Word);
  procedure HandleKeyUp(var Key: Word; Shift: TShiftState);
  procedure Pause(bPause: Boolean);

end;

const
 BaseSpeed = 24;
 CrouchSpeed = 12;
 FallSpeed = 24;
 JumpHeight = 150;

implementation

{$R *.lfm}

{ TfraGame }

procedure TfraGame.tmrJumpTimer(Sender: TObject);

var
 I: Integer;
 iBottom: Integer;
 ctrlPlatform: TControl;

begin

 INC(fJump);

 CASE fJump OF

  1:
   begin

    fGrounded := False;

    Shape.Top := Shape.Top - (JumpHeight DIV 2);

   end;

  2:
   begin

    Shape.Top := Shape.Top - (JumpHeight DIV 2);

   end;

  3..5:
   begin

    Exit;

   end;

  else
   begin

    iBottom := Shape.Top + Shape.Height + FallSpeed;

    ctrlPlatform := NIL;

    for I := 0 to ControlCount - 1 do
     begin

      if Controls[I].Tag <> 1 then
       begin

        Continue;

       end;

      if (Shape.Left < Controls[I].Left + Controls[I].Width) AND
       (Shape.Left + Shape.Width > Controls[I].Left) AND
       (Shape.Top + Shape.Height <= Controls[I].Top) AND
       (iBottom >= Controls[I].Top) then
       begin

        if (ctrlPlatform = NIL) OR (Controls[I].Top < ctrlPlatform.Top) then
         begin

          ctrlPlatform := Controls[I];

         end;

       end;

     end;

    if ctrlPlatform <> NIL then
     begin

      Shape.Top := ctrlPlatform.Top - Shape.Height;
      fGrounded := True;
      fJump := 0;
      tmrJump.Enabled := False;

     end
      else
       begin

        Shape.Top := Shape.Top + FallSpeed;

       end;

   end;

 END;

end;

constructor TfraGame.Create(TheOwner: TComponent);

begin

 inherited Create(TheOwner);

 fCrouching := False;
 fGrounded := True;
 fPaused := True;

 fJump := 0;

end;

procedure TfraGame.HandleKeyDown(var Key: Word; Shift: TShiftState);

begin

 CASE Key OF

  Ord('A'), Ord('a'), VK_LEFT:
   begin

    CASE fCrouching OF

     False:
      begin

       Shape.Left := Shape.Left - BaseSpeed;

      end;

     True:
      begin

       Shape.Left := Shape.Left - CrouchSpeed;

      end;

    END;

   end;

  Ord('D'), Ord('d'), VK_RIGHT:
   begin

    CASE fCrouching OF

     False:
      begin

       Shape.Left := Shape.Left + BaseSpeed;

      end;

     True:
      begin

       Shape.Left := Shape.Left + CrouchSpeed;

      end;

    END;

   end;

  Ord('S'), Ord('s'), VK_DOWN:
   begin

    if fCrouching = True then
     begin

      Exit;

     end;

    fCrouching := True;

    Shape.Height := Shape.Height DIV 2;
    Shape.Top := Shape.Top + Shape.Height;

   end;

  else
   begin

    Exit;

   end;

 END;

end;

procedure TfraGame.HandleKeyPress(var Key: Word);

begin

 CASE Key OF

  Ord('W'), Ord('w'), VK_UP, VK_SPACE:
   begin

    tmrJump.Enabled := True;

   end;

 END;

end;

procedure TfraGame.HandleKeyUp(var Key: Word; Shift: TShiftState);

begin

 CASE Key OF

  Ord('S'), Ord('s'), VK_DOWN:
   begin

    if fCrouching = False then
     begin

      Exit;

     end;

    fCrouching := False;

    Shape.Top := Shape.Top - Shape.Height;
    Shape.Height := 75;

   end;

 END;

end;

procedure TfraGame.Pause(bPause: Boolean);

begin

 fPaused := bPause;

end;

end.
