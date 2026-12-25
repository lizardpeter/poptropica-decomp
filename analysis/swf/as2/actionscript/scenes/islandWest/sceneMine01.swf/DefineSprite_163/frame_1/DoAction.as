function init()
{
   DripSource.MAX_SCALE = 120;
   cart.init(char,cartPlat);
   cart.friction = 0;
   cart.onEnterCart = startCart;
   leftExit.desc = ["RockRidge",4600,680];
   leftExit.angle = 0;
   leftExit.labelText = "EXIT MINE";
   leftExit._alpha = 0;
}
function init2()
{
   this.onEnterFrame = waitShake;
}
function startCart()
{
   cart.friction = 1;
   cart.vx = 1;
   _root.takeClick._visible = true;
   _root.camera.scene.onEnterFrame = function()
   {
      if(char._x > rightLimit)
      {
         delete this.onEnterFrame;
         char.loadScene("MineCart");
      }
   };
}
function waitShake()
{
   if(char._x > 950)
   {
      _root.takeClick._visible = true;
      char.speed = 0;
      char.mouseFollow = false;
      t = 0;
      this.onEnterFrame = rumble;
   }
}
function rumble()
{
   if(++t == 10)
   {
      char.action("grief");
   }
   else if(t >= 93)
   {
      this.onEnterFrame = easeScene;
   }
   var _loc3_;
   if(Math.random() < 0.3)
   {
      _loc3_ = this.attachMovie("Clod","d" + objDepth,objDepth++);
      _loc3_._x = - _root.camera._x + 640 * Math.random();
      _loc3_._y = - _root.camera._y - 20 - 16 * Math.random();
      _loc3_._xscale = 80 + 40 * Math.random();
      _loc3_._yscale = 80 + 40 * Math.random();
      _loc3_._rotation = 360 * Math.random();
      _loc3_.vy = 2;
      _loc3_.onEnterFrame = doFall;
   }
   this._x += -2 + 4 * Math.random();
   this._y += -2 + 4 * Math.random();
}
function easeScene()
{
   _root.takeClick._visible = false;
   this._x += (- this._x) / 4;
   this._y += (- this._y) / 4;
   if(Math.abs(this._x) < 1 && Math.abs(this._y) < 1)
   {
      this._x = this._y = 0;
      delete this.onEnterFrame;
   }
}
function doFall()
{
   this.vy += gravity;
   this.vy *= 0.98;
   this._y += this.vy;
   if(this._y > - _root.camera._y + 480)
   {
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 754;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Rock Ridge Mine1";
roomNo = 403;
var t;
var objDepth = 1;
DripSource.DRIP_SYMBOL = "Drip";
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
