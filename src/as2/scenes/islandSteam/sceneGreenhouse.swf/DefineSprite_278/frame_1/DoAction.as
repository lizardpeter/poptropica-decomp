function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket", getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   btnLab._alpha = 0;
   closetDoor._alpha = 0;
   glassClick._alpha = 0;
   glassClick.onRollOver = _root.useArrow;
   glassClick.onRelease = function()
   {
      _root.manualSay(char, "The glass looks weak here.");
   };
   glassExit._visible = false;
   if(char.avatar.checkEvent("steam_usedDynamite") == true)
   {
      glassExit._visible = true;
      glassClick._visible = false;
      bgVector.nextFrame();
   }
   if(char.avatar.checkEvent("steam_usedMixture") == true)
   {
      phase = 2;
   }
   else if(char.avatar.checkEvent("steam_usedBeaker") == true)
   {
      phase = 1;
   }
   else
   {
      phase = 0;
      btnLab.onRollOver = _root.useArrow;
      btnLab.onRelease = clickLab;
   }
   _root.makeBackground();
   _root.makeBackdrop();
   _root.makeForeground();
}
function init2()
{
   if(phase <= 1)
   {
      plant.init();
      plant.onEnterFrame = checkPlantHit;
      closetDoor._visible = false;
   }
   else
   {
      clearPlant();
   }
   if(char.avatar.checkItem(210) == true)
   {
      initAlarm();
      cannon.init();
   }
}
function initAlarm()
{
   var _loc2_ = this.createEmptyMovieClip("alarm", 999999);
   _loc2_._x = 0;
   _loc2_._y = 0;
   _loc2_.lineStyle(1, 0, 0);
   _loc2_.beginFill(16711680, 50);
   _loc2_.moveTo(0, 0);
   _loc2_.lineTo(rightLimit, 0);
   _loc2_.lineTo(rightLimit, downLimit);
   _loc2_.lineTo(0, downLimit);
   _loc2_.endFill();
   _loc2_.t = 0;
   _loc2_.onEnterFrame = doAlarm;
}
function doAlarm()
{
   this.t += 0.2;
   this._alpha = 50 * Math.sin(this.t);
}
function checkPlantHit() /*: 5 */
{
   var _loc2_ = {x: 0, y: 0};
   char.avatar.hit.localToGlobal(_loc2_);
   if(char.hurting == false && plant.hitTest(_loc2_.x, _loc2_.y, true) == true)
   {
      _root.showSound("ouch", char._x, char._y - 100);
      if(plant._x > char._x)
      {
         char.hitChar(-20, -6, -10);
      }
      else
      {
         char.hitChar(-20, -6, 10);
      }
   }
}
function clearPlant()
{
   plant.doStop();
   plant._visible = false;
   delete plant.onEnterFrame;
   closetDoor._visible = true;
}
function blowUpGlass()
{
   function explode()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 1;
      if(this._y > glassExit._y + 100)
      {
         this.removeMovieClip();
      }
   }
   glassExit._visible = true;
   var _loc3_ = undefined;
   for(var _loc4_ = 0; _loc4_ < 16; _loc4_++)
   {
      _loc3_ = this.attachMovie("Shard", "s" + depth, ++depth);
      _loc3_._x = glassExit._x + glassExit._width * (-0.5 + Math.random());
      _loc3_._y = glassExit._y + glassExit._height * (-1 + Math.random());
      _loc3_._xscale = 20 + 20 * Math.random();
      _loc3_._yscale = 20 + 30 * Math.random();
      _loc3_._rotation = 180 * Math.random();
      _loc3_.vx = -15 + 30 * Math.random();
      _loc3_.vy = -15 + 15 * Math.random();
      _loc3_.onEnterFrame = explode;
   }
   char.avatar.completeEvent("steam_usedDynamite");
   char.avatar.deleteItem(206);
   glassClick._visible = false;
   bgVector.nextFrame();
   _root.makeBackground();
}
function useDynamite()
{
   var _loc4_ = glassExit._x - this.char._x;
   var _loc3_ = glassExit._y - this.char._y;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 300)
   {
      _root.pickedItem = 206;
      glassExit.coordinates = new Object();
      glassExit.coordinates.x = 0;
      glassExit.coordinates.y = 0;
      glassExit.localToGlobal(glassExit.coordinates);
      _root.giveTarget = glassExit;
      _root.popup("givecard.swf");
      _root.popupBack._visible = false;
      glassExit.giveFunction = function()
      {
         blowUpGlass();
      };
   }
   else
   {
      _root.manualSay(char, "There's no point in\nusing it right here.");
   }
}
function useMixture()
{
   var _loc4_ = plant._x - this.char._x;
   var _loc3_ = plant._y - this.char._y;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 300)
   {
      _root.pickedItem = 203;
      plant.coordinates = new Object();
      plant.coordinates.x = 0;
      plant.coordinates.y = 0;
      plant.localToGlobal(plant.coordinates);
      _root.giveTarget = plant;
      _root.popup("givecard.swf");
      _root.popupBack._visible = false;
      plant.giveFunction = function()
      {
         shrinkPlant();
      };
   }
   else
   {
      _root.manualSay(char, "I need to be closer\nto the plant monster.");
   }
}
function shrinkPlant()
{
   char.avatar.completeEvent("steam_usedMixture");
   char.avatar.deleteItem(203);
   plant.onEnterFrame = doShrink;
}
function doShrink()
{
   function fade()
   {
      this.vy += -0.2;
      this._y += this.vy;
      this._alpha -= 4;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   this._xscale = this._yscale -= 1;
   if(this._xscale <= 4)
   {
      _root.showSound("pop", plant._x, plant._y, 2);
      delete this.onEnterFrame;
      clearPlant();
      sprocket.targetClip = char;
      sprocket.interaction = savedInteraction;
      sprocket.changeFace(2);
      delete sprocket.targetFunction;
   }
   else
   {
      _loc3_ = fg.attachMovie("Smoke", "s" + depth, depth++);
      _loc3_._x = this._x + Math.random() * this._width / 2 - this._width / 4;
      _loc3_._y = this._y - Math.random() * this._height / 2;
      _loc3_._rotation = 360 * Math.random();
      _loc3_._xscale = _loc3_._yscale = 60 + 40 * Math.random();
      _loc3_.onEnterFrame = fade;
      _loc3_._alpha = 80;
      _loc3_.vy = 0;
   }
}
function clickLab()
{
   function tryLab()
   {
      delete this.targetFunction;
      _root.manualSay(char, "I would need a container\nfor the chemicals.");
   }
   btnLab.targetFunction = tryLab;
   char.clickClipTarget(btnLab);
}
function useBeaker()
{
   var _loc4_ = btnLab._x - char._x;
   var _loc3_ = btnLab._y - char._y;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 400)
   {
      char.clickClipTarget(btnLab);
      btnLab.targetFunction = function()
      {
         delete this.targetFunction;
         _root.popup("SteamWorks/Mixer.swf", true, true);
      };
   }
   else
   {
      _root.manualSay(char, "No point in using\nthis right here.");
   }
}
function labFail()
{
   _root.popupClose.btnClose.onRelease();
   _root.manualSay(char, "I don't think I got\nthe mixture right. I'll\nneed to try again.");
}
function labDone()
{
   _root.popupClose.btnClose.onRelease();
   char.avatar.completeEvent("steam_usedBeaker");
   btnLab._visible = false;
   _root.pickedItem = 203;
   _root.popup("getcard.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1400;
gravity = 1.5;
leftLimit = -30;
rightLimit = 2510;
upLimit = 0;
downLimit = 1480;
roomName = "Lab Greenhouse";
roomNo = 333;
hasItems = false;
var depth = 10;
var phase;
bgVector.stop();
_root.loadSceneChars(0);
initSprocket = function()
{
   if(char.avatar.checkEvent("steam_usedMixture") == false)
   {
      sprocket.targetClip = downExit;
      savedInteraction = sprocket.interaction;
      sprocket.interaction = "none";
      sprocket.changeFace(4);
      sprocket.targetFunction = function()
      {
         this.changeFace(4);
      };
   }
};
