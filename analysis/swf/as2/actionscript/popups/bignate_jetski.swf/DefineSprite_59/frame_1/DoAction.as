function init()
{
   onEnterFrame = function()
   {
      if(this._y > _parent.ground)
      {
         accelY = (_parent.ground - this._y) / 10;
         velY *= dampY;
         if(this._x < 840)
         {
            i = 1;
            while(i <= 2)
            {
               _parent.splash(this._x,this._y);
               i++;
            }
         }
      }
      else
      {
         accelY = 0;
      }
      velX += accelX;
      velY += gravity + accelY;
      velX *= dampX;
      this._x += velX;
      this._y += velY;
      this._rotation = velY - velX;
   };
   char.avatar.gotoAndPlay("ride");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.avatar.leg2._visible = char.avatar.foot2._visible = false;
   _parent.gotoAndStop("start");
}
velX = 0;
velY = 0;
gravity = 1.5;
accelX = 0;
accelY = 0;
dampY = 0.85;
dampX = 0.92;
bouancy = -3;
if(this._name == "jet")
{
   nateChar._visible = false;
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
}
else
{
   char._visible = false;
   jetski.nextFrame();
}
