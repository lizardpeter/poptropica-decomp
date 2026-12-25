function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car", getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 0, 0, 0, "specific", 1, "norm", 13806194, 4470824, "open", 1, 1, "explorer", "SRstudent01", 13, 2, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, "norm", 16441545, 16106580, "casual", 9, 1, 1, "SRstudent02", "SRgirl", 4, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 0, 0, 0, "specific", 1, "norm", 16703704, 0, "open", 15, "SRstudent04", 1, 7, 26, "franklin", 1, 1, 1, "SRdad");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, "norm", 9531728, 5257770, "open", "teethGrin1", "freckles", 1, 16, "dinerWaitress", "pinkSkirt", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 100, 0, 0, "specific", 0, "norm", 16441545, 15764267, "open", 22, "freckles", 1, 6, 9, 6, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4470824, "open", 14, 1, "SRsilva", "SRsilva", "SRsilva", "frenchman", 1, 1, 1, 1);
   char6.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4470824, "open", 6, 1, "SRsilva", "SRsilva", "SRsilva", "frenchman", 1, 1, 1, 1);
   char9.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 0, "norm", 7686703, 0, "casual", "SRcj", "SRmom", 1, "SRmom", "SRcj", "SRmom", 1, 1, "necklace", 1);
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "norm", 7686703, 0, "casual", "montgomery", 1, 1, 6, "SRdad", "jefferson", 1, 1, 1, "SRdad");
   char8.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1.interaction = char2.interaction = char3.interaction = char4.interaction = char5.interaction = char7.interaction = "phrase";
   char1.talkyText = "If C.J. doesn’t show up,\nI finally have a chance to win\nfirst prize!";
   char2.talkyText = "It’s amazing, but true:\nif you rub a balloon on your\nhair, it’ll stick to your head!";
   char3.talkyText = "C.J. told me she was going\nto do something really BIG for\nthis year’s science fair! But\nshe wouldn’t tell me WHAT!";
   char4.talkyText = "I hate how C.J. wins every\nyear, but I always love seeing\nher science projects!";
   char5.talkyText = "My project would have\nbeen much better if we’d been given\nmore time to work on it.";
   char6.interaction = "chat";
   char6.q1 = "Who are you?";
   char6.a1 = "I'm Mr. Silva,\nthe science teacher.";
   char6.q2 = "Is everything all right?";
   char6.a2 = "The science fair is about\nto start and my star pupil\nhasn’t arrived!";
   char6.q3 = "Do you think she’s\njust running late?";
   char6.a3 = "She’s won the science fair three\nyears in a row. She wouldn’t\nmiss it for the world!";
   char7.talkyText = "C.J. must be on her way.\nShe plans her whole year\naround the science fair!";
   char8.interaction = "chat";
   char8.q1 = "Where is C.J.?";
   char8.a1 = "I'm not sure, but\nshe should be here soon.";
   char8.q2 = "What kind of project\nis she bringing?";
   char8.a2 = "C.J. said she had an amazing\nproject this year. She never let us\nin her room to see what she was\nworking on!";
   char8.q3 = "Can I help with anything?";
   char8.a3 = "Why don't you run over\nto our apartment and check\non C.J. We live on Avenue A.";
   char8.askFunction3 = function()
   {
      char.avatar.completeEvent("shrink_gotAddress");
   };
   squid.onRollOver = _root.useArrow;
   squid.onRelease = buttonClick;
   balloon.onRollOver = _root.useArrow;
   balloon.onRelease = buttonClick;
   volcano.onRollOver = _root.useArrow;
   volcano.onRelease = buttonClick;
   rocket.onRollOver = _root.useArrow;
   rocket.onRelease = buttonClick;
   char9.talkHeight = 40;
   if(char.avatar.checkEvent("shrink_capturedSilva"))
   {
      bgVector.exhibit1.gotoAndStop(2);
      char6.avatar.createSpecificParts(0, "norm", 7686703, 0, "casual", "SRcj", 1, 1, "SRcj", "SRcj", "astroChance", 1, 1, "SRcj", 1);
      char6.avatar.setParts();
      char6._xscale *= -1;
      char9._xscale = -20;
      char9._yscale = 20;
      if(!char.avatar.checkItem(medalNum))
      {
         takeClick._visible = true;
         panChar = char9;
         char6.sayFunction = function()
         {
            char9.sayFunction = function()
            {
               panChar = char;
               _root.pickedItem = medalNum;
               char.avatar.getItem(medalNum);
               _root.popup("congrats.swf");
               setEndDialog();
               takeClick._visible = false;
               delete this.sayFunction;
            };
            _root.manualSay(char9, "I’m finally famous! Yahoo!");
            delete this.sayFunction;
         };
         if(char6._x < char._x)
         {
            char6._xscale = -100;
         }
         else
         {
            char6._xscale = 100;
         }
         _root.manualSay(char6, "I couldn’t have done it\nwithout your help.");
      }
      else
      {
         setEndDialog();
      }
   }
   else
   {
      char9._visible = false;
   }
   _root.makeBackground();
}
function init2()
{
}
function buttonClick()
{
   switch(this)
   {
      case squid:
         squid.play();
         break;
      case balloon:
         balloon.bString._visible = false;
         balloon.onEnterFrame = balloonEF;
         break;
      case volcano:
         volcano.play();
         break;
      case rocket:
         if(rocket._currentframe == 1)
         {
            rocket.play();
            this.onEnterFrame = rocketEF;
         }
         break;
   }
}
function balloonEF() /*: 8 */
{
   var _loc3_ = {x: char.avatar.head._x + 70, y: char.avatar.head._y};
   char.avatar.head.localToGlobal(_loc3_);
   var _loc5_ = (_loc3_.x - _root.camera._x - _root._x - this._x) * followEase;
   var _loc4_ = (_loc3_.y - _root.camera._y - _root._y - this._y) * followEase;
   this._x += _loc5_;
   this._y += _loc4_;
}
function rocketEF()
{
   switch(rocket._currentframe)
   {
      case 104:
         char4.action("duck");
         break;
      case 114:
         char4.action("stand");
         char5.action("duck");
         break;
      case 123:
         char5.action("stand");
         break;
      case 172:
         char4.action("duck");
         break;
      case 190:
         char4.action("stand");
         char5.action("duck");
         break;
      case 204:
         char5.action("stand");
         char6.action("duck");
         break;
      case 216:
         char6.action("stand");
         char7.action("duck");
         char8.action("duck");
         break;
      case 235:
         char7.action("stand");
         char8.action("stand");
         delete this.onEnterFrame;
         break;
   }
}
function setEndDialog()
{
   char1.talkyText = "I got it right five\ntimes in a row!";
   char2.talkyText = "I wonder what else\nI could get to stick\non my head?";
   char3.talkyText = "I'm going to do the\nsame project next year!";
   char4.talkyText = "Next stop: The Moon!";
   char5.talkyText = "Now I've got a whole\nyear to think of something\neven better!";
   char6.interaction = "phrase";
   char6.talkyText = "I couldn’t have done it\nwithout your help.";
   char7.talkyText = "Thank you so much for\nhelping our daughter.";
   char8.interaction = "phrase";
   char8.talkyText = "We're so proud!";
   char9.interaction = "phrase";
   char9.talkyText = "I’m finally famous!\nYahoo!";
}
baseGround = 676;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "School Cafetorium";
roomNo = 469;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
var followEase = 0.25;
_root.makeBackdrop();
_root.makeForeground();
_root.loadSceneChars(9);
