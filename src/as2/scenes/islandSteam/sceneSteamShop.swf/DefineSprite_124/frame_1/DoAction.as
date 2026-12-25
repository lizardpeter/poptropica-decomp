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
   char1._visible = false;
   if(char.avatar.checkItem(DYNAMITE_NUM) || char.avatar.checkEvent("steam_usedDynamite"))
   {
      junk._visible = false;
      dynamite._visible = false;
   }
   else
   {
      setJunk();
   }
}
function init2()
{
}
function initSprocket()
{
   if(!char.avatar.checkEvent("steam_sprocketFollows"))
   {
      sprocket.q1 = "Are you Sully, as in Sully's\nSteam-Powered Paraphernalia?";
      sprocket.targetFunction = function()
      {
         sprocket.changeFace(2);
         sprocket.targetClip = char;
         char.avatar.completeEvent("steam_sprocketFollows");
         sprocket.targetFunction = function()
         {
            sprocket.changeFace(2);
         };
      };
      sprocket.targetClip = sprocketTarget;
      sprocket.changeFace(7);
      sprocket.initWait = 0;
      sprocket.onEnterFrame = function()
      {
         this.initWait++;
         if(this.initWait > 10)
         {
            delete this.onEnterFrame;
            startSleep();
         }
      };
      ringBell = function()
      {
         delete ringBell;
         sprocket.changeFace(4);
         sprocket.onEnterFrame = sprocket.moveSprocket;
         sprocket.body.arm1.onEnterFrame = sprocket.moveArm;
         sprocket.body.arm2.onEnterFrame = sprocket.moveArm;
         sprocket.body.blade.play();
         sprocket.onPress = sprocket.savedOnPress;
         sprocketTarget.wait = 0;
         sprocketTarget.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 40)
            {
               delete this.onEnterFrame;
               sprocket.changeFace(1);
            }
         };
      };
   }
}
function startSleep()
{
   delete sprocket.body.arm1.onEnterFrame;
   delete sprocket.body.arm2.onEnterFrame;
   sprocket._x += 10;
   sprocket._y += 70;
   sprocket.body.blade.gotoAndStop(1);
   sprocket.savedOnPress = sprocket.onPress;
   sprocket.onPress = function()
   {
      _root.manualSay(char, "This robot appears\nto be unresponsive.");
   };
}
function initSprocketTalk()
{
   char1.interaction = "costume";
   char1.isMasked = true;
   char1.swapDepths(getNextHighestDepth());
   sprocket.interaction = "chat";
   sprocket.q1 = "";
   sprocket.q2 = "So what is this place?";
   sprocket.a2 = "This was Sully's shop.";
   sprocket.q3 = "Can you show me Sully?";
   sprocket.a3 = "Ok.";
   sprocket.chatFunction3 = function()
   {
      sprocket.hologramCharacter(char1, char.dir);
      sprocket.onRelease = function()
      {
         delete this.onRelease;
         sprocket.stopHologram(char1);
      };
   };
   char._xscale = -char.charScale;
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      if(_root.sceneIsVisible)
      {
         wait++;
         if(wait > 30)
         {
            delete onEnterFrame;
            sprocket.onPress();
            _root.takeClick._visible = false;
         }
      }
   };
}
function setJunk()
{
   junk.onRollOver = _root.useArrow;
   junk.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   junk.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      _root.manualSay(char, "Well if this is junk,\nthen nobody should\nmind if I take it.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.action("place");
         placeFunction = function()
         {
            junk._visible = false;
            dynamite._visible = false;
            char.avatar.getItem(DYNAMITE_NUM);
            _root.pickedItem = DYNAMITE_NUM;
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 16506827, 16742229, "squint", "steamSully", "snootyGirl", 1, "steamSully", "steamSully", "steamCaptain", 1, "wrench", "steamSully", 1);
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
baseGround = 644;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Sullys Shop";
roomNo = 326;
hasItems = false;
DYNAMITE_NUM = 206;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
