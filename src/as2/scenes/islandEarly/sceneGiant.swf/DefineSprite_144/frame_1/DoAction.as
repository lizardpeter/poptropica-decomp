function init()
{
   if(char.avatar.checkItem(2))
   {
      haveEgg = true;
   }
   if(char.avatar.checkEvent("returnEgg"))
   {
      club._visible = false;
      clubShadow._visible = false;
      clubHit.id = null;
      clubHit2.id = null;
      delete giant.onPress;
      delete giant.onRollOver;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2064;
upLimit = 0;
downLimit = 700;
roomName = "The Purple Giant";
roomNo = 0;
hasItems = false;
sayBox._visible = false;
onMouseDown = function()
{
   sayBox._visible = false;
   giant._visible = true;
};
giant.onPress = function()
{
   if(haveEgg)
   {
      giant.coordinates.x = giant._x;
      giant.coordinates.y = giant._y;
      localToGlobal(giant.coordinates);
      _root.pickedItem = 2;
      _root.giveTarget = giant;
      _root.popup("givecard.swf");
      this.giveFunction = function()
      {
         club.speed = -0.5;
         club.step = -0.5;
         club.onEnterFrame = function()
         {
            if(Math.abs(this._x - char._x) < 400)
            {
               this.speed += this.step;
               this._y += this.speed;
               clubHit._y += this.speed;
               clubShadow._xscale = clubShadow._yscale += this.speed / 6;
               if(this.speed < -12)
               {
                  this.step *= -1;
               }
               if(this.speed >= 0)
               {
                  delete this.onEnterFrame;
               }
            }
         };
         char.avatar.completeEvent("returnEgg");
         char.avatar.deleteItem(2);
         delete this.onPress;
         delete this.onRollOver;
         sayBox.nextFrame();
         giant._visible = false;
         sayBox._alpha = 0;
         sayBox._visible = true;
         sayBox.onEnterFrame = function()
         {
            this._x = char._x;
            if(this._x < 1000)
            {
               this._x = 1000;
            }
            else if(this._x > 1600)
            {
               this._x = 1600;
            }
            if(this._alpha < 100)
            {
               this._alpha += 10;
            }
         };
      };
   }
   else
   {
      giant._visible = false;
      sayBox._alpha = 0;
      sayBox._visible = true;
      sayBox.onEnterFrame = function()
      {
         this._x = char._x;
         if(this._x < 1000)
         {
            this._x = 1000;
         }
         else if(this._x > 1600)
         {
            this._x = 1600;
         }
         if(this._alpha < 100)
         {
            this._alpha += 10;
         }
      };
   }
};
giant.onRollOver = _root.useArrow;
_root.makeBackground();
_root.makeBackdrop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
};
