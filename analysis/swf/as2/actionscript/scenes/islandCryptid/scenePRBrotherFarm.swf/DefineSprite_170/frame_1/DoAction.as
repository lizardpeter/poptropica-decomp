function startup()
{
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   this.so = SharedObject.getLocal("Char","/");
   _root.loadSceneChars(1);
}
function positionChars()
{
   if(!event1)
   {
      char1._x = -300;
   }
}
function init()
{
   initCampaignVars();
   if(char.avatar.checkItem(furNum) || checkEvent(ANALYZED_FUR))
   {
      fur._visible = false;
   }
   else
   {
      this.getFunction = function()
      {
         _root.trc("getFunction");
         delete scene.getFunction;
         _root.takeClick._visible = true;
         _root.manualSay(char,"This could be the evidence I need, \nI better take this back to Mews.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
         };
      };
      fur.id = "hit";
      fur.funcName = "itemHit";
      fur.item = furNum;
      fur.onRollOver = _root.useArrow;
      fur.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function init2()
{
   if(char.avatar.checkEvent(USED_TOOTH))
   {
      usedTooth();
   }
   else if(char.avatar.checkEvent(SEEKING_OUTCROP))
   {
      setFurEvent();
   }
   else if(char.avatar.checkEvent(ANALYZED_FUR) && !char.avatar.checkEvent(SEEKING_OUTCROP))
   {
      _root.trc("setEvent1");
      setFurEvent();
   }
   else if(char.avatar.checkEvent(DELIVERED_SEED) && !char.avatar.checkEvent(SEEKING_OUTCROP))
   {
      _root.trc("setDelivered");
      setDelivered();
   }
   else if(!char.avatar.checkEvent(DELIVERED_SEED))
   {
      _root.trc("setStart");
      setStart();
   }
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationX = 5239;
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationY = 1837;
}
function usedTooth()
{
   char1.interaction = "phrase";
   char1.talkyText = "I\'m glad you are \nsafe. The chupacabra is \na dangerous creature!";
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "My brother is mucho \nnice, thanks for delivering \nthe seed to me.";
   _root.takeClick._visible = true;
   char1.onPress();
   char1.sayFunction = function()
   {
      char.avatar.completeEvent(DELIVERED_SEED);
      _root.takeClick._visible = false;
      setDelivered();
   };
}
function setDelivered()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Do you know where I can\nfind the chupacabra?";
   char1.a2 = "One raided my chicken coop\nlast night! The monster jumped\nright over the barbed wire.";
   char1.q3 = "Are you sure it\nwas a chupacabra?";
   char1.a3 = "Go look at that fence\nand see for yourself!";
}
function setFurEvent()
{
   char1.interaction = "chat";
   char1.q2 = "Have you ever seen one?";
   char1.a2 = "No, but my friend did. \nHe saw it at Snaggletooth Rock.";
   char1.q3 = "Is there a way to catch it there?";
   char1.a3 = "You could use my brother\'s\n jeep to corral 3 spotted \ngoats to the rock.";
   char1.q1 = "I analyzed that \nfur on your fence. \nIt was coyote fur.";
   char1.a1 = "Maybe. But \nI still believe in \nthe chupacabra.";
}
function seekingOutcrop()
{
   char1.interaction = "chat";
   char1.q2 = "Will you help me find Snaggletooth Rock?";
   char1.a2 = "No way!";
   char1.q3 = "I really need help with these goats.";
   char1.a3 = "If I leave, the chupacabra\nwill eat my chickens!";
   char1.q1 = "";
   char1.a1 = "";
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",13806194,4470824,"squint","leo","sideburns","PuertoRicoFarmerBrother","bartenderPub","PuertoRicanFarmersBrother","HunterGiveUp",1,1,1,"balloonPilate02");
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
var baseGround = char._y;
var gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
var roomName = "Puerto Rico Brother Farm";
var roomNo = 367;
var hasItems = false;
var so;
var event1;
var furEvent = false;
var furNum = 248;
var USED_TOOTH = "cryptid_usedTooth";
var DELIVERED_SEED = "cryptid_deliveredSeed";
var HAS_SEED = "cryptid_hasSeed";
var SEEKING_OUTCROP = "cryptid_seekingOutcrop";
var ANALYZED_FUR = "cryptid_usedFur";
startup();
