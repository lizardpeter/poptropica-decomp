function startup()
{
   tooth._visible = false;
   box2._visible = false;
   explodingBox._visible = false;
   chewbacabra._visible = false;
   if(!so.data.CryptidMapType0_goatsReady || checkEvent(REVEALED_CHUPACABRA))
   {
      bgVector.goats._visible = false;
      box1._visible = false;
      eyes._visible = false;
   }
   if(!checkEvent(ANAYLZED_FUR) || checkEvent(REVEALED_CHUPACABRA))
   {
      bgVector.truck._visible = false;
      box1._visible = false;
      char1._x = -300;
      truckHit1.id = null;
      truckHit2.id = null;
      truckHit3.id = null;
      truckHit1._x = -300;
      truckHit2._x = -300;
      truckHit3._x = -300;
      truckHit1._width = 0;
      truckHit2._width = 0;
      truckHit3._width = 0;
   }
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   _root.loadSceneChars(1);
   trace("startup ");
}
function init()
{
   initCampaignVars();
   trace("init()");
   char._x = 1008;
}
function init2()
{
   _root.trc("init2()");
   if(so.data.CryptidMapType0_goatsReady && char.avatar.checkEvent(ANAYLZED_FUR) && !char.avatar.checkEvent(REVEALED_CHUPACABRA))
   {
      setStart();
   }
   else if(so.data.CryptidMapType0_goatsReady && !char.avatar.checkEvent(ANAYLZED_FUR) && !char.avatar.checkEvent(REVEALED_CHUPACABRA))
   {
      setNeedTrap();
   }
   else if(!so.data.CryptidMapType0_goatsReady && char.avatar.checkEvent(ANAYLZED_FUR) && !char.avatar.checkEvent(REVEALED_CHUPACABRA))
   {
      setNeedLure();
   }
   else if(!char.avatar.checkEvent(REVEALED_CHUPACABRA))
   {
      setNeedEverything();
   }
   if(char.avatar.checkEvent(REVEALED_CHUPACABRA) && !char.avatar.checkItem(toothNum))
   {
      showTooth();
   }
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationX = 2913;
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationY = 2008;
}
function useCamera()
{
   _root.manualSay(char, "I'll need stronger evidence \nthan a photo here.");
}
function setStart()
{
   char._xscale = -100;
   _root.takeClick._visible = true;
   _root.manualSay(char1, "My brother told me\nyou were headed this way.\nI've come to help.");
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char, "Thanks.");
      char.sayFunction = function()
      {
         _root.manualSay(char1, "I've got the trap all\nset. Now let's hide\nbehind these rocks.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            this.clickTarget(2600, 1227);
            _global.setTimeout(mx.utils.Delegate.create(this, allowInteraction), 4000);
         };
      };
   };
}
function allowInteraction()
{
   char1._xscale = -100;
   delete char1.sayFunction;
   _root.manualSay(char, "Wait for me!!!!");
   delete char.sayFunction;
   _root.takeClick._visible = false;
   _root.createEmptyMovieClip("crackler", _root.getNextHighestDepth());
   var owner = this;
   _root.crackler.onEnterFrame = function()
   {
      if(char._x > 2400 && char._y > 1000)
      {
         _global.setTimeout(mx.utils.Delegate.create(owner, startCrackle), 1000);
         delete this.onEnterFrame;
      }
   };
}
function startCrackle()
{
   _global.setTimeout(mx.utils.Delegate.create(this, makeCrackle), 3000);
   _root.takeClick._visible = true;
   char.mouseFollow = false;
}
function makeCrackle()
{
   _root.showSound("thump", -_root.camera._x + 50, char._y - 100);
   _global.setTimeout(mx.utils.Delegate.create(this, endCrackle), 3000);
}
function endCrackle()
{
   box1._visible = false;
   box2._visible = true;
   box2._y = 1132;
   _root.takeClick._visible = false;
   _root.manualSay(char1, "You hear that!?\nWe got him! Now push\nhim into the truck!");
}
function revealChewbacabra()
{
   _root.trc("revealChew");
   if(!revealed)
   {
      revealed = true;
      so.data.CryptidMapType0_goatsReady = false;
      char.avatar.completeEvent(REVEALED_CHUPACABRA);
      _root.takeClick._visible = true;
      explodeBox();
   }
}
function explodeBox()
{
   char.mouseFollow = false;
   char1.talkyText = "It slipped through our fingers!";
   boomSnd = new Sound(this);
   boomSnd.attachSound("boom");
   boomSnd.start();
   box2.graphics._visible = false;
   explodingBox._visible = true;
   explodingBox.explode();
   chewbacabra._visible = true;
   panChar = followerClip;
   chewbacabra.play();
   _global.setTimeout(mx.utils.Delegate.create(this, chewyGone), 5700);
}
function startRunning() /*: 4 */
{
   caurina.transitions.Tweener.addTween(followerClip, {time: 4.2, _x: 3500, transition: "easeOutSine"});
   char.action("dizzy");
}
function chewyGone()
{
   showTooth();
   panChar = tooth;
   box2._visible = false;
   box2._y = 3000;
   _global.setTimeout(mx.utils.Delegate.create(this, panToChar), 2500);
}
function panToChar()
{
   _root.takeClick._visible = false;
   panChar = char;
}
function setNeedTrap()
{
   _root.takeClick._visible = true;
   _root.manualSay(char, "I've got the bait set, but \nI need some sort of trap. Maybe \none of the farmers can help.");
   char.sayFunction = function()
   {
      _root.takeClick._visible = false;
   };
}
function setNeedLure()
{
   _root.takeClick._visible = true;
   char1.talkyText = "We need to find a way to \nlure the Chupacabra here. \nPerhaps the other farmers around \nhere have some ideas.";
   char1.onPress();
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
   };
}
function setNeedEverything()
{
   _root.takeClick._visible = true;
   _root.manualSay(char, "It looks like the Chupacabra \nhas been here. I wonder if I \ncan find a way to lure him \nback and trap him.");
   char.sayFunction = function()
   {
      _root.takeClick._visible = false;
   };
}
function showTooth()
{
   tooth._visible = true;
   tooth.id = "hit";
   tooth.funcName = "itemHit";
   tooth.item = toothNum;
   tooth.onRollOver = _root.useArrow;
   tooth.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4207656, "squint", "HunterGiveUp", 1, "PuertoRico_Farmer1", "bartenderPub", "PuertoRicoFarmer1", "farmerBoy", 1, 1, 1, "farmerBoy");
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "Now's not the\ntime to chat.";
   _root.nextFrame();
}
function checkEvent(str)
{
   var _loc3_ = false;
   var _loc5_ = SharedObject.getLocal("Char", "/");
   var _loc2_ = _loc5_.data.completedEvents.Cryptid;
   for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
   {
      if(String(_loc2_[_loc1_]) == str)
      {
         _loc3_ = true;
      }
   }
   return _loc3_;
}
var baseGround = 1400;
var gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
var roomName = "Puerto Rico Outcrop";
var roomNo = 367;
var hasItems = false;
var SEEKING_OUTCROP = "cryptid_seekingOutcrop";
var DELIVERED_SEED = "cryptid_deliveredSeed";
var HAS_SEED = "cryptid_hasSeed";
var ANAYLZED_FUR = "cryptid_usedFur";
var USED_TOOTH = "cryptid_usedTooth";
var REVEALED_CHUPACABRA = "cryptid_revealedChupacabra";
var toothNum = 249;
var so = SharedObject.getLocal("Char", "/");
var revealed = false;
startup();
