function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      bgVector.nextFrame();
      bdVector.nextFrame();
      bitmapBackground();
   }
   if(char.avatar.checkEvent("openedSewer"))
   {
      sewerCover._visible = false;
      btnSewer._visible = false;
   }
   else
   {
      btnEnter._visible = false;
      btnSewer.onRollOver = _root.useArrow;
      btnSewer.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnSewer.targetFunction = function()
      {
         char._xscale = - char.charScale;
         if(char.avatar.checkItem(40))
         {
            char.action("crowbar");
         }
         else
         {
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            _root.responding = true;
            _root.showSay(char,"I can\'t pry this open\nwith my bare hands!");
         }
      };
   }
}
function openSewer()
{
   char.avatar.completeEvent("openedSewer");
   btnSewer._visible = false;
   btnEnter._visible = true;
   sewerCover.velY = 0;
   sewerCover.onEnterFrame = function()
   {
      this.velY += gravity;
      this._x += 2;
      this._y += this.velY;
      this._rotation += 2;
      if(this._y > baseGround)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
}
function bitmapBackground()
{
   bgVector._visible = true;
   bdVector._visible = true;
   _root.makeBackground();
   _root.makeBackdrop();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3888;
upLimit = 0;
downLimit = 1780;
roomName = "Carrot Factory";
roomNo = 72;
hasItems = false;
bitmapBackground();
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
