function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   sharedContent.makeWater(145,water);
   sharedContent.addOxygenBubble(1155,962);
   sharedContent.addOxygenBubble(1402,750);
   sharedContent.addOxygenStream(157,1051,3,-6);
   sharedContent.addOxygenStream(1856,1118,-3,-6);
   cuda1.leftLimit = 259;
   cuda1.rightLimit = 850;
   cuda1.speedX = 5;
   cuda2.leftLimit = 187;
   cuda2.rightLimit = 1578;
   cuda2.speedX = 5;
}
function init2()
{
}
function cudaSwim()
{
   if(this._xscale == 100)
   {
      if(this._x > this.leftLimit)
      {
         this._x -= this.speedX;
      }
      else
      {
         this._xscale = -100;
      }
   }
   else if(this._x < this.rightLimit)
   {
      this._x += this.speedX;
   }
   else
   {
      this._xscale = 100;
   }
   if(this.speedX > 5)
   {
      this.speedX = this.speedX - 1;
   }
   if(!char.hurting)
   {
      if(Math.abs(this._y - char._y) < 150 && Math.abs(this._x - char._x) < 600)
      {
         this.gotoAndPlay("biteStart");
         this.onEnterFrame = cudaAttack;
      }
   }
}
function cudaAttack()
{
   if(this._xscale == 100)
   {
      if(this._x > this.leftLimit)
      {
         this._x -= this.speedX;
      }
      else
      {
         this._xscale = -100;
      }
   }
   else if(this._x < this.rightLimit)
   {
      this._x += this.speedX;
   }
   else
   {
      this._xscale = 100;
   }
   if(this.speedX < maxSpeed)
   {
      this.speedX = this.speedX + 1;
   }
   if(char.hit.hitTest(this.hit))
   {
      if(!char.hurting)
      {
         char.airControl = false;
         char.mouseFollow = false;
         _root.showSound("chomp",char._x,char._y,4);
         char.ground = baseGround;
         char.currentHit = null;
         char.jumping = true;
         char.charState = "jump";
         char.avatar.gotoAndPlay("hurt");
         char.spin = -12;
         char.vSpeed = -20;
         char.speed = 20;
         char.hurting = true;
         this.head.gotoAndPlay("idle");
         this.gotoAndPlay("biteEnd");
         this.onEnterFrame = cudaSwim;
      }
   }
}
baseGround = 1355;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Engine Room S5";
roomNo = 580;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
var maxSpeed = 15;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
cuda1.onEnterFrame = cudaSwim;
cuda2.onEnterFrame = cudaSwim;
