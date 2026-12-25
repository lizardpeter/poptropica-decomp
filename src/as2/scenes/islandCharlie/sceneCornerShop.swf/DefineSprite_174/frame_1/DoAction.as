function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "casual", 6, "beardmed1", "wkshop", "bald", "wkshop", "birthday_3", 1, 1, "wkshop", 1);
   char1.avatar.nextFrame();
   char1._xscale = -100;
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, 1, 16441545, 16106581, "open", 386, 1, "wktwn01", "wktwn01", "wktwn01", 13, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3._visible = false;
   char4.createNPC(0, 0, 0, 0, "specific", 0, 1, 9531729, 0, "open", 19, 1, 1, "wktwn02", "wktwn02", "frenchpol1", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char4._visible = false;
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 5323563, "open", 2, 1, "wktwn03", 10, "wktwn03", "gsrathlet02", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char5._visible = false;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("charlie_foundCoin") && !char.avatar.checkItem(silverCoinNum) && !char.avatar.checkEvent("charlie_charlieGotTicket"))
   {
      char.avatar.getItem(silverCoinNum);
   }
   if(char.avatar.checkEvent("charlie_charlieGotTicket"))
   {
      if(char.avatar.checkEvent("charlie_escapedCrowd"))
      {
         char1.interaction = "phrase";
         char1.talkyText = "Another golden ticket found!\nI wish I didn't sell that last candy bar\nand kept it for myself!";
         char2._visible = false;
      }
      else
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(charPoint1);
         enterTownsFolk();
      }
   }
   else if(!char.avatar.checkItem(silverCoinNum))
   {
      char1.interaction = "phrase";
      char1.talkyText = "If you haven't \ngot any money,\nthen scram!";
      char2._visible = false;
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "You see anything you'd like?";
      char2.interaction = "none";
      savedPress = char2.onPress;
      createEmptyMovieClip("waitClip", getNextHighestDepth());
      char2.avatar.mouthFrame = "mtTwain";
      char2.avatar.head.mouth.gotoAndStop("mtTwain");
      char2.avatar.head.eyes.pupils.gotoAndStop("up");
      char2.onPress = function()
      {
         char2._xscale = -100;
         char2.avatar.mouthFrame = "mtTwain";
         char2.avatar.head.mouth.gotoAndStop("mtTwain");
         char2.avatar.head.eyes.pupils.gotoAndStop("down");
         waitClip.wait = 0;
         waitClip.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 45)
            {
               delete this.onEnterFrame;
               if(char._x < char2._x)
               {
                  char2._xscale = 100;
               }
               _root.manualSay(char2, "I'd love a\nWonka bar.\nJust one.");
               char2.sayFunction = function()
               {
                  char2._xscale = 100;
                  char2.avatar.head.eyes.pupils.gotoAndStop("up");
               };
            }
         };
      };
   }
   delete char3.onRollOver;
   delete char3.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
   delete char5.onRollOver;
   delete char5.onPress;
}
function init2()
{
}
function useCoin()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(charPoint1);
   charPoint1.targetFunction = function()
   {
      char._xscale = 100;
      char2._xscale = -100;
      _root.manualSay(char, "Here you go.");
      char.sayFunction = function()
      {
         char2.avatar.mouthFrame = "wkcharlie";
         char2.avatar.head.mouth.gotoAndStop("wkcharlie");
         _root.manualSay(char2, "Thanks!");
         char.avatar.deleteItem(silverCoinNum);
         char2.sayFunction = function()
         {
            char2.clickClipTarget(charPoint2);
            char2.reachedTargetFunction = function()
            {
               delete char2.reachedTargetFunction;
               char2._xscale = 100;
               panChar = char2;
               _root.manualSay(char2, "One Wonka's\nWhipple-Scrumptious\nFudgemallow delight,\nplease.");
               char2.sayFunction = function()
               {
                  _root.manualSay(char1, "Here you are.");
                  char1.sayFunction = function()
                  {
                     char2.clickClipTarget(charPoint3);
                     char2.reachedTargetFunction = function()
                     {
                        char2._xscale = -100;
                        _root.manualSay(char2, "I can't look.\nCan you open it?");
                        char2.action("tossup");
                        char2.sayFunction = function()
                        {
                           delete char1.sayFunction;
                           delete char2.sayFunction;
                           delete char2.reachedTargetFunction;
                           _root.popup("Charlie/chocolateBar.swf", true, true, true);
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function enterTownsFolk()
{
   char._xscale = 100;
   char.avatar.completeEvent("charlie_charlieGotTicket");
   _root.manualSay(char2, "Really?!\nCould it be?\nWe found a golden ticket!");
   char2._xscale = -100;
   char2.action("celebrate");
   char1.interaction = "phrase";
   char1.talkyText = "Another golden ticket found!\nI wish I didn't sell that last candy bar\nand kept it for myself!";
   char2.sayFunction = function()
   {
      char3._visible = true;
      char4._visible = true;
      char5._visible = true;
      panChar = char3;
      _root.manualSay(char3, "How did he\nmanage it?");
      char._xscale = -100;
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "Twenty bars a day\nI've been buying!");
         char3.sayFunction = function()
         {
            panChar = char4;
            char4.clickClipTarget(charPoint4);
            char4.reachedTargetFunction = function()
            {
               _root.manualSay(char4, "I'll give you fifty dollars for it.\nAnd a new bicycle.\nWhat do you say?");
               char4.sayFunction = function()
               {
                  delete char4.sayFunction;
                  delete char4.reachedTargetFunction;
                  panChar = char5;
                  char5.clickClipTarget(charPoint4);
                  char5.reachedTargetFunction = function()
                  {
                     delete char5.reachedTargetFunction;
                     char4.action("hurt");
                     char4.jumping = true;
                     char4.charState = "jump";
                     char4.hurting = true;
                     char4.ground = baseGround;
                     char4.Static = true;
                     char4.vSpeed = -6;
                     char4.speed = 10;
                     char4.avatar.onEnterFrame = Delegate.create(this, updateCoords, char4);
                     _root.manualSay(char5, "Fifty?\nI'll give you five hundred\ndollars for it!");
                     char5.sayFunction = function()
                     {
                        panChar = char;
                        char._xscale = 100;
                        _root.manualSay(char, "Run, Charlie!\nI'll stop them!");
                        char.sayFunction = function()
                        {
                           _root.manualSay(char2, "They're blocking the way!");
                           char2.sayFunction = function()
                           {
                              delete char2.sayFunction;
                              delete char1.sayFunction;
                              char2.onPress = function()
                              {
                                 _root.manualSay(char2, "Clear the way\nfor me to escape!");
                              };
                              delete char2.sayFunction;
                              doorExit.desc = ["CityChase", 269, 613];
                              char2.interaction = "none";
                              char._xscale = -100;
                              _root.takeClick._visible = false;
                              char2.followPlayer(char);
                              floor2Platform.id = null;
                              char.avatar.onEnterFrame = shovePeople;
                              doorExit._visible = false;
                           };
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function updateCoords($char)
{
   $char.targetX = $char._x;
   $char.targetY = $char._y;
}
function shovePeople() /*: 5 */
{
   for(var _loc3_ = 3; _loc3_ <= 5; _loc3_++)
   {
      if(_root.camera.scene.char.avatar.hit.hitTest(_root.camera.scene["char" + _loc3_]))
      {
         _root.trc("hit!");
         _root.camera.scene["char" + _loc3_].action("hurt");
         _root.camera.scene["char" + _loc3_].jumping = true;
         _root.camera.scene["char" + _loc3_].charState = "jump";
         _root.camera.scene["char" + _loc3_].hurting = true;
         _root.camera.scene["char" + _loc3_].ground = baseGround;
         _root.camera.scene["char" + _loc3_].Static = true;
         _root.camera.scene["char" + _loc3_].vSpeed = -5;
         _root.camera.scene["char" + _loc3_].speed = 10;
         _root.camera.scene["char" + _loc3_].avatar.onEnterFrame = Delegate.create(this, updateCoords, _root.camera.scene["char" + _loc3_]);
      }
      if(_root.camera.scene["char" + _loc3_]._x > 990)
      {
         _root.camera.scene["shoved" + _loc3_] = true;
      }
   }
   if(shoved3 == shoved4 == shoved5 == true)
   {
      _root.trc("SHOVED");
      char._xscale = 100;
      _root.manualSay(char, "Run, Charlie!");
      delete char.sayFunction;
      delete char2.sayFunction;
      _root.camera.scene.char2.followPlayer(char2);
      _root.camera.scene.char2.clickClipTarget(_root.camera.scene.doorExit);
      _root.camera.scene.char2.reachedTargetFunction = function()
      {
         _root.camera.scene.char2._visible = false;
         _root.camera.scene.doorExit._visible = true;
         for(var _loc3_ = 3; _loc3_ <= 5; _loc3_++)
         {
            _root.camera.scene["char" + _loc3_].clickClipTarget(_root.camera.scene.doorExit);
            _root.camera.scene["char" + _loc3_].reachedTargetFunction = function()
            {
               _root.trc("To door: " + this);
               this._visible = false;
            };
         }
      };
      delete _root.camera.scene.char.avatar.onEnterFrame;
   }
}
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
baseGround = 730;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "CornerShop";
roomNo = 718;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
var shoved3 = false;
var shoved4 = false;
var shoved5 = false;
var savedPress;
