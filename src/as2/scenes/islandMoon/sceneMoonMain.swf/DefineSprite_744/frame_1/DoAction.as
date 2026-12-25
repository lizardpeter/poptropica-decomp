function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandMoon/assets/sharedContent.swf");
}
function initEyeColor()
{
   cookie = char.avatar.FunBrain_so.data;
   if(cookie.userData.moonData.eyeColor)
   {
      _root.trc("SO COOKIE: " + cookie.userData.moonData.eyeColor);
      EyeColor(cookie.userData.moonData.eyeColor, true);
   }
   eyeColorNum = cookie.userData.moonData.eyeColor;
}
function radioSquak($message)
{
   radioPopup.show(playerLook, $message);
}
function SuitUp()
{
   char.avatar.facialFrame = "lc_astronaut";
   char.avatar.overshirtFrame = "lc_astronaut2";
   char.avatar.pantsFrame = "directord";
   char.avatar.overpantsFrame = 1;
   char.avatar.marksFrame = "lc_astronaut";
   char.avatar.packFrame = "lc_astronaut";
   char.avatar.savePartsToSO();
   char.avatar.loadPart("facial", "lc_astronaut");
   char.avatar.loadPart("overshirt", "lc_astronaut2");
   char.avatar.loadPart("pants", "directord");
   char.avatar.loadPart("overpants", 1);
   char.avatar.loadPart("marks", "lc_astronaut");
   char.avatar.loadPart("pack", "lc_astronaut");
}
function HelmetOn()
{
   SuitUp();
}
function HelmetOff()
{
   char.avatar.facialFrame = "lc_mic";
   char.avatar.savePartsToSO();
   char.avatar.loadPart("facial", "lc_mic");
}
function EyeColor($colorNum, $instant) /*: 6 5 4 */
{
   if($instant == false)
   {
      cookie = char.avatar.FunBrain_so.data;
      if(!cookie.userData)
      {
         cookie.userData = new Object();
      }
      if(!cookie.userData.moonData)
      {
         cookie.userData.moonData = new Object();
      }
      cookie.userData.moonData.eyeColor = $colorNum;
      char.avatar.setUserField("moonData", cookie.userData.moonData);
      cookie.MOON_eyeColor = cookie.userData.moonData.eyeColor;
   }
   var _loc2_ = undefined;
   switch($colorNum)
   {
      case 1:
         _loc2_ = 11356758;
         break;
      case 2:
         _loc2_ = 11366436;
         break;
      case 3:
         _loc2_ = 0;
         break;
      case 4:
         _loc2_ = 6004322;
         break;
      case 5:
         _loc2_ = 5992665;
         break;
      case 6:
         _loc2_ = 9785049;
         break;
   }
   if($instant == false)
   {
      com.greensock.TweenLite.to(_root.camera.scene.char.avatar.head.eyes.pupils, 1, {tint: _loc2_});
   }
   else
   {
      com.greensock.TweenLite.to(_root.camera.scene.char.avatar.head.eyes.pupils, 0, {tint: _loc2_});
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 10066329, 1, 384, "mthbonsaiwoman", 1, "mtferris", "lc_gordon", "conworker1", 1, 1, "1 ", 1);
   char1.avatar.nextFrame();
   char1._xscale = -100;
   char1.interaction = "phrase";
   char1.talkyText = "In my day, thousands of people\ncame to see a space launch.\nFolks just aren't interested anymore.";
   char2.createNPC(0, 100, 0, 0, "specific", 0, 1, 16703704, 16362008, 1, 221, "astroprincess", "lc_touristfemale", 1, "lc_tourist", "conworker1", 1, 1, "1", 1);
   char2.avatar.nextFrame();
   char2._xscale = -100;
   char2.interaction = "phrase";
   char3.createNPC(0, 250, 0, 0, "specific", 1, 1, 16703704, 5323563, 1, 136, "beardmed2", "lc_touristmale", 1, "lc_tourist", "conworker1", 1, 1, "1", 1);
   char3.avatar.nextFrame();
   char3.interaction = "phrase";
   char4.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 16362008, 1, 126, "freckles", 1, "sponsorcitygirl", 1, "girlskirt4", 1, 6, "sears2", 1);
   char4.avatar.nextFrame();
   char4._xscale = -100;
   char4.interaction = "phrase";
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 4536617, 1, 14, "lc_boy", "lc_boy", "sponsor_kk_bully04", "lc_boy", "pantstv", 1, 1, 1, "lc_boy");
   char5.avatar.nextFrame();
   char5.interaction = "phrase";
   if(!char.avatar.checkEvent("moon_salernoTeleported"))
   {
      char4.talkyText = "What a boring vacation.\nI wanted to go to the beach.";
      char5.talkyText = "Who cares about watching\nsome dumb space launch?";
      char3.talkyText = "Isn't this great?!\nThe very last space mission\nand we're here for the launch!";
      char2.talkyText = "It's so exciting to be a part\nof history in the making!\nJust look how thrilled the children are!";
   }
   else
   {
      char4.talkyText = "I'd still rather go to the beach.";
      char5.talkyText = "Well...\nouter space is pretty cool,\nI guess.";
      char3.talkyText = "I can't believe it. The most\nimportant event in human history,\nand we were right here!";
      char2.talkyText = "Is it true?  Did we\nreally make contact with\nan alien civilization?";
   }
   _root.nextFrame();
}
function init()
{
   if(!char.avatar.checkEvent("moon_day2started"))
   {
      bgVector.bus._visible = false;
      busExit._visible = false;
      _root.makeBackground();
   }
   if(char.avatar.checkEvent("moon_reachedMoon") && !char.avatar.checkItem(1029))
   {
      char.loadScene("LandingSite", 595, 670);
      return;
   }
   if(!char.avatar.checkEvent("moon_spokeToSlayton"))
   {
      gingerAle.onRollOver = _root.useArrow;
      gingerAle.onRelease = function()
      {
         char.clickClipTarget(gingerAle);
         gingerAle.targetFunction = function()
         {
            _root.manualSay(char1, "Hands off my fizzy\ndrink, youngster! It calms\nthis old astro-flyer's tummy.");
         };
      };
      lunarRock.onRollOver = _root.useArrow;
      lunarRock.onRelease = function()
      {
         char.clickClipTarget(lunarRock);
         lunarRock.targetFunction = function()
         {
            _root.manualSay(char1, "That's a little keep-sake\nfrom my last mission.\nNot that anyone cares anymore.");
         };
      };
   }
   else
   {
      lunarRock._visible = false;
      pic1._visible = false;
      pic2._visible = false;
      pic3._visible = false;
      bgVector.pic1._visible = false;
      bgVector.pic2._visible = false;
      bgVector.pic3._visible = false;
      char1._visible = false;
      _root.makeBackground();
      if(!char.avatar.checkItem(gingerAleNum))
      {
         gingerAle.onRollOver = _root.useArrow;
         gingerAle.onRelease = function()
         {
            char.clickClipTarget(gingerAle);
            gingerAle.targetFunction = function()
            {
               gingerAle._visible = false;
               _root.pickedItem = gingerAleNum;
               _root.popup("getcard.swf");
               char.avatar.getItem(gingerAleNum);
            };
         };
      }
      else
      {
         gingerAle._visible = false;
      }
   }
}
function init2()
{
   _global.setTimeout(Delegate.create(this, TakePhoto), 4000 + random(4000));
}
function TakePhoto()
{
   if(random(2) == 1)
   {
      char2.action("takePhoto");
   }
   else
   {
      char3.action("takePhoto");
   }
   _global.setTimeout(Delegate.create(this, TakePhoto), 4000 + random(4000));
}
medalNum = 1029;
gingerAleNum = 470;
radioHeadsetNum = 471;
noteBookNum = 472;
photoAlbumNum = 473;
manualNum = 474;
gravityBootsNum = 475;
deviceNum = 476;
keyCardNum = 477;
alienCodesNum = 478;
loadSharedContent();
_root.createEmptyMovieClip("dContainer", _root.getNextHighestDepth());
var slaytonLook = "1,16506827,16106581,13152930,70,1,1,hillary,4,lc_slayton,lc_slayton,69,1,1,lc_mic,1,1,none:";
var turingLook = "1,16703704,10066329,13349804,66,1,oldsherpa,lc_alan,4,lc_alan,9,131,1,1,1,1,1,none:";
var playerLook = new entity.character.Look();
if(!thisIsMissionControl)
{
   var look = slaytonLook.split(",");
}
else
{
   var look = turingLook.split(",");
}
playerLook.__set__fullLook(look);
var radioPopup = new CharacterDialog(_root.dContainer, "popups/Moon/dialog.swf");
var _eventManager = new EventManager();
radioPopup.hideWait = 3000;
_eventManager.add(_root.camera.scene.radioPopup, "RadioDialog", "Complete", Delegate.create(this, radioOver));
trace("EventManager :: " + _eventManager);
var eyeColorNum;
baseGround = 1644;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 664;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
