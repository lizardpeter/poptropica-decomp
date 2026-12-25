function startup()
{
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   positionChars();
   _root.loadSceneChars(1);
   goat1WalkRange.minX = 400;
   goat1WalkRange.maxX = 20;
   goat2WalkRange.minX = 20;
   goat2WalkRange.maxX = 20;
}
function positionChars()
{
   _root.trc(checkEvent(DELIVERED_SEED));
   if(!checkEvent(DELIVERED_SEED) || !checkEvent(ANAYLZED_FUR))
   {
   }
}
function init()
{
   initCampaignVars();
   trace("init()");
   if(char.avatar.checkItem(boltCutterNum))
   {
      boltCutters._visible = false;
   }
   else
   {
      boltCutters.id = "hit";
      boltCutters.funcName = "itemHit";
      boltCutters.item = boltCutterNum;
      boltCutters.onRollOver = _root.useArrow;
      boltCutters.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   positionChars();
   i = 1;
   while(i <= 4)
   {
      bounce = this["bounce" + i];
      bounce.br = bounce._rotation;
      bounce.vr = 0;
      bounce.ar = 0;
      bounce.art = this["bounceArt" + i];
      bounce.onEnterFrame = moveBounce;
      i++;
   }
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
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationX = 900;
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationY = 995;
   goat1.loadMovie("scenes/islandCryptid/assets/darkGoat.swf");
   goat2.loadMovie("scenes/islandCryptid/assets/spottedGoat.swf");
}
function usedTooth()
{
   char1.interaction = "phrase";
   char1.talkyText = "I\'m going to put\n up a new fence to keep \nthe chupacabra away.";
}
function moveBounce()
{
   if(char.currentHit == this)
   {
      this.bouncing = true;
      this.vr += -3;
   }
   else if(this.bouncing)
   {
      this.bouncing = false;
      if(char.vSpeed < 0)
      {
         char.vSpeed -= 10;
      }
   }
   this.ar = (this.br - this._rotation) / 2;
   this.vr += this.ar;
   this.vr *= 0.8;
   this._rotation += this.vr;
   if(this._rotation < -20)
   {
      this._rotation = -20;
      this.vr = 0;
   }
   this.art._rotation = this._rotation;
}
function setEvent1()
{
   char1.interaction = "chat";
   char1.q2 = "Hello.";
   char1.a2 = "What do you want?";
   char1.q3 = "Do you know \nwhere I can find \nthe chupacabra?";
   char1.a3 = "No, but I heard \nhe only attacks \ngoats with spots.";
   char1.q1 = "";
   char1.a1 = "";
}
function setEvent2()
{
   char1.interaction = "chat";
   char1.q2 = "Hello.";
   char1.a2 = "What do you want?";
   char1.q3 = "Do you know \nwhere I can find \nthe chupacabra?";
   char1.a3 = "No, but I heard \nhe only attacks \ngoats with spots.";
   char1.q1 = "";
   char1.a1 = "";
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",13806194,4470824,"squint","PuertoRicoFarmer","PuertoRicoFarmer2","PuertoRicoFarmer2","bartenderPub","PuertoRicoFarmer2","HunterGiveUp",1,1,1,"sponsorCWMB1");
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "Hello.";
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
var baseGround = char._y;
var gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
var roomName = "Puerto Rico Bolt Cutter Farm";
var roomNo = 367;
var hasItems = false;
var so;
var EVENT1 = false;
var EVENT2 = false;
var boltCutterNum = 235;
var hasBoltCutters = false;
var USED_TOOTH = "cryptid_usedTooth";
var SEEKING_OUTCROP = "cryptid_seekingOutcrop";
var DELIVERED_SEED = "cryptid_deliveredSeed";
var ANAYLZED_FUR = "cryptid_usedFur";
var goat1WalkRange = new Object();
var goat2WalkRange = new Object();
startup();
