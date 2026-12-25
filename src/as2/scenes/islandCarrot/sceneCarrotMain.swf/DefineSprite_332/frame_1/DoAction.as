function init()
{
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      l1._visible = l2._visible = false;
      char5.avatar.gotoAndPlay("hammer");
      char2.avatar.gotoAndPlay("hammer");
      char2._x = 910;
      char2._y = 677;
      char2.ground = 677;
      char2.targetX = char2._x;
      char2.targetY = char2._y;
      char2.talkyText = "There's lots of\nwork to be done!";
      bgVector.nextFrame();
      bdVector.nextFrame();
      bitmapBackground();
      char1.avatar.mouthFrame = 1;
      char1.avatar.setParts();
      char1.interaction = "phrase";
      if(char.avatar.checkItem(1004))
      {
         char1.talkyText = "Thank you! Now we can \nget started on making \nthis town great again!";
      }
      else
      {
         this.createEmptyMovieClip("checkPos", this.getNextHighestDepth());
         checkPos.onEnterFrame = function()
         {
            if(char._x < 830)
            {
               _root.takeClick._visible = true;
               _root.hideMenu();
               _root.hideChat();
               _root.responding = false;
               _root.hideSay(char.targetPlayer);
               _root.hideSay(char);
               char.targetHor = true;
               char.targetVer = true;
               char.tracking = true;
               char.targetPlayer = char1;
               useTargetControl = true;
               char1.targeted = true;
               delete this.onEnterFrame;
            }
         };
         char1.talkyText = "The carrots have\nstopped disappearing!";
         char1.sayFunction = function()
         {
            char1.sayFunction = function()
            {
               char.avatar.getItem(1004);
               _root.pickedItem = 1004;
               _root.popup("congrats.swf");
               char1.talkyText = "Thank you! Now we can \nget started on making \nthis town great again!";
               char1.sayFunction = null;
               _root.takeClick._visible = false;
            };
            _root.showSay(char1, "You've saved our town!\nAs mayor, I present you\nwith this medallion!");
         };
      }
      char3.avatar.mouthFrame = 6;
      char3.avatar.setParts();
      char3.talkyText = "Things are looking up around\nhere. I should be able to\nreopen the station soon!";
   }
   else
   {
      b1._visible = b2._visible = false;
      char2.avatar.gotoAndPlay("sit");
      delete char5.onEnterFrame;
      loader5.unloadClip(char5);
      createEmptyMovieClip("griefCheck", getNextHighestDepth());
      griefCheck.onEnterFrame = function()
      {
         if(Math.random() * 31 * 2 < 1 && !char1.engaged && !completed && !pausedGame)
         {
            if(Math.random() < 0.5)
            {
               char1.action("grief");
            }
            else
            {
               char1.action("cry");
            }
         }
      };
   }
}
function init2()
{
   if(char.avatar.checkEvent("gotCat") && !char.avatar.checkEvent("returnedCat"))
   {
      catLimit = 2900;
      char4.followPlayer(char);
      if(char._x < catLimit)
      {
         char4._x = char._x;
      }
      else
      {
         char4.targetPlayer = char3;
      }
      char4._y = char._y;
      char4.ground = char.ground;
      onEnterFrame = function()
      {
         if(char._x > catLimit)
         {
            char4.targetPlayer = char3;
         }
         else
         {
            char4.targetPlayer = char;
         }
      };
   }
   else
   {
      delete char4.onEnterFrame;
      loader4.unloadClip(char4);
   }
}
function bitmapBackground()
{
   bgVector._visible = true;
   bdVector._visible = true;
   _root.makeBackground();
   _root.makeBackdrop();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 12025416, 4860951, "squint", 14, "shadow2", 1, "mayor", "mayor", "adams", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 4860951, "squint", 17, "shadow1", 1, "hobo", "hobo", "spanishCon", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 16769649, 4860951, "squint", 17, 1, 1, "gasDude", "gasDude", "gasDude", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 12562059, 12562059, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char4.avatar.nextFrame();
   char4._xscale = char4._yscale = char4.charScale = 80;
   char4.interaction = "none";
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 12025416, 0, "open", 5, 1, 1, 35, 22, 2, 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 936;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4070;
upLimit = 0;
downLimit = 1000;
roomName = "Main Street";
roomNo = 71;
hasItems = false;
bitmapBackground();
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
loader4.loadClip("creature.swf", char4);
Chars.push(char4);
var loader5 = new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);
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
