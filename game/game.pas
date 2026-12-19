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
 Classes, SysUtils, Forms, Controls, Graphics, LCLType, ExtCtrls;

type

 { TfraGame }
 TfraGame = class(TFrame)

  Shape: TShape;
  shpFloor: TShape;

  tmrCooldown: TTimer;
  tmrFlash: TTimer;
  tmrJump: TTimer;

  procedure tmrCooldownTimer(Sender: TObject);
  procedure tmrFlashTimer(Sender: TObject);
  procedure tmrJumpTimer(Sender: TObject);

 private

  fCrouching: Boolean;
  fGrounded: Boolean;
  fIdle: Boolean;

  fCooldown: Integer;
  fDirection, fDash: Integer;
  fFlash: Integer;
  fJump: Integer;
                                                                                             

  fPreviousCol: TColor;

  function PlatformBelow: TControl;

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
 DashSpeed = 96;
 FallSpeed = 24;
 JumpHeight = 150;

implementation

{$R *.lfm}

{ TfraGame }

procedure TfraGame.tmrJumpTimer(Sender: TObject);

var
 iBottom: Integer;
 ctrlPlatform: TControl;

begin

 if fDash > 0 then
  begin

   Shape.Left := Shape.Left + (fDirection * DashSpeed);

   DEC(fDash);

   if fDash = 0 then
    begin

     fCooldown := 0;

     tmrCooldown.Enabled := True;

    end;

   if fJump = 0 then
    begin

     if fDash = 0 then
      begin

       tmrJump.Enabled := False;

      end;

     Exit;

    end;

  end;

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

    ctrlPlatform := PlatformBelow;

    if (ctrlPlatform <> NIL) AND (iBottom >= ctrlPlatform.Top) then
     begin

      Shape.Top := ctrlPlatform.Top - Shape.Height;
      fGrounded := True;
      fJump := 0;

      if fDash = 0 then
       begin

        tmrJump.Enabled := False;

       end;

     end
      else
       begin

        Shape.Top := Shape.Top + FallSpeed;

       end;

   end;

 END;

end;

procedure TfraGame.tmrCooldownTimer(Sender: TObject);

begin

 INC(fCooldown);

 CASE fCooldown OF

  5:
   begin

    fCooldown := 0;
    tmrCooldown.Enabled := False;

   end;

  else
   begin

    Exit;

   end;

 END;

end;

procedure TfraGame.tmrFlashTimer(Sender: TObject);

begin

 DEC(fFlash);

 if fFlash = 0 then
  begin

   Shape.Brush.Color := fPreviousCol;

   tmrFlash.Enabled := False;

  end;

end;

function TfraGame.PlatformBelow: TControl;

var
 I: Integer;
 ctrlTest: TControl;

begin

 Result := NIL;

 for I := 0 to ControlCount - 1 do
  begin

   if Controls[I].Tag <> 1 then
    begin

     Continue;

    end;

   ctrlTest := Controls[I];

   if (Shape.Left < ctrlTest.Left + ctrlTest.Width) AND
    (Shape.Left + Shape.Width > ctrlTest.Left) AND
    (Shape.Top + Shape.Height <= ctrlTest.Top) AND
    ((Result = NIL) OR (ctrlTest.Top < Result.Top)) then
    begin

     Result := ctrlTest;

    end;

  end;

end;

constructor TfraGame.Create(TheOwner: TComponent);

begin

 inherited Create(TheOwner);

 fCrouching := False;
 fGrounded := True;
 fIdle := True;
 fPaused := True;

 fCooldown := 0;
 fDirection := 0;
 fDash := 0;
 fFlash := 0;
 fJump := 0;

end;

procedure TfraGame.HandleKeyDown(var Key: Word; Shift: TShiftState);

begin

 CASE Key OF

  Ord('A'), Ord('a'), VK_LEFT:
   begin

    fIdle := False;
    fDirection := -1;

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

    fIdle := False;
    fDirection := 1;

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

var
 ctrlPlatform: TControl;

begin

 CASE Key OF

  Ord('W'), Ord('w'), VK_UP, VK_SPACE:
   begin

    tmrJump.Enabled := True;

   end;

  Ord('S'), Ord('s'), VK_DOWN:
   begin

    if fGrounded = True then
     begin

      Exit;

     end;

    ctrlPlatform := PlatformBelow;

    if ctrlPlatform <> NIL then
     begin

      Shape.Top := ctrlPlatform.Top - Shape.Height;
      fGrounded := True;
      fJump := 0;
      tmrJump.Enabled := False;

     end;

   end;

  VK_SHIFT, Ord('E'), Ord('e'):
   begin

    if (fIdle = True) OR (fCrouching = True) OR (fDash > 0) then
     begin

      Exit;

     end;

    if tmrCooldown.Enabled = True then
     begin

      if fFlash = 0 then
       begin

        fPreviousCol := Shape.Brush.Color;
        Shape.Brush.Color := clSilver;
        fFlash := 2;
        tmrFlash.Enabled := True;

       end;

      Exit;

     end;

    fDash := 2;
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

  Ord('A'), Ord('a'), VK_LEFT, Ord('D'), Ord('d'), VK_RIGHT:
   begin

    fIdle := True;

   end;

 END;

end;

procedure TfraGame.Pause(bPause: Boolean);

begin

 fPaused := bPause;

end;

end.
