function initText()
{
   if(_root.FunBrain_so.data.rtv_fldWhy)
   {
      front.fldWhy.text = _root.FunBrain_so.data.rtv_fldWhy;
   }
   else
   {
      front.fldWhy.text = "";
   }
   if(_root.avatar.checkItem(152))
   {
      front.fldName.text = _root.FunBrain_so.data.firstName + " " + _root.FunBrain_so.data.lastName;
      back.fldFrom.text = _root.FunBrain_so.data.firstName + " " + _root.FunBrain_so.data.lastName + "\nWayside Town\nPoptropica";
      if(!_root.avatar.checkEvent("rtv_sawAddress"))
      {
         back.fldTo._visible = false;
         back.address.onPress = function()
         {
            talking.showSay("Hmm... I don't know what\naddress to send this to.");
         };
      }
      onEnterFrame = movePencil;
      front.drawLayer.onPress = back.drawLayer.onPress = startDraw;
      front.drawLayer.onRelease = front.drawLayer.onReleaseOutside = back.drawLayer.onRelease = back.drawLayer.onReleaseOutside = stopDraw;
      front.drawLayer.onRollOver = back.drawLayer.onRollOver = hideCursor;
      front.drawLayer.lineStyle(2, 0, 80);
      back.drawLayer.lineStyle(2, 0, 80);
      _root.popupBack.bg.onRollOver = showCursor;
   }
   else
   {
      pencil._visible = pencilShadow._visible = false;
      back.fldFrom._visible = false;
      back.fldTo._visible = false;
      front.fldName._visible = false;
      front.fldWhy._visible = false;
   }
   if(!_root.avatar.checkEvent("rtv_usedStamp"))
   {
      back.stamp._visible = false;
   }
}
function movePencil()
{
   tx = _xmouse;
   ty = _ymouse;
   vx = (tx - pencil._x) / 2;
   vy = (ty - pencil._y) / 2;
   pencil._x += vx;
   pencil._y += vy;
   pencil._rotation = pencil._y / 4 - 60;
   pencilShadow._x = pencil._x;
   pencilShadow._y = pencil._y;
   if(drawing)
   {
      px = pencil._x - curPage._x;
      py = pencil._y - curPage._y;
      curPage.drawLayer.lineTo(px, py);
   }
}
function hideCursor()
{
   _root.pointer._visible = false;
}
function showCursor()
{
   _root.pointer._visible = true;
   _root.useArrow();
}
function startDraw()
{
   curPage = this._parent;
   drawing = true;
   px = pencil._x - curPage._x;
   py = pencil._y - curPage._y;
   this.moveTo(px, py);
}
function stopDraw()
{
   drawing = false;
}
function beginFlip()
{
   this._visible = false;
   if(front._visible)
   {
      front.t = 0;
      back.t = 3.141592653589793;
   }
   else
   {
      back.t = 0;
      front.t = 3.141592653589793;
   }
   front.onEnterFrame = flipPage;
   back.onEnterFrame = flipPage;
}
function flipPage()
{
   this.t += 0.3;
   this._xscale = 100 * Math.cos(this.t);
   if(this._xscale < 0)
   {
      this._visible = false;
   }
   else
   {
      this._visible = true;
   }
   if(this.t > 6.283185307179586)
   {
      delete front.onEnterFrame;
      delete back.onEnterFrame;
      btnFlip._visible = true;
   }
}
function saveNotes()
{
   _root.FunBrain_so.data.rtv_fldWhy = front.fldWhy.text;
}
function sizeField()
{
   saveNotes();
   if(this.scroll > 1)
   {
      this.lastLength = this.length - 1;
      this.replaceText(this.lastLength, this.length, "");
      this.scroll = 0;
   }
}
var curPage = front;
var drawing = false;
tx = _xmouse;
ty = _ymouse;
back._visible = false;
pencilShadow._rotation = 120;
initText();
btnFlip.onRelease = beginFlip;
front.fldWhy.onChanged = front.fldWhy.onScroller = sizeField;
