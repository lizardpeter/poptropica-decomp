function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkItem(32))
   {
      char3.q3 = "<FONT COLOR='#015201'>I have your amulet!</FONT>";
      char3.a3 = "Thank you! The powers of\nThor are with us again!";
      char3.chatFunction3 = function()
      {
         char3.sayFunction = function()
         {
            char.avatar.deleteItem(32);
            completed = true;
            char.avatar.completeEvent("returnedAmulet");
            _root.pickedItem = 32;
            _root.giveTarget = char3;
            _root.popup("givecard.swf");
            char3.giveFunction = function()
            {
               char3.avatar.overshirtFrame = "amulet";
               char3.avatar.setParts();
               char3.action("celebrate");
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char3.interaction = "chat";
            char3.q2 = "Tell me about the amulet.";
            char3.a2 = "It's called Thor's Hammer.\nIt protects us while at sea.";
            char3.q3 = "Is there anything\nelse you need?";
            char3.a3 = "Thank you for your help.\nWe'll set sail first\nthing in the morning.";
            char1.talkyText = "I'm so glad you\nfound the amulet!";
            char2.talkyText = "Thanks for your help!\nI can't wait to set\nsail in the morning!";
            char1.targetX = 2120;
            char1.targetVer = true;
            char2.targetX = 1920;
            char2.targetVer = true;
            char3.sayFunction = null;
         };
         char3.chatFunction3 = null;
      };
   }
   if(char.avatar.checkEvent("returnedAmulet"))
   {
      completed = true;
      char3.avatar.overshirtFrame = "amulet";
      char3.avatar.setParts();
      char3.interaction = "chat";
      char3.q2 = "Tell me about the amulet.";
      char3.a2 = "It's called Thor's Hammer.\nIt protects us while at sea.";
      char3.q3 = "Is there anything\nelse you need?";
      char3.a3 = "Thank you for your help.\nWe'll set sail first\nthing in the morning.";
      char1.talkyText = "I'm so glad you\nfound the amulet!";
      char2.talkyText = "Thanks for your help!\nI can't wait to set\nsail in the morning!";
      char1.targetX = 2120;
      char1.targetVer = true;
      char2.targetX = 1920;
      char2.targetVer = true;
   }
   else
   {
      char1.avatar.gotoAndPlay("sit");
      char2.avatar.gotoAndPlay("sit");
   }
   if(char.avatar.checkEvent("openedCave"))
   {
      cave.gotoAndStop("end");
   }
   else
   {
      doorHit._visible = false;
   }
   createEmptyMovieClip("griefCheck", getNextHighestDepth());
   griefCheck.onEnterFrame = function()
   {
      if(Math.random() * 31 * 3 < 1 && !char3.engaged && !completed)
      {
         char3.action("grief");
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 14910242, "open", "scuba", "beardMed2", "viking", 43, "viking1", "viking1", 1, "vikingSpear");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 12030720, "squint", "fisherman", "beardMed2", "viking", 43, "viking2", "viking2", "viking2", "vikingAxe");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, norm, 16769649, 11184810, "squint", "fisherman", "beardMed3", "viking3", 43, "viking3", "viking1", "viking3", 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 1600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4486;
upLimit = 0;
downLimit = 1430;
roomName = "The Vikings";
roomNo = 64;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
createEmptyMovieClip("rainFall", this.getNextHighestDepth());
rainDepth = 0;
rainWait = 0;
rainFall.onEnterFrame = function()
{
   rainWait++;
   if(rainWait > 2)
   {
      rainWait = 0;
      rainDepth++;
      rain = this.attachMovie("Rain", "rain" + rainDepth, rainDepth);
      rain._x = -_root.camera._x - 200 + Math.random() * (stageWidth + 400);
      rain._y = -_root.camera._y;
      rain.velX = Math.random() * 2 - 1;
      rain.velY = Math.random() * 5 + 30;
      rain._xscale = rain._yscale = Math.random() * 40 + 40;
      rain.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > -_root.camera._y + stageHeight)
         {
            this.removeMovieClip();
         }
      };
   }
};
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
