function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_, charList[_loc2_]);
   }
   this.createEmptyMovieClip("WimpyLoadCheck", getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this, this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this, this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar, "avatar", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth, "mouth", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes, "eyes", _loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function enterScene(scene, x, y) /*: 4 1 3 2 */
{
   char.loadScene(scene, x, y);
}
function charResponse(response, charTarget, sayFunction, approachPlayer)
{
   if(charTarget == undefined)
   {
      charTarget = char;
   }
   if(approachPlayer && Math.abs(char._x - charTarget._x) > FOLLOW_DISTANCE)
   {
      charTarget.reachedTargetFunction = Delegate.create(this, charResponse, response, charTarget, sayFunction, false);
      npcFollow(charTarget, char, true);
   }
   else
   {
      _root.manualSay(charTarget, response);
      if(sayFunction)
      {
         delete charTarget.sayFunction;
      }
      delete charTarget.reachedTargetFunction;
   }
}
function npcFollow(npc, target, singleMove) /*: 9 4 3 8 */
{
   if(target == undefined)
   {
      target = char;
   }
   if(target && npc)
   {
      if(Math.abs(npc._x - target._x) > FOLLOW_DISTANCE && Math.abs(npc._y - target._y) < FOLLOW_DISTANCE)
      {
         _loc5_ = target._x - FOLLOW_DISTANCE;
         if(npc._x > target._x)
         {
            _loc5_ = target._x + FOLLOW_DISTANCE;
         }
         npc.clickClipTarget({_x: _loc5_, _y: npc._y});
      }
      if(!singleMove)
      {
         _global.setTimeout(Delegate.create(this, npcFollow, npc, target), FOLLOW_UPDATE_TIME);
      }
   }
}
function setupSceneState()
{
   switch(gSceneStates.__get__state())
   {
      case gSceneStates.GAME_COMPLETE:
      case gSceneStates.INIT:
         initSnow();
         addWindowExit();
         break;
   }
   showManny();
}
function showManny()
{
   delete Manny.onRollOver;
   delete Manny.onPress;
   if(gSceneStates.__get__state() != gSceneStates.GAME_COMPLETE)
   {
      Manny._visible = false;
   }
}
function addWindowExit()
{
   windowTarget.onRelease = function()
   {
      _root.char.avatar.completeEvent("wimpy_exitedMannysWindow");
      char.clickClipTarget(windowTarget);
      windowTarget.targetFunction = Delegate.create(this, leaveThroughWindow);
   };
   windowTarget.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit");
      _root.pointer.labelFld.text = "EXIT";
   };
}
function leaveThroughWindow()
{
   enterScene("SurreyStreet", 3883, 1144);
}
function initSnow()
{
   gSnowFlakes = new Array();
   snowEmitter.onEnterFrame = Delegate.create(this, updateSnow);
}
function addSnow() /*: 8 */
{
   var _loc3_ = utils.Utils.getRandomNumber(15, 30);
   var _loc2_ = snowEmitter.getNextHighestDepth();
   var _loc1_ = snowEmitter.attachMovie("Snow", "snow" + _loc2_, _loc2_, {_x: utils.Utils.getRandomNumber(-5, 5), _y: utils.Utils.getRandomNumber(-5, 5), _xscale: _loc3_, _yscale: _loc3_});
   _loc1_._rotation = utils.Utils.getRandomNumber(0, 360);
   _loc1_.fadeTimer = utils.Utils.getRandomNumber(40, 55);
   _loc1_.velX = utils.Utils.getRandomNumber(0.1, 0.4);
   _loc1_.velY = utils.Utils.getRandomNumber(-0.1, 0.75);
   _loc1_.graphicsRate = utils.Utils.getRandomNumber(0.05, 0.1);
   _loc1_.graphicsTimer = 0;
   gSnowFlakes.push(_loc1_);
}
function updateSnow()
{
   if(gSnowTimer > SNOW_TIME)
   {
      gSnowTimer = 0;
      addSnow();
   }
   else
   {
      gSnowTimer++;
   }
   var _loc1_ = undefined;
   for(var _loc2_ = 0; _loc2_ < gSnowFlakes.length; _loc2_++)
   {
      _loc1_ = gSnowFlakes[_loc2_];
      _loc1_.graphicsTimer += _loc1_.graphicsRate;
      _loc1_._x += _loc1_.velX + Math.sin(_loc1_.graphicsTimer) * 0.4;
      _loc1_.velX *= 0.999;
      _loc1_._y += _loc1_.velY;
      _loc1_.velY += GRAVITY;
      if(_loc1_.fadeTimer < 0)
      {
         if(_loc1_._alpha < 0)
         {
            utils.ArrayUtils.removeElement(_loc1_, gSnowFlakes);
            _loc1_.removeMovieClip();
            _loc2_--;
         }
         else
         {
            _loc1_._alpha -= 2;
         }
      }
      else
      {
         _loc1_.fadeTimer--;
      }
   }
}
function startup()
{
   sizeGuide._visible = false;
   _root.makeBackground();
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([Manny]);
}
function initWimpyChars()
{
   Manny.createNPC(0, 0, 0, 0);
   Manny.avatar.nextFrame();
   Manny._xscale = -100;
   loadSharedContent();
}
function init()
{
}
function init2()
{
   gSceneStates = new SceneStates(this);
   gSceneStates.update();
   setupSceneState();
}
var baseGround = char._y;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "MannysRoom";
var roomNo = 421;
var gSceneStates;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
var gFollowTimer;
var FOLLOW_UPDATE_TIME = 1500;
var FOLLOW_DISTANCE = 150;
var GRAVITY = 0.0045;
var SNOW_TIME = 8;
var gSnowTimer = 0;
var gGraphicsTimer = 0;
startup();
