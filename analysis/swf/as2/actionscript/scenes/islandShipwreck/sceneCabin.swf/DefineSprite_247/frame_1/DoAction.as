function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",16506827,5716263,"open","Gboater","SRishmael",1,"SRishmael","SRishmael","eiffel",1,1,"SRishmael",1);
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.checkHits = true;
   loadSharedContent();
}
function init()
{
   hallwayExit.desc = ["HallwayS1",732,705];
   hallwayExit.labelText = "EXIT";
   hallwayExit.angle = 0;
   char1._xscale = -100;
   junkClick.onPress = function()
   {
      char.clickClipTarget(this);
   };
   junkClick.onRollOver = _root.useArrow;
   junkClick.targetFunction = blowJunk;
   rightWall.cos = Math.sin(RAD_PER_DEG * rightWall._rotation);
   rightWall.sin = - Math.cos(RAD_PER_DEG * rightWall._rotation);
   mainPlat.cos = Math.cos(RAD_PER_DEG * mainPlat._rotation);
   mainPlat.sin = Math.sin(RAD_PER_DEG * mainPlat._rotation);
}
function init2()
{
   t = 0;
   char1.sayFunction = endSay;
   this.onEnterFrame = waitSay;
}
function setChat()
{
   delete char1.sayFunction;
   char1.q1 = "What are you doing?";
   char1.a1 = "I\'m calling that friendly whale\nto come save us.";
   char1.q2 = "Don\'t you know the\nwhale rammed the ship?";
   char1.a2 = "That... that can\'t be!\nWhales are so friendly and cute!";
   char1.q3 = "Come with me, we\'re\ngetting out of here.";
   char1.a3 = "Okay, just let me get\nmy whale caller.";
   char1.interaction = "chat";
   char1.chatFunction3 = getWhaleCaller;
}
function getWhaleCaller()
{
   _root.takeClick._visible = true;
   char1.reachedTargetFunction = takeCaller;
   char1.clickClipTarget(callerStand);
}
function takeCaller()
{
   delete this.reachedTargetFunction;
   whaleCaller._visible = false;
   char1.clickClipTarget(hallwayExit);
   char.followPlayer(char1);
   sharedContent.completeStage();
}
function blowJunk()
{
   _root.takeClick._visible = true;
   junkClick._visible = false;
   _root.hideSay(char1);
   var _loc4_ = _root.camera.scene;
   var _loc3_ = 0;
   var _loc2_ = _loc4_["junk" + _loc3_];
   while(_loc2_ != null)
   {
      _loc2_.vx = -10 - 10 * Math.random();
      if(Math.random() < 0.4)
      {
         _loc2_.vx *= -1;
      }
      _loc2_.vy = -10 - 10 * Math.random();
      _loc2_.onEnterFrame = moveJunk;
      _loc3_ = _loc3_ + 1;
      _loc2_ = _loc4_["junk" + _loc3_];
   }
   _loc4_.t = 0;
   _loc4_.onEnterFrame = waitMove;
}
function moveJunk()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vx *= 0.94;
   var _loc5_ = this._x - mainPlat._x;
   var _loc4_ = this._y - mainPlat._y;
   var _loc3_ = _loc5_ * mainPlat.sin - _loc4_ * mainPlat.cos;
   var _loc2_;
   if(_loc3_ > 20)
   {
      this.vy += gravity;
   }
   else
   {
      this._y += (20 - _loc3_) * (- mainPlat.cos);
      this._x += (20 - _loc3_) * mainPlat.sin;
      _loc2_ = this.vx * mainPlat.sin - this.vy * mainPlat.cos;
      if(_loc2_ < 0)
      {
         this.vx -= 1.5 * _loc2_ * mainPlat.sin;
         this.vy -= 1.5 * _loc2_ * (- mainPlat.cos);
         if(this.vx * this.vx + this.vy * this.vy < 10)
         {
            delete this.onEnterFrame;
         }
      }
   }
   _loc5_ = this._x - rightWall._x;
   _loc4_ = this._y - rightWall._y;
   _loc3_ = _loc5_ * rightWall.sin - _loc4_ * rightWall.cos;
   if(_loc3_ > 20)
   {
      this.vy += gravity;
   }
   else
   {
      this._y += (20 - _loc3_) * (- rightWall.cos);
      this._x += (20 - _loc3_) * rightWall.sin;
      _loc2_ = this.vx * rightWall.sin - this.vy * rightWall.cos;
      if(_loc2_ < 0)
      {
         this.vx -= 1.9 * _loc2_ * rightWall.sin;
         this.vy -= 1.9 * _loc2_ * (- rightWall.cos);
      }
   }
}
function waitMove()
{
   if(t++ > 60)
   {
      delete this.onEnterFrame;
      char1.reachedTargetFunction = doThank;
      char1.clickClipTarget(thankHit);
   }
}
function doThank()
{
   char1.sayFunction = endThanks;
   if(char._x < char1._x)
   {
      char._xscale = -100;
      char1._xscale = 100;
   }
   else
   {
      char._xscale = 100;
      char1._xscale = -100;
   }
   _root.manualSay(char1,"Thanks! My leg was stuck\nunder all that junk.");
}
function endThanks()
{
   _root.takeClick._visible = false;
   _root.camera.scene.setChat();
}
function endSay()
{
   _root.camera.scene.onEnterFrame = waitSay;
   this.action("cry");
}
function waitSay()
{
   var _loc3_;
   if(t++ % 94 == 0)
   {
      _loc3_ = Math.random();
      if(_loc3_ < 0.5)
      {
         _root.manualSay(char1,"Help me, whale! Help!");
      }
      else if(_loc3_ < 0.98)
      {
         _root.manualSay(char1,"Save me, whale!");
      }
      else
      {
         _root.manualSay(char1,"Help me whale! You\'re my\nonly hope!");
      }
      char1.action("grief");
      delete this.onEnterFrame;
   }
}
baseGround = 574;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ishmael\'s Cabin";
roomNo = 578;
medalNum = 1024;
var RAD_PER_DEG = 0.017453292519943295;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
