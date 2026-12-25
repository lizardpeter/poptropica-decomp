function init()
{
   var _loc1_ = char.avatar.checkEvent("beatFireBoss") ? 1 : 0;
   var _loc4_ = char.avatar.checkEvent("beatJungleBoss") ? 2 : 0;
   var _loc2_ = char.avatar.checkEvent("beatIceBoss") ? 4 : 0;
   var _loc3_ = _loc1_ + _loc4_ + _loc2_;
   switch(_loc3_)
   {
      case 0:
         loader1.unloadClip(char1);
         loader2.unloadClip(char2);
         loader3.unloadClip(char3);
         break;
      case 1:
         loader2.unloadClip(char2);
         loader3.unloadClip(char3);
         char1.talkyText = "Sir Gawain and Sir Cador also\nset out to find the Princess.\nLet us make haste to find them!";
         break;
      case 2:
         loader1.unloadClip(char1);
         loader2.unloadClip(char2);
         char3.talkyText = "Sir Gawain and Sir Pelleas also\nset out to find the Princess.\nLet us make haste to find them!";
         break;
      case 3:
         loader2.unloadClip(char2);
         char1.talkyText = char3.talkyText = "Sir Gawain set off for\nthe Ice Planet. Let us\nmake haste to find him!";
         break;
      case 4:
         loader1.unloadClip(char1);
         loader3.unloadClip(char3);
         char2.talkyText = "Sir Cador and Sir Pelleas also\nset out to find the Princess.\nLet us make haste to find them!";
         break;
      case 5:
         loader3.unloadClip(char3);
         char1.talkyText = char2.talkyText = "Sir Cador set off for the\nJungle Planet. Perhaps he has\nfound the Princess there!";
         break;
      case 6:
         loader1.unloadClip(char1);
         char2.talkyText = char3.talkyText = "Sir Pelleas set off for the\nPlanet of Fire. Perhaps he\nhas found the Princess there!";
         break;
      case 7:
         char1.talkyText = char2.talkyText = char3.talkyText = "Legend has it that there is\na golden key on a large\nasteroid. The key opens a\ngateway to another galaxy!";
         break;
   }
   if(char.avatar.checkItem(1009))
   {
      loader1.unloadClip(char1);
      loader2.unloadClip(char2);
      loader3.unloadClip(char3);
      merlin.removeMovieClip();
   }
}
function init2()
{
}
function checkPlanet()
{
   switch(_root.desc)
   {
      case "RocketHome":
         planet = "Home";
         exit.desc = ["Castle1", 1465, 680];
         window.skies.gotoAndStop(1);
         break;
      case "RocketSword":
         planet = "Sword";
         exit.desc = ["Asteroid", 854, 1910];
         window.skies.gotoAndStop(6);
         break;
      case "RocketJungle":
         planet = "Jungle";
         exit.desc = ["Jungle1", 635, 710];
         window.skies.gotoAndStop(4);
         break;
      case "RocketFire":
         planet = "Fire";
         exit.desc = ["Fire1", 556, 1470];
         window.skies.gotoAndStop(3);
         break;
      case "RocketIce":
         planet = "Ice";
         exit.desc = ["Ice1", 216, 774];
         window.skies.gotoAndStop(2);
         break;
      default:
         planet = "Moon";
         exit.desc = ["Astrozone1", 1398, 1400];
         window.skies.gotoAndStop(5);
         break;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", 1, 1, "redKnight", "bald", "redKnight", "redKnight", "redKnight", 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16770993, 15893790, "open", 1, 1, "blueKnight", "bald", "blueKnight", "blueKnight", "blueKnight", 1, 1, "blueKnight");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 4338204, "open", 1, 1, "greenKnight", "bald", "greenKnight", "greenKnight", "greenKnight", 1, "greenKnight", "greenKnight");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   _root.nextFrame();
}
baseGround = 574;
gravity = 1.5;
leftLimit = 0;
rightLimit = 938;
upLimit = 0;
downLimit = 608;
roomName = "Rocket Interior";
roomNo = 188;
hasItems = false;
checkPlanet();
createEmptyMovieClip("merlin", getNextHighestDepth());
merlin.loadMovie("popups/merlin.swf");
btnBlastOff.onRollOver = _root.useArrow;
btnBlastOff.onRelease = function()
{
   char.clickClipTarget(this);
};
btnBlastOff.targetFunction = function()
{
   char._xscale = -char.charScale;
   this.nextFrame();
   _root.takeClick._visible = true;
   window.skies.mag = 1;
   window.skies.vy = 0;
   window.skies.onEnterFrame = function()
   {
      this.mag *= -1;
      this._x += this.mag;
      _x -= this.mag;
      if(this.vy < 5)
      {
         this.vy += 0.1;
      }
      this._y += this.vy;
      if(this._y > 180)
      {
         delete this.onEnterFrame;
         _root.popup("astro_space.swf");
      }
   };
};
btnComputer.onRollOver = _root.useArrow;
btnComputer.onRelease = function()
{
   _root.popup("astro_computer.swf", true);
};
_root.makeBackground();
var Chars = new Array();
numChars = 3;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
