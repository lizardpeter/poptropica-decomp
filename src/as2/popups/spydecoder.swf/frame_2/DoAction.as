function saveNotes()
{
   trace(clues._currentframe);
   _root.camera.scene.char.avatar.FunBrain_so.data["spyNotes" + clues._currentframe] = clues.fldNotes.text;
}
angle = 0;
tx = dial._x;
ty = dial._y;
grab = false;
turn = false;
dial.onRollOver = _root.useArrow;
dial.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
dial.onPress = function()
{
   grab = true;
   turn = true;
};
dial.onRelease = dial.onReleaseOutside = function()
{
   turn = false;
};
onEnterFrame = function()
{
   if(grab)
   {
      grab = false;
      tx = pt._x = _xmouse;
      ty = pt._y = _ymouse;
      startRadians = Math.atan(dial.inner._ymouse / dial.inner._xmouse);
      if(dial.inner._xmouse >= 0)
      {
         startRadians += 3.141592653589793;
      }
      startAngle = 180 * startRadians / 3.141592653589793;
      dial.inner._rotation = -startAngle;
   }
   if(turn)
   {
      tx = _xmouse;
      ty = _ymouse;
   }
   pt._x += (tx - pt._x) / 8;
   pt._y += (ty - pt._y) / 8;
   delX = pt._x - dial._x;
   delY = pt._y - dial._y;
   radians = Math.atan(delY / delX);
   if(delX >= 0)
   {
      radians += 3.141592653589793;
   }
   angle = 180 * radians / 3.141592653589793;
   if(angle < 0)
   {
      angle += 360;
   }
   dial._rotation = angle;
};
if(_root.clueNum != undefined)
{
   clues.gotoAndStop(_root.clueNum);
   _root.clueNum = 1;
}
clues.overlay._alpha = 0;
clues.btnUp.onRollOver = clues.btnDown.onRollOver = _root.useArrow;
clues.btnUp.onRelease = function()
{
   saveNotes();
   clues.prevFrame();
   clues.paper.gotoAndPlay("up");
   clues.fadeIn(this);
   clues.goingUp = true;
};
clues.btnDown.onRelease = function()
{
   saveNotes();
   clues.nextFrame();
   clues.paper.gotoAndPlay("down");
   clues.fadeIn(this);
   clues.goingUp = false;
};
clues.fldNotes.onChanged = clues.fldNotes.onScroller = function()
{
   if(this.scroll > 1)
   {
      this.lastLength = this.length - 1;
      this.replaceText(this.lastLength, this.length, "");
      this.scroll = 0;
   }
};
btnPrint.onRollOver = _root.useArrow;
btnPrint.onRelease = function()
{
   getURL(_root.getFlashPrefix() + "popups/decoder.pdf", "_blank");
};
