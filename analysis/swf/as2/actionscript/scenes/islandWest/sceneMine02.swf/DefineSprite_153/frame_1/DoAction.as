function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed",10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris",11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
   char._xscale = - char.charScale;
   tulipGlow.onEnterFrame = doGlow;
   tulipGlow.t = 0;
   tulip.onRollOver = _root.useArrow;
   tulip.onPress = clickTulip;
   cart.init(char,cartPlat);
   wall.onCartHit = hitWall;
}
function init2()
{
}
function doGlow()
{
   this.t += 0.1;
   this._alpha = 40 + 32 * Math.sin(this.t);
}
function clickTulip()
{
   tulip.targetFunction = arriveAtTulip;
   char.clickClipTarget(tulip);
}
function arriveAtTulip()
{
   char.action("place");
}
function placeFunction()
{
   char.avatar.completeEvent("west_gotTulip");
   this.getFunction = caveIn;
   _root.pickedItem = tulipNum;
   _root.popup("getcard.swf");
   char.avatar.getItem(tulipNum);
   tulipGlow._visible = false;
   tulip._visible = false;
   delete tulip.onPress;
   delete placeFunction;
   delete tulip.targetFunction;
}
function hitWall()
{
   if(char.currentHit == cartPlat)
   {
      char.currentHit = null;
      char.vSpeed -= 24;
      char.speed += 34;
   }
}
function caveIn()
{
   _root.takeClick._visible = true;
   delete this.getFunction;
   this.t = 0;
   this.prob = 0.1;
   this.onEnterFrame = rumble;
}
function doFade()
{
   this._alpha += 2;
   if(this._alpha >= 90)
   {
      delete this.onEnterFrame;
      _root.camera.scene.char.loadScene("Mine03",490,1256);
   }
}
function rumble()
{
   var _loc4_;
   if(t++ == 50)
   {
      _loc4_ = this.attachMovie("FadeClip","fader",FADE_DEPTH);
      _loc4_._alpha = 0;
      _loc4_._x = - _root.camera._x;
      _loc4_._y = - _root.camera._y;
      _loc4_.onEnterFrame = doFade;
   }
   prob += 0.01;
   var _loc3_;
   if(Math.random() < prob)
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
   this._x += -3 + 6 * Math.random();
   this._y += -3 + 6 * Math.random();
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
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
baseGround = 1341;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Rock Ridge Mine2";
roomNo = 403;
var FADE_DEPTH = 100000;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var objDepth = 1;
