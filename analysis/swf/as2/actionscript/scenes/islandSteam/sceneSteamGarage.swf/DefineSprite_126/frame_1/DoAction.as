function loadMech()
{
   char.isChar = true;
   delete char.onPress;
   delete char.onRollOver;
   this.cookie = char.avatar.FunBrain_so.data;
   if(!cookie.userData)
   {
      cookie.userData = new Object();
   }
   if(!cookie.userData.mechData)
   {
      cookie.userData.mechData = new Object();
      cookie.userData.mechData.inMech = false;
      cookie.userData.mechData.mechScene = "SteamGarage";
      cookie.userData.mechData.mechX = 1568;
      cookie.userData.mechData.mechY = 500;
      cookie.userData.mechData.toolFrame = 1;
   }
   var _loc3_;
   if(cookie.userData.mechData.inMech || cookie.userData.mechData.mechScene == _root.desc)
   {
      if(cookie.userData.mechData.inMech)
      {
         mech._x = cookie[_root.desc + "xPos"];
         mech._y = cookie[_root.desc + "yPos"];
      }
      else
      {
         mech._x = cookie.userData.mechData.mechX;
         mech._y = cookie.userData.mechData.mechY;
      }
      _loc3_ = new MovieClipLoader();
      _loc3_.loadClip("scenes/islandSteam/assets/mech.swf",mech);
      createEmptyMovieClip("mechLoadCheck",getNextHighestDepth());
      mechLoadCheck.onEnterFrame = function()
      {
         if(mech.loadingFinished)
         {
            delete this.onEnterFrame;
            initMech();
         }
      };
   }
   else
   {
      mech._visible = false;
      _root.nextFrame();
   }
}
function initMech()
{
   mech.createBackPlayer();
   mech.avatar.nextFrame();
   mech.char._visible = false;
   delete mech.onRollOver;
   delete mech.onPress;
   mech.avatar.hull.tool.gotoAndStop(cookie.userData.mechData.toolFrame);
   if(cookie.userData.mechData.inMech)
   {
      savedInit = init;
      init = function()
      {
         savedInit();
         mech._xscale = 100 * cookie.dir;
         mech.avatar.enterMech();
      };
   }
   _root.nextFrame();
}
function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket",getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   if(!char.avatar.checkEvent("steam_usedMotor"))
   {
      motorCheck._visible = false;
      setMech();
   }
   if(!char.avatar.checkEvent("steam_usedCrank"))
   {
      crankCheck._visible = false;
      setMech();
   }
   setNote();
}
function init2()
{
}
function setNote()
{
   noteHit.onRollOver = _root.useArrow;
   noteHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   noteHit.targetFunction = function()
   {
      _root.manualSay(char,"The note reads,\n\'\'Maintenance Mech under\nconstruction. Garage space rented\nto Zack--so hands off, k!?\'\'");
   };
}
function setMech()
{
   mech.onRollOver = _root.useArrow;
   mech.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   mech.targetFunction = function()
   {
      if(char.avatar.checkEvent("steam_sprocketTalks"))
      {
         setSprocketChat();
         sprocket.onPress();
      }
      else
      {
         _root.manualSay(char,"This thing is amazing!\nBut it looks like it might\nbe missing some parts.");
      }
   };
}
function setSprocketChat()
{
   sprocket.interaction = "chat";
   sprocket.q1 = "What is this thing?";
   sprocket.a1 = "A Mech.";
   sprocket.q2 = "What\'s it used for?";
   sprocket.a2 = "Mainly for improving human\nmovement and strength.\nZack was building it.";
   sprocket.q3 = "Can I help?";
   sprocket.a3 = "Finish what Zack started.\nI\'d love to see it\ncompleted for him.";
}
function useMotor()
{
   char.clickClipTarget(mech);
   savedMechTarget = mech.targetFunction;
   mech.targetFunction = function()
   {
      _root.pickedItem = MOTOR_NUM;
      _root.giveTarget = mech;
      _root.popup("givecard.swf");
      mech.giveFunction = function()
      {
         char.avatar.completeEvent("steam_usedMotor");
         char.avatar.deleteItem(MOTOR_NUM);
         motorCheck._visible = true;
         checkMech();
      };
      this.targetFunction = savedMechTarget;
   };
}
function useCrank()
{
   char.clickClipTarget(mech);
   savedMechTarget = mech.targetFunction;
   mech.targetFunction = function()
   {
      _root.pickedItem = CRANK_NUM;
      _root.giveTarget = mech;
      _root.popup("givecard.swf");
      mech.giveFunction = function()
      {
         char.avatar.completeEvent("steam_usedCrank");
         char.avatar.deleteItem(CRANK_NUM);
         crankCheck._visible = true;
         checkMech();
      };
      this.targetFunction = savedMechTarget;
   };
}
function checkMech()
{
   if(!char.avatar.checkEvent("steam_usedMotor"))
   {
      _root.manualSay(char,"Well, I\'ve got the crank\ninstalled now. Looks like\nI still need the motor.");
   }
   else if(!char.avatar.checkEvent("steam_usedCrank"))
   {
      _root.manualSay(char,"Well, I\'ve got the motor\ninstalled now. Looks like\nI still need the crank.");
   }
   else
   {
      _root.manualSay(char,"That should do it!\nI wonder if this thing\nwill really work...");
      startMech();
   }
}
function startMech()
{
   delete mech.onRollOver;
   delete mech.onRelease;
   sprocket.interaction = "phrase";
   sprocket.talkyText = "You did it! The mech\nshould be functional now.";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadMech();
}
baseGround = 836;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Sullys Garage";
roomNo = 325;
hasItems = false;
MOTOR_NUM = 209;
CRANK_NUM = 211;
var char = player;
_root.makeBackground();
_root.makeBackdrop();
_root.loadSceneChars(0);
