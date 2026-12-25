function startup()
{
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   positionChars();
   _root.loadSceneChars(5);
   goat2WalkRange.minX = 150;
   goat2WalkRange.maxX = 80;
}
function positionChars()
{
   if(checkEvent(HAS_SEED))
   {
      ladder._rotation = -32;
      char1._x = 2158;
      char1._y = 1140;
      char2._x = -300;
      char3._x = -300;
      char4._x = -300;
      char5._x = -300;
   }
   else
   {
      jeepHit._visible = false;
      char._x = 487;
      char._y = 844;
   }
   if(checkEvent(SEEKING_OUTCROP) && !checkEvent(REVEALED_CHUPACABRA))
   {
      jeepHit._visible = true;
      char1._y = 1139;
      char1._x = -300;
      char2._x = -300;
      char3._x = -300;
      char4._x = -300;
      char5._x = -300;
   }
}
function init()
{
   initCampaignVars();
   trace("init()");
   _root.trc("init1 " + checkEvent(USED_TOOTH));
   if(!checkEvent(HAS_SEED))
   {
      char._x = 487;
      char._y = 844;
   }
}
function init2()
{
   _root.trc("init2()");
   if(char.avatar.checkEvent(REVEALED_CHUPACABRA))
   {
      setRevealedChupacabra();
   }
   else if(char.avatar.checkEvent(ANAYLZED_FUR) && !char.avatar.checkEvent(SEEKING_OUTCROP))
   {
      _root.trc("setAnalyzedFur");
      setAnalyzedFur();
   }
   else if(!char.avatar.checkEvent(HAS_SEED) && !char.avatar.checkEvent(DELIVERED_SEED))
   {
      _root.trc("setStart");
      setStart();
   }
   else if(!char.avatar.checkEvent(DELIVERED_SEED) && !char.avatar.checkEvent(ANAYLZED_FUR))
   {
      _root.trc("setNotdelivered");
      setNotDelivered();
   }
   else if(char.avatar.checkEvent(DELIVERED_SEED) && !char.avatar.checkEvent(ANAYLZED_FUR))
   {
      _root.trc("setEmpty");
      wonState();
   }
   else if(char.avatar.checkEvent(SEEKING_OUTCROP))
   {
   }
   if(!checkEvent(HAS_SEED))
   {
      char._x = 487;
      char._y = 844;
   }
   else
   {
      delete char2.onEnterFrame;
      delete char2.onEnterFrame;
      delete char2.onEnterFrame;
      delete char5.onEnterFrame;
   }
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationX = 4980;
   _root.camera.scene.char.avatar.FunBrain_so.data.CryptidMapType0_locationY = 6400;
   goat1.loadMovie("scenes/islandCryptid/assets/spottedGoat.swf");
   goat2.loadMovie("scenes/islandCryptid/assets/lightGoat.swf");
}
function wonState()
{
   char1.interaction = "chat";
   char1.q2 = "Hello.";
   char1.a2 = "How can I help you?";
   char1.q3 = "Can I borrow \nthe jeep again?";
   char1.a3 = "No problem. Just be \ncareful—the chupacabra \nis a monster you don't \nwant to mess with!";
   char1.q1 = "";
   char1.a1 = "";
}
function setRevealedChupacabra()
{
   char1.interaction = "phrase";
   char1.talkyText = "We tried, but \nthe Chupacabra just \ncan't be caught.";
}
function setNotDelivered()
{
   char1.onPress = function()
   {
      _root.manualSay(char1, "Please deliver the seed\nto my brother's farm.\nIt's north of here.");
   };
   char2._visible = false;
   char3._visible = false;
   char4._visible = false;
   char5._visible = false;
}
function setAnalyzedFur()
{
   char1.talkyText = "I've had enough of \nthat no-good chupacabra. \nI'm going to trap it!";
   char1.sayFunction = function()
   {
      char1.clickTarget(3000);
      _root.takeClick._visible = false;
      char.avatar.completeEvent(SEEKING_OUTCROP);
   };
   _root.takeClick._visible = true;
   char1.onPress();
   char2._visible = false;
   char3._visible = false;
   char4._visible = false;
   char5._visible = false;
}
function setStart()
{
   char1._xscale = -100;
   char._xscale = 100;
   _root.takeClick._visible = true;
   char4.interaction = "chat";
   char4.q1 = "";
   char4.q2 = "Are you ok?";
   char4.a2 = "I am now.";
   char4.q3 = "What happened to\nyour balloon?";
   char4.a3 = "Gretchen Grimlock did\nthis. She's dangerous!";
   char5.interaction = "chat";
   char5.q1 = "";
   char5.a1 = "";
   char5.q2 = "Do you know where I\ncan find the chupacabra?";
   char5.a2 = "If I were you, I'd stay\naway from the chupacabra.";
   char5.q3 = "I'm not afraid.";
   char5.a3 = "I guess I can't stop you. You\ncan borrow my jeep if you want.";
   char5.chatFunction2 = function()
   {
      getSeed();
   };
   char5.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char5.chatFunction3 = function()
   {
      getSeed();
      char5.sayFunction = function()
      {
         _root.manualSay(char5, "While you're out there, can \nyou deliver some seed to my brother? \nHis farm is north of here.");
         char5.sayFunction = function()
         {
            _root.manualSay(char, "No problem. Thanks!");
            char.sayFunction = function()
            {
               loadJeepScene();
            };
         };
      };
   };
   char2.interaction = "chat";
   char2.q1 = "";
   char2.q2 = "Hello.";
   char2.a2 = "What do you want?";
   char2.q3 = "Do you know where I\ncan find the chupacabra?";
   char2.a3 = "I'm not helping you fortune\nhunters anymore, sorry.";
   panChar = char;
   char.clickClipTarget(talkHit);
   talkHit.targetFunction = function()
   {
      this._parent.startSpeech1();
      delete this.targetFunction;
   };
}
function getSeed()
{
   if(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base")
   {
      seedSave = true;
      char.avatar.completeEvent(HAS_SEED);
   }
   else if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      seedSave = true;
      char.avatar.completeEvent(HAS_SEED, _root.island, gotSeed);
   }
   else
   {
      seedSave = true;
      char.avatar.completeEvent(HAS_SEED);
   }
}
function gotSeed()
{
   _root.trc("gotSeed");
   seedSave = true;
   if(sceneEnd)
   {
      changeScenes();
   }
}
function startSpeech1()
{
   _root.trc(this);
   panChar = char3;
   _global.setTimeout(mx.utils.Delegate.create(this, startSpeech2), 1000);
}
function startSpeech2()
{
   _root.manualSay(char3, "Sorry I crash-landed in your tree!");
   char3.sayFunction = function()
   {
      panChar = char1;
      _root.manualSay(char1, "We'll get you down in no time.");
      char1.sayFunction = function()
      {
         pushLadder();
      };
   };
}
function pushLadder()
{
   char1.action("push");
   _global.setTimeout(mx.utils.Delegate.create(this, donePush), 1000);
}
function donePush() /*: 5 */
{
   char1.action("stand");
   caurina.transitions.Tweener.addTween(ladder, {time: 1, _rotation: -32, transition: "easeInSine", onComplete: ladderDownTimer1});
}
function ladderDownTimer1()
{
   _global.setTimeout(mx.utils.Delegate.create(this, ladderDownTimer2), 500);
}
function ladderDownTimer2()
{
   panChar = char;
   _global.setTimeout(mx.utils.Delegate.create(this, ladderDown), 1000);
}
function ladderDown()
{
   char.clickClipTarget(talkHit2);
   _global.setTimeout(mx.utils.Delegate.create(this, farmerSonSpeech), 1000);
}
function farmerSonSpeech()
{
   char1._visible = char3._visible = false;
   _root.manualSay(char2, "All of these fortune hunters\nare scaring away our goats!\nIf they wander into open country,\nthe chupacabra will get them.");
   char2.sayFunction = function()
   {
      _root.takeClick._visible = false;
      panChar = char;
   };
}
function loadJeepScene()
{
   sceneEnd = true;
   jeepHit._visible = true;
   if(seedSave)
   {
      changeScenes();
   }
}
function changeScenes()
{
   char.clickClipTarget(jeepHit);
}
function setEvent1()
{
   char1.interaction = "chat";
   char1.q2 = "Hello.";
   char1.a2 = "Hello again.";
   char1.q3 = "Can I borrow\nthe jeep again?";
   char1.a3 = "No problem. Just be careful!\nThe chupacabra is a monster you\ndon't want to mess with!";
   char1.q1 = "";
   char1.a1 = "";
   char1.chatFunction3 = function()
   {
      loadJeepScene2();
   };
}
function loadJeepScene2()
{
   jeepHit._visible = true;
   char.clickClipTarget(jeepHit);
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4207656, "squint", "HunterGiveUp", 1, "PuertoRico_Farmer1", "bartenderPub", "PuertoRicoFarmer1", "farmerBoy", 1, 1, 1, "farmerBoy");
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "char1.";
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4207656, "squint", "farmerBoy", 1, "farmerBoy", "bartenderPub", "farmerBoy", "farmerBoy", 1, 1, 1, "farmerBoy");
   char2.avatar.nextFrame();
   char2.interaction = "phrase";
   char2.talkyText = "char2.";
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 15382937, 10853239, "casual", "pPharaoh", 1, "balloonPilate01", 1, "balloonPilate01", "balloonpilate01", 1, 1, "ballonPilate01", 1);
   char3.avatar.nextFrame();
   char3.interaction = "phrase";
   char3.talkyText = "char3.";
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 15382937, 10853239, "casual", "pPharaoh", 1, "balloonPilate01", 1, "balloonPilate01", "balloonpilate01", 1, 1, "ballonPilate01", 1);
   char4.avatar.nextFrame();
   char4.interaction = "statement";
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4207656, "squint", "HunterGiveUp", 1, "PuertoRico_Farmer1", "bartenderPub", "PuertoRicoFarmer1", "farmerBoy", 1, 1, 1, "farmerBoy");
   char5.avatar.nextFrame();
   helicopter.loadMovie("scenes/islandCryptid/assets/helicopter.swf");
   _root.trc("initChars " + char._x);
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
var baseGround = 1140;
var gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
var roomName = "Puerto Rico Dusty Farm";
var roomNo = 367;
var hasItems = false;
var SEEKING_OUTCROP = "cryptid_seekingOutcrop";
var DELIVERED_SEED = "cryptid_deliveredSeed";
var HAS_SEED = "cryptid_hasSeed";
var ANAYLZED_FUR = "cryptid_usedFur";
var USED_TOOTH = "cryptid_usedTooth";
var REVEALED_CHUPACABRA = "cryptid_revealedChupacabra";
var goat2WalkRange = new Object();
var seedSave = false;
var sceneEnd = false;
startup();
