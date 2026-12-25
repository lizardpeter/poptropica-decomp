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
   char1.createNPC(50, 250, 0, 0, "specific", 1, 1, 16441545, 10066329, "open", 384, "oldsherpa", "lc_tech1", "grandpa", "dadchar1", "astrofarmer", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 250, 0, 0, "specific", 0, 1, 9531729, 0, "squint", 345, "bangs1", "lc_mic", "sears1", "mthannie", "astroalien1", 1, "clipboard", "labcoat", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 16506827, 16106581, 1, 69, 1, "lc_mic", "lc_slayton", "lc_slayton", "hillary", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.walkMaxSpeed = 8;
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 13806194, 4536617, "squint", 73, 1, 1, "mtedison", "bluetie", "ss", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char4.walkMaxSpeed = 8;
   char4._visible = false;
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 10066329, 1, 131, "oldsherpa", 1, 9, "lc_alan", "lc_alan", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char5._visible = false;
   if(!char.avatar.checkEvent("moon_spokeToSlayton"))
   {
      char3._visible = false;
   }
   else
   {
      char3._visible = true;
      char3._x = charPoint1._x;
      char3.targetX = charPoint1._x;
   }
   if(char.avatar.checkEvent("moon_buzzerDeciphered"))
   {
      _root.trc(" EVENT: day 2 phase 2");
      char5._visible = true;
      char1.Static = true;
      char2.Static = true;
      char1._xscale = -100;
      char5.interaction = "phrase";
      if(!char.avatar.checkEvent("moon_alienCodeDeciphered"))
      {
         char5.talkyText = "Let's get to work!";
      }
      else
      {
      }
      char5.sayFunction = function()
      {
         _root.popup("Moon/decipher.swf", true, true, false);
      };
   }
   else
   {
      _root.trc(" EVENT: day 2 phase 2 - NOT");
   }
   _root.nextFrame();
}
function init()
{
   _root.convertToBitmap(mainScreen.cockPit, false);
   _root.convertToBitmap(surface.surface, true);
   char1.interaction = "phrase";
   char2.interaction = "phrase";
   char3.interaction = "phrase";
   char4.interaction = "phrase";
   if(!char.avatar.checkEvent("moon_salernoTeleported"))
   {
      if(!char.avatar.checkEvent("moon_spokeToSlayton"))
      {
         char1.talkyText = "Safety check's complete,\nbut I still need to do\na million other things!";
         char2.talkyText = "The space program's out of money,\nso we're stuck doing\nthe work of fifty people!";
         char1.targetFunction = CheckSays1;
         char2.targetFunction = CheckSays2;
         char1.sayFunction = CheckSlayton;
         char2.sayFunction = CheckSlayton;
      }
      else
      {
         char1.talkyText = "N.. not now, I'm busy.";
         char2.talkyText = "You better find\nsomething to calm\nHatcher's tummy!";
         char3.interaction = "chat";
         char3.q1 = "I -";
         char3.q2 = "What do -";
         char3.q3 = "Should I -";
         char3.a1 = "Never mind! What matters is who I am.\nI'm Flight Director Slayton,\nand I need a hand.";
         char3.a2 = "I need you to find something\nto calm that astronaut's stomach\nbefore he tosses his cookies!";
         char3.a3 = "Don't just stand there blabbering!\nGo help him!";
      }
   }
   else
   {
      _root.trc("salerno teleported");
      if(!char.avatar.checkEvent("moon_day2started"))
      {
         char1.talkyText = "Wow a transmission from\nan alien planet.\nThis changes everything.";
         char2.talkyText = "Great work!";
         char3.talkyText = "Spectacular job!\nI am going to recommend you\nfor future missions!";
         char4.talkyText = "You did our country proud!";
         char1.sayFunction = function()
         {
            char1._xscale = -100;
            _root.manualSay(char1, "Wait...\nWhat is that?");
            char1.sayFunction = function()
            {
               panChar = char;
               char1.talkyText = "Wait...\nWhat is that?";
               _root.takeClick._visible = false;
               _root.popup("Moon/bonusQuest.swf", true);
            };
         };
      }
      else if(char.avatar.checkEvent("moon_buzzerDeciphered"))
      {
         if(!char.avatar.checkEvent("moon_alienCodeDeciphered"))
         {
            char1.talkyText = "The one and only\nAlan Turing!\nHere at my work station!";
            char2.talkyText = "Alan Turing is a master\nat deciphering codes!";
            char3.talkyText = "Well, lets see\nwhat our distant friends\nhave to say.";
         }
         else
         {
            char1.talkyText = "Astonishing!";
            char2.talkyText = "Amazing!";
            char3.talkyText = "Perhaps our next mission\nwill be to follow\nin Salerno's footsteps.";
            char5.talkyText = "I commend you youngster,\nyou have quite a future \nin code breaking.";
            mainScreen.alienImages.gotoAndStop(6);
         }
      }
      else
      {
         char1.talkyText = "I can't wait to find\nout what those codes mean!";
         char2.talkyText = "Alan Turing will help us\ndecipher that transmission.\nI can't wait to know what it says!";
         char3.talkyText = "What are you waiting for?\nGo and find Alan Turing.\nHis expertise will help!";
      }
      mainScreen.gotoAndStop("empty");
   }
}
function init2()
{
   if(char.avatar.checkEvent("moon_buzzerDeciphered"))
   {
      char2.clickClipTarget(charPointd2);
      char3.clickClipTarget(charPointd1);
   }
   if(char.avatar.checkEvent("moon_salernoTeleported") && !char.avatar.checkItem(medalNum))
   {
      _root.takeClick._visible = true;
      FinalSequence();
   }
}
function CheckSays1()
{
   tech1talked = true;
   if(tech2talked == true)
   {
      _root.takeClick._visible = true;
   }
}
function CheckSays2()
{
   tech2talked = true;
   if(tech1talked == true)
   {
      _root.takeClick._visible = true;
   }
}
function CheckSlayton()
{
   if(tech1talked == true && tech2talked == true)
   {
      EnterSlayton();
   }
   else
   {
      _root.takeClick._visible = false;
   }
}
function EnterSlayton()
{
   delete char1.sayFunction;
   delete char2.sayFunction;
   delete char1.targetFunction;
   delete char2.targetFunction;
   _root.trc("EnterSlayton");
   _root.takeClick._visible = true;
   char3._visible = true;
   panChar = char3;
   char3.clickClipTarget(charPoint1);
   char3.reachedTargetFunction = function()
   {
      _root.manualSay(char3, "Why isn't anyone keeping\nan eye on Hatcher? He looks like\nhe's about to lose his lunch!");
      char3.sayFunction = function()
      {
         delete char3.sayFunction;
         panChar = char2;
         _root.manualSay(char2, "Sorry, sir.");
         char2.sayFunction = function()
         {
            delete char2.sayFunction;
            panChar = char1;
            _root.manualSay(char1, "We're doing our best, sir.");
            char1.talkyText = "N.. not now, I'm busy.";
            char2.talkyText = "You better find\nsomething to calm\nHatcher's tummy!";
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               panChar = char3;
               char3.clickClipTarget(PlayerApproachPoint(char3));
               char3.reachedTargetFunction = function()
               {
                  delete char3.reachedTargetFunction;
                  FacePlayer();
                  _root.manualSay(char3, "Who are you?");
                  char3.sayFunction = function()
                  {
                     delete char3.sayFunction;
                     _root.takeClick._visible = false;
                     panChar = char;
                     FacePlayer();
                     char3.interaction = "chat";
                     char3.q1 = "I -";
                     char3.q2 = "What do -";
                     char3.q3 = "Should I -";
                     char3.a1 = "Never mind! What matters is who I am.\nI'm Flight Director Slayton,\nand I need a hand.";
                     char3.a2 = "I need you to find something\nto calm that astronaut's stomach\nbefore he tosses his cookies!";
                     char3.a3 = "Don't just stand there blabbering!\nGo help him!";
                     char3.onPress();
                     char.avatar.completeEvent("moon_spokeToSlayton");
                  };
               };
            };
         };
      };
   };
}
function FinalSequence()
{
   char._xscale = -100;
   panChar = char3;
   char3.clickClipTarget(PlayerApproachPoint(char3));
   char3.reachedTargetFunction = function()
   {
      delete char3.reachedTargetFunction;
      _root.manualSay(char3, "You did good, kid.\nThanks for trying\nto bring her home.");
      char3.sayFunction = function()
      {
         delete char3.sayFunction;
         panChar = char1;
         _root.manualSay(char1, "We'll really miss her.");
         char1.sayFunction = function()
         {
            delete char1.sayFunction;
            panChar = char2;
            _root.manualSay(char2, "Others may have given\nup on space, but\nshe never stopped exploring.");
            char2.sayFunction = function()
            {
               panChar = camPoint1;
               screen1.gotoAndStop(2);
               char1.clickClipTarget(charPoint2);
               char1.reachedTargetFunction = function()
               {
                  delete char1.reachedTargetFunction;
                  _root.manualSay(char1, "Hey,\nI'm getting a transmission!");
                  char2.Static = true;
                  char1.Static = true;
                  char3.clickClipTarget(charPoint3);
                  char2.clickClipTarget(charPoint4);
                  char.clickClipTarget(charPoint5);
                  char1.sayFunction = function()
                  {
                     _root.manualSay(char1, "I'm putting it on the screen now!");
                     char1.sayFunction = function()
                     {
                        char._xscale = 100;
                        char1._xscale = 100;
                        char2._xscale = 100;
                        char3._xscale = 100;
                        delete char1.sayFunction;
                        panChar = camPoint2;
                        mainScreen.transmission.play();
                     };
                  };
               };
            };
         };
      };
   };
}
function Award()
{
   char1._xscale = 100;
   delete char1.sayFunction;
   _root.manualSay(char3, "She did it!\nShe really did it!");
   char3.sayFunction = function()
   {
      char4._visible = true;
      char4.clickClipTarget(PlayerApproachPoint(char4));
      panChar = char4;
      char4.reachedTargetFunction = function()
      {
         _root.manualSay(char3, "Director McNabb!");
         char3._xscale = 100;
         char2._xscale = 100;
         char1._xscale = 100;
         char._xscale = 100;
         char3.sayFunction = function()
         {
            delete char3.sayFunction;
            _root.manualSay(char4, "I'll tell you what she did.");
            char4.sayFunction = function()
            {
               _root.manualSay(char4, "That heroic woman\ngot people excited\nabout space again.");
               char4.sayFunction = function()
               {
                  _root.manualSay(char4, "The President just called and\npromised whatever money we need\nto keep the space program going.");
                  char4.sayFunction = function()
                  {
                     _root.manualSay(char4, "And for you,\na special commendation.");
                     char4.sayFunction = function()
                     {
                        panChar = char;
                        delete char4.sayFunction;
                        delete char2.sayFunction;
                        delete char1.sayFunction;
                        delete char3.sayFunction;
                        char1.interaction = "phrase";
                        char2.interaction = "phrase";
                        char3.interaction = "phrase";
                        char4.interaction = "phrase";
                        char1.talkyText = "Wow a transmission from\nan alien planet.\nThis changes everything.";
                        char2.talkyText = "Great work!";
                        char3.talkyText = "Spectacular job!\nI am going to recommend you\nfor future missions!";
                        char4.talkyText = "You did our country proud!";
                        char.avatar.getItem(medalNum);
                        _root.pickedItem = medalNum;
                        _root.popup("congratsBonus.swf", true);
                        _root.trc("OPENING CONGRATS POPUP");
                     };
                  };
               };
            };
         };
      };
   };
}
function startBonusQuest()
{
   _root.trc("CLOSE POPUP CALLED");
   QueryDay2();
}
function QueryDay2()
{
   panChar = char1;
   _root.manualSay(char1, "Wow a transmission from\nan alien planet.\nThis changes everything.");
   char1.sayFunction = function()
   {
      char1._xscale = -100;
      _root.manualSay(char1, "Wait...\nWhat is that?");
      char1.sayFunction = function()
      {
         char1.talkyText = "Wait...\nWhat is that?";
         panChar = char;
         _root.takeClick._visible = false;
         _root.popup("Moon/bonusQuest.swf", true);
      };
   };
}
function Day2SequenceStart()
{
   delete char1.sayFunction;
   _root.takeClick._visible = true;
   panChar = char1;
   char1.clickClipTarget(charPoint2);
   char1.reachedTargetFunction = function()
   {
      delete char1.reachedTargetFunction;
      panChar = char1;
      _root.manualSay(char1, "Another signal! I don't understand it,\nbut there are repeating patterns.\nIt must be a code of some kind.");
      char2.Static = true;
      char1.Static = true;
      char.clickClipTarget(charPoint3);
      char3.clickClipTarget(charPoint4);
      char2.clickClipTarget(charPoint5);
      char.reachedTargetFunction = function()
      {
         delete char.reachedTargetFunction;
         char._xscale = -100;
      };
      char2.reachedTargetFunction = function()
      {
         delete char.reachedTargetFunction;
         char2._xscale = -100;
      };
      char3.reachedTargetFunction = function()
      {
         delete char.reachedTargetFunction;
         char3._xscale = -100;
      };
      char1.sayFunction = function()
      {
         panChar = char3;
         _root.manualSay(char3, "Anyone know a good codebreaker?");
         char3.sayFunction = function()
         {
            panChar = char2;
            _root.manualSay(char2, "Actually... I think\nAlan Turing lives in a retirement\nvillage near Cape Carpenter.");
            char2.sayFunction = function()
            {
               panChar = char1;
               _root.manualSay(char1, "No one's seen him for years.\nHe never leaves home.");
               char1.sayFunction = function()
               {
                  panChar = char3;
                  _root.manualSay(char3, "That's about to change!\nSomeone needs to track down Alan Turing\nand get his help breaking this code.");
                  delete char1.sayFunction;
                  delete char2.sayFunction;
                  char3.sayFunction = function()
                  {
                     panChar = char;
                     char1._xscale = 100;
                     char2._xscale = -100;
                     char3._xscale = -100;
                     _global.setTimeout(Delegate.create(this, LookAround), 900);
                     _global.setTimeout(Delegate.create(this, LookAround), 1800);
                     _global.setTimeout(Delegate.create(this, Sigh), 2400);
                  };
               };
            };
         };
      };
   };
}
function Deciphered($num)
{
   _root.takeClick._visible = true;
   if(firstDecipher == true && !char.avatar.checkEvent("moon_alienCodeDeciphered"))
   {
      firstDecipher = false;
      _root.manualSay(char5, "Why, those are\nastral coordinates!");
      char5.sayFunction = function()
      {
         _root.manualSay(char5, "We should point our\nsatellites there and see\nif we get a signal.");
         char5.sayFunction = function()
         {
            delete char5.sayFunction;
            ShowAlienImage($num);
         };
      };
   }
   else
   {
      firstDecipher = false;
      _root.manualSay(char5, "Inputting coordinates to our satellites.");
      char5.sayFunction = function()
      {
         delete char5.sayFunction;
         ShowAlienImage($num);
      };
   }
}
function ShowAlienImage($num)
{
   mainScreen.alienImages.gotoAndStop(1 + $num);
}
function ImageReaction()
{
   char1.talkyText = "Astonishing!";
   char2.talkyText = "Incredible!";
   char3.talkyText = "Perhaps our next mission\nwill be to follow\nin Salerno's footsteps.";
   char5.talkyText = "Let's decipher another message!";
   _root.takeClick._visible = false;
   switch(imagesViewed)
   {
      case 0:
         _root.manualSay(char5, "Amazing!\nLet's keep going.");
         char5.sayFunction = function()
         {
            char5.sayFunction = function()
            {
               _root.popup("Moon/decipher.swf", true, true, false);
            };
         };
         break;
      case 1:
         _root.manualSay(char1, "Wow!");
         char1.sayFunction = function()
         {
            char5.sayFunction = function()
            {
               _root.popup("Moon/decipher.swf", true, true, false);
            };
         };
         break;
      case 2:
         _root.manualSay(char2, "Fascinating!\nLook at that!");
         char2.sayFunction = function()
         {
            char5.sayFunction = function()
            {
               _root.popup("Moon/decipher.swf", true, true, false);
            };
         };
         break;
      case 3:
         _root.takeClick._visible = true;
         _root.manualSay(char5, "Incredible!\nOur first look ever\nat an alien civilization.");
         char5.sayFunction = function()
         {
            delete char5.sayFunction;
            _root.manualSay(char3, "Maybe someday\nwe'll be able\nto see it in person.");
            char3.sayFunction = function()
            {
               char.avatar.completeEvent("moon_alienCodeDeciphered");
               _root.popup("Moon/bonusQuestFinish.swf", true);
               _root.takeClick._visible = false;
               char5.talkyText = "I commend you youngster,\nyou have quite a future \nin code breaking.";
               delete char5.sayFunction;
            };
         };
         break;
   }
   imagesViewed++;
}
function LookAround()
{
   if(char._xscale == 100)
   {
      char._xscale = -100;
   }
   else
   {
      char._xscale = 100;
   }
}
function Sigh()
{
   char._xscale = -100;
   _root.manualSay(char, "Fine, I'll do it.");
   char.action("sigh");
   char.sayFunction = function()
   {
      PlayerApproachPoint(char1);
      _root.manualSay(char1, "Here are all the readouts to decode.");
      char1.sayFunction = function()
      {
         _root.manualSay(char2, "He lives in the Shady Pines\nretirement village just to\nthe west of here. Good luck!");
         char2.sayFunction = function()
         {
            delete char1.sayFunction;
            delete char2.sayFunction;
            delete char3.sayFunction;
            _root.takeClick._visible = false;
            _root.pickedItem = alienCodesNum;
            _root.popup("getcard.swf");
            char.avatar.getItem(alienCodesNum);
            char.avatar.completeEvent("moon_day2started");
            char1.talkyText = "I can't wait to find\nout what those codes mean!";
            char2.talkyText = "Alan Turing will help us\nHe lives in the Shady Pines retirement village\njust to the west of here.";
            char3.talkyText = "What are you waiting for?\nGo and find Alan Turing.\nHis expertise will help!";
            char4.talkyText = "An alien code,\nhow fascinating!";
         };
      };
   };
}
function PlayerApproachPoint($char)
{
   this.createEmptyMovieClip("approachPoint", this.getNextHighestDepth());
   approachPoint._y = char._y;
   if($char._x < char._x)
   {
      approachPoint._x = char._x - 100;
   }
   else
   {
      approachPoint._x = char._x + 100;
   }
   return approachPoint;
}
function FacePlayer()
{
   if(char3._x < char._x)
   {
      _root.trc("facing left");
      char3._xscale = -100;
      char._xscale = 100;
   }
   else
   {
      _root.trc("facing right");
      char3._xscale = 100;
      char._xscale = -100;
   }
}
thisIsMissionControl = true;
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
baseGround = 477;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Mission Control Int";
roomNo = 665;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
var talkTo = 0;
var talks = 0;
var firstDecipher = true;
var tech1talked = false;
var tech2talked = false;
var slaytonEntered = false;
var imagesViewed = 0;
