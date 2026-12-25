function init()
{
}
function init2()
{
   addCart();
}
function addCart()
{
   cart = Cart.duplicateMovieClip("cart" + getNextHighestDepth(), getNextHighestDepth());
   mp = MP.duplicateMovieClip("mp" + getNextHighestDepth(), getNextHighestDepth());
   cart.mp = mp;
   cart._x = p0._x;
   cart._y = p0._y;
   cartMask = CartMask.duplicateMovieClip("cartMask" + getNextHighestDepth(), getNextHighestDepth());
   cart.setMask(cartMask);
   cart.cartMask = cartMask;
   cart.onEnterFrame = function()
   {
      this.movement();
   };
   p0._y = p0.startY;
   p0._rotation = 0;
   p0.cart = cart;
   p0.onEnterFrame = function()
   {
      if(this._rotation > 10)
      {
         this.cart.id = "hit";
         this._y += 3;
         if(this._y > this.startY)
         {
            delete this.onEnterFrame;
            if(!exiting)
            {
               addCart();
            }
         }
      }
      else if(this._y < p1._y)
      {
         this._y -= 0.4;
         this._rotation += 0.2;
      }
      else
      {
         this._y -= 3;
      }
      elevator._y = this._y;
      elevator._rotation = this._rotation;
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 7821111, 2891798, "open", "scuba", "beardShort1", "miner2", "bald", "miner2", "miner2", 1, 1, 1, "miner2");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2350;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3836;
upLimit = 0;
downLimit = 2408;
roomName = "Diamond Mine 2";
roomNo = 113;
hasItems = false;
goingDown = false;
cartMask = CartMask.duplicateMovieClip("cartMask" + getNextHighestDepth(), getNextHighestDepth());
elevator.setMask(cartMask);
p0.startY = p0._y;
entranceHit.onEnterFrame = function()
{
   if(this.hitTest(char.hit))
   {
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      exiting = true;
      cart.id = null;
      entranceMask = CartMask.duplicateMovieClip("cartMask" + getNextHighestDepth(), getNextHighestDepth());
      char.setMask(entranceMask);
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 90)
         {
            delete this.onEnterFrame;
            char.exitRoom(shaftExit);
         }
      };
   }
};
shaftExit.hitArea = shaftHit;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 1;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
