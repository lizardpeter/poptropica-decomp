function update()
{
   delX = _parent._xmouse - this._x;
   delY = _parent._ymouse - this._y;
   velX = delX / 12;
   velY = delY / 12;
   this._x += velX;
   this._y += velY;
   del = (- delX) / 4 + delY;
   if(del < - maxDel)
   {
      del = - maxDel;
   }
   else if(del > maxDel)
   {
      del = maxDel;
   }
   this._rotation = del / 4;
   char._rotation = head._rotation = frontLeg._rotation = frontLeg.foot._rotation = backLeg._rotation = - this._rotation;
   frontLeg2._rotation = frontLeg2.foot._rotation = backLeg2._rotation = (- this._rotation) * 1.5 + 15;
   this.lance._rotation = - this._rotation;
}
function destruct()
{
   this.vy = 0;
   this.vx = 5;
   this.onEnterFrame = doFall;
}
function doFall()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += 0.5;
   this._rotation = 57.29577951308232 * Math.atan2(this.vy,this.vx) / 1.5;
   char._rotation = frontLeg._rotation = frontLeg.foot._rotation = backLeg._rotation = - this._rotation;
   frontLeg2._rotation = frontLeg2.foot._rotation = backLeg2._rotation = (- this._rotation) * 1.5 + 15;
   if(this._y > 550)
   {
      delete this.onEnterFrame;
      _parent.doDialog();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char._xscale *= -1;
   char.avatar.leg2._visible = char.avatar.foot2._visible = false;
   _parent.nextFrame();
}
velX = 0;
velY = 0;
maxDel = 150;
onEnterFrame = update;
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
