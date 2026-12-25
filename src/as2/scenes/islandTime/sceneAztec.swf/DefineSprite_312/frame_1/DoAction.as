function init()
{
   if(char.avatar.checkItem(29))
   {
      char10.interaction = "phrase";
      char10.talkyText = "You'll make a good\nwarrior with that mask.";
      char10.avatar.itemFrame = 1;
      char10.avatar.setParts();
   }
   else
   {
      char10.interaction = "phrase";
      char10.talkyText = "I'm too old for this!\nYou're young. Here,\ntake my warrior mask.";
      char10.sayFunction = function()
      {
         char10.avatar.itemFrame = 1;
         char10.avatar.setParts();
         char.avatar.getItem(29);
         _root.pickedItem = 29;
         _root.popup("getcard.swf");
         char10.talkyText = "You'll make a good\nwarrior with that mask.";
         char10.sayFunction = null;
      };
   }
   createEmptyMovieClip("guardCheck", getNextHighestDepth());
   if(char.avatar.facialFrame == "aztecMask")
   {
      delete guardCheck.onEnterFrame;
      char4.id = null;
      char9.id = null;
      char4.interaction = "phrase";
      char9.interaction = "phrase";
      char9.talkyText = "I like your mask.";
      if(char.avatar.checkItem(30))
      {
         char4.avatar.facialFrame = 1;
         char4.avatar.setParts();
         char4.talkyText = "You can keep that\nweird mask I gave you.";
      }
      else
      {
         char4.talkyText = "Hello, fellow warrior!\nCheck out this\ncool mask I found!";
         char4.sayFunction = function()
         {
            char4.avatar.facialFrame = 1;
            char4.avatar.setParts();
            char.avatar.getItem(30);
            _root.pickedItem = 30;
            _root.popup("getcard.swf");
            char4.talkyText = "You can keep that\nweird mask I gave you.";
            char4.sayFunction = null;
         };
      }
   }
   else
   {
      guardCheck.onEnterFrame = function()
      {
         if(Math.abs(char._x - char4._x) < 200 && char._x > char4Start - 500 && char._x < char4Start + 500 && !char.hurting && char._y > 1450)
         {
            char4.targetX = char._x;
            char4.targetVer = true;
            char4.avatar.head.mouth.gotoAndStop("angry");
         }
         else if(Math.abs(char._x - char4._x) < 250 && char4.charState == "stand" && char._y > 1450)
         {
            char4.action("stomp");
         }
         else if(!char4.targetVer)
         {
            char4.targetX = char4Start;
            char4.targetVer = true;
         }
         if(Math.abs(char._x - char9._x) < 200 && char._x > char9Start - 500 && char._x < char9Start + 500 && !char.hurting && char._y > 1450)
         {
            char9.targetX = char._x;
            char9.targetVer = true;
            char9.avatar.head.mouth.gotoAndStop("angry");
         }
         else if(Math.abs(char._x - char9._x) < 250 && char9.charState == "stand" && char._y > 1450)
         {
            char9.action("stomp");
         }
         else if(!char9.targetVer)
         {
            char9.targetX = char9Start;
            char9.targetVer = true;
         }
      };
      char4.id = "hit";
      char4.funcName = "enemyHit";
      char4.hitSpin = -12;
      char4.hitVSpeed = -10;
      char4.hitSpeed = 15;
      char9.id = "hit";
      char9.funcName = "enemyHit";
      char9.hitSpin = -12;
      char9.hitVSpeed = -10;
      char9.hitSpeed = 15;
      char4.hit._yscale = 400;
      char9.hit._yscale = 400;
      char4.interaction = "phrase";
      char4.talkyText = "Aaaargh!";
      char9.interaction = "phrase";
      char9.talkyText = "Aaaargh!";
      if(char.avatar.checkItem(30))
      {
         char4.avatar.facialFrame = 1;
         char4.avatar.setParts();
      }
   }
   if(char.avatar.checkItem(25))
   {
      char2.q3 = "<FONT COLOR='#015201'>I have the sun stone piece!</FONT>";
      char2.a3 = "Thank you! We will\nremember you forever!";
      char2.chatFunction3 = function()
      {
         char2.sayFunction = function()
         {
            completed = true;
            char.avatar.completeEvent("returnedSunstone");
            char.avatar.deleteItem(25);
            _root.pickedItem = 25;
            _root.giveTarget = char2;
            _root.popup("givecard.swf");
            char2.giveFunction = function()
            {
               sunstone.gotoAndPlay(2);
               char2.action("celebrate");
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char2.interaction = "chat";
            char2.q2 = "Tell me about the sun stone?";
            char2.a2 = "It is dedicated to the\nsun god Tonatiuh, who\nkeeps us from catastrophe.";
            char2.q3 = "Is there anything\nelse you need?";
            char2.a3 = "You've restored the sun stone!\nWhat else could I need?";
            char2.sayFunction = null;
            init();
         };
         char2.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedSunstone"))
   {
      completed = true;
      sunstone.nextFrame();
      char7.talkyText = "Thank you for bringing\npeace to our queen.";
      char3.interaction = "phrase";
      char3.talkyText = "Thank you for\nrestoring the sun stone!";
      char5.talkyText = "Thank you! The\ngods are pleased!";
      char2.interaction = "chat";
      char2.q2 = "Tell me about the sun stone.";
      char2.a2 = "It is dedicated to the\nsun god Tonatiuh, who\nkeeps us from catastrophe.";
      char2.q3 = "Is there anything\nelse you need?";
      char2.a3 = "You've restored the sun stone!\nWhat else could I need?";
   }
   createEmptyMovieClip("griefCheck", getNextHighestDepth());
   griefCheck.onEnterFrame = function()
   {
      if(Math.random() * 31 * 2 < 1 && !char2.engaged && !completed)
      {
         char2.action("grief");
      }
   };
   createEmptyMovieClip("cryCheck", getNextHighestDepth());
   cryCheck.onEnterFrame = function()
   {
      if(Math.random() * 31 * 2 < 1 && !char3.engaged && !completed)
      {
         char3.action("cry");
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 300, 0, 0, "specific", 1, norm, 15842911, 5586989, "squint", "rat", "beardShort4", 1, "spanishcon", "spanishcon", "spanishcon", 1, "spansword");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, norm, 13274191, 0, "squint", 14, 1, 1, "aztecKing", "bare", "aztecKing", "aztecCape", 1, "aztecKing", "aztecKing");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, norm, 13274191, 0, "open", 10, 1, 1, "aztecQueen", "aztecQueen", "aztecQueen", 1, 1, "aztecQueen", "aztecQueen");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, norm, 13274191, 0, "squint", 14, 1, "hillary", "aztecWarrior", "bare", "aztecWarrior", 1, "aztecClub", "aztecWarrior", "aztecWarrior");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, norm, 13274191, 0, "open", 2, 1, 1, "aztecWiseGuy", "aztecWiseGuy", 1, 1, "aztecStaff", "aztecWiseGuy", 1);
   char5.avatar.nextFrame();
   char6.createNPC(1000, 1000, 0, 0, "specific", 1, norm, 13274191, 0, "squint", "scuba", 1, 1, "aztecSlave", "aztecSlave", "aztecSlave", "sticks", 1);
   char6.avatar.nextFrame();
   char7.createNPC(100, 100, 0, 0, "specific", 0, norm, 13274191, 0, "open", 11, 1, 1, "aztecWoman", "aztecWoman", "aztecWoman", 1, 1, "aztecWoman", "aztecWoman");
   char7.avatar.nextFrame();
   char8.createNPC(1000, 1000, 0, 0, "specific", 0, norm, 13274191, 0, "squint", 10, 1, 1, "aztecWomanSlave", "aztecWomanSlave", "aztecWomanSlave", 1, 1);
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, norm, 13274191, 0, "squint", "rat", 1, "aztecMask", "aztecSlave", "bare", "aztecWarrior", 1, "aztecSpear", "aztecWarrior", "aztecWarrior");
   char9.avatar.nextFrame();
   char9._xscale *= -1;
   char10.createNPC(100, 100, 0, 0, "specific", 1, norm, 13274191, 13421772, "squint", "rat", "wrinkles", 1, "aztecSlave", "aztecWarrior", "aztecWarrior", 1, "aztecMask");
   char10.avatar.nextFrame();
   char4.maxSpeed = 12;
   char9.maxSpeed = 12;
   char4Start = char4._x;
   char9Start = char9._x;
   _root.nextFrame();
}
baseGround = 1662;
gravity = 1.5;
leftLimit = 0;
rightLimit = 6644;
upLimit = 0;
downLimit = 1714;
roomName = "Aztec Empire";
roomNo = 40;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
var loader5 = new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);
var loader6 = new MovieClipLoader();
loader6.loadClip("char.swf", char6);
Chars.push(char6);
var loader7 = new MovieClipLoader();
loader7.loadClip("char.swf", char7);
Chars.push(char7);
var loader8 = new MovieClipLoader();
loader8.loadClip("char.swf", char8);
Chars.push(char8);
var loader9 = new MovieClipLoader();
loader9.loadClip("char.swf", char9);
Chars.push(char9);
var loader10 = new MovieClipLoader();
loader10.loadClip("char.swf", char10);
Chars.push(char10);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
