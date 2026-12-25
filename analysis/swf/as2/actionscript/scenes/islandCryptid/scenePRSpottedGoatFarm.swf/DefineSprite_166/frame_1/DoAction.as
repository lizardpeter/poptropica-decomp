function startup()
{
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   goat1WalkRange.maxX = 300;
   goat1WalkRange.minX = 300;
   _root.loadSceneChars(1);
   positionChars();
   this.onEnterFrame = function()
   {
      checkSnakeHit();
   };
}
function checkSnakeHit()
{
   if(char.currentHit == snakeHit)
   {
      snake.gotoAndStop(2);
   }
   else
   {
      snake.gotoAndStop(1);
   }
}
function positionChars()
{
   if(!checkEvent(DELIVERED_SEED) || !checkEvent(ANAYLZED_FUR))
   {
   }
}
function init()
{
   initCampaignVars();
   trace("init()");
}
function init2()
{
   trace("init2()");
   if(char.avatar.checkEvent(USED_TOOTH))
   {
      usedTooth();
   }
   else if(char.avatar.checkEvent(SEEKING_OUTCROP))
   {
      setEvent2();
   }
   else
   {
      setEvent1();
   }
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationX = 766;
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationY = 3597;
   goat1.loadMovie("scenes/islandCryptid/assets/lightGoat.swf");
}
function usedTooth()
{
   char1.interaction = "phrase";
   char1.talkyText = "I hope someone catches \nthat chupacabra some day!";
}
function setEvent1()
{
   char1.interaction = "chat";
   char1.q2 = "Hello.";
   char1.a2 = "Can I help you?";
   char1.q3 = "Do you know where I \ncan find the chupacabra?";
   char1.a3 = "No, but I heard he \nonly attacks goats in groups \nof three or more.";
   char1.q1 = "";
   char1.a1 = "";
}
function setEvent2()
{
   char1.interaction = "chat";
   char1.q2 = "Hello.";
   char1.a2 = "Can I help you?";
   char1.q3 = "Do you know where I \ncan find the chupacabra?";
   char1.a3 = "No, but I heard he \nonly attacks goats in groups \nof three or more.";
   char1.q1 = "";
   char1.a1 = "";
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",13806194,10066329,"squint",2,"shadow2","PuertoRicoFarmer3","bartenderPub",1,"sponsorFarmKid",1,1,1,"sponsorFarmKid");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function checkEvent(str)
{
   var _loc3_ = false;
   var _loc5_ = SharedObject.getLocal("Char","/");
   var _loc2_ = _loc5_.data.completedEvents.Cryptid;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      if(String(_loc2_[_loc1_]) == str)
      {
         _loc3_ = true;
      }
      _loc1_ = _loc1_ + 1;
   }
   return _loc3_;
}
var baseGround = 2128;
var gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
var roomName = "Puerto Rico Spotted Goat Farm";
var roomNo = 367;
var hasItems = false;
var SEEKING_OUTCROP = "cryptid_seekingOutcrop";
var DELIVERED_SEED = "cryptid_deliveredSeed";
var ANAYLZED_FUR = "cryptid_usedFur";
var USED_TOOTH = "cryptid_usedTooth";
var goat1WalkRange = new Object();
startup();
