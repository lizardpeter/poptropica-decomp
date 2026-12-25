function init()
{
   var _loc1_ = !char.avatar.checkEvent("beatFireBoss") ? 0 : 1;
   var _loc4_ = !char.avatar.checkEvent("beatJungleBoss") ? 0 : 2;
   var _loc2_ = !char.avatar.checkEvent("beatIceBoss") ? 0 : 4;
   var _loc3_ = _loc1_ + _loc4_ + _loc2_;
   var _loc0_;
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
         var _temp_1 = char1;
         char3.talkyText = _loc0_ = "Sir Gawain set off for\nthe Ice Planet. Let us\nmake haste to find him!";
         _temp_1.talkyText = _loc0_;
         break;
      case 4:
         loader1.unloadClip(char1);
         loader3.unloadClip(char3);
         char2.talkyText = "Sir Cador and Sir Pelleas also\nset out to find the Princess.\nLet us make haste to find them!";
         break;
      case 5:
         loader3.unloadClip(char3);
         var _temp_2 = char1;
         char2.talkyText = _loc0_ = "Sir Cador set off for the\nJungle Planet. Perhaps he has\nfound the Princess there!";
         _temp_2.talkyText = _loc0_;
         break;
      case 6:
         loader1.unloadClip(char1);
         var _temp_3 = char2;
         char3.talkyText = _loc0_ = "Sir Pelleas set off for the\nPlanet of Fire. Perhaps he\nhas found the Princess there!";
         _temp_3.talkyText = _loc0_;
         break;
      case 7:
         var _temp_5 = char1;
         var _temp_4 = char2;
         char3.talkyText = _loc0_ = "Legend has it that there is\na golden key on a large\nasteroid. The key opens a\ngateway to another galaxy!";
         _temp_4.talkyText = _loc0_;
         _temp_5.talkyText = _loc0_;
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
         exit.desc = ["Castle1",1465,680];
         window.skies.gotoAndStop(1);
         return;
      case "RocketSword":
         planet = "Sword";
         exit.desc = ["Asteroid",854,1910];
         window.skies.gotoAndStop(6);
         return;
      case "RocketJungle":
         planet = "Jungle";
         exit.desc = ["Jungle1",635,710];
         window.skies.gotoAndStop(4);
         return;
      case "RocketFire":
         planet = "Fire";
         exit.desc = ["Fire1",556,1470];
         window.skies.gotoAndStop(3);
         return;
      case "RocketIce":
         planet = "Ice";
         exit.desc = ["Ice1",216,774];
         window.skies.gotoAndStop(2);
         return;
      default:
         planet = "Moon";
         exit.desc = ["Astrozone1",1398,1400];
         window.skies.gotoAndStop(5);
         return;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,7821111,2891798,"squint",1,1,"redKnight","bald","redKnight","redKnight","redKnight",1,1,1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0,0,0,0,"specific",1,null,16770993,15893790,"open",1,1,"blueKnight","bald","blueKnight","blueKnight","blueKnight",1,1,"blueKnight");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0,0,0,0,"specific",1,null,14851698,4338204,"open",1,1,"greenKnight","bald","greenKnight","greenKnight","greenKnight",1,"greenKnight","greenKnight");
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
createEmptyMovieClip("merlin",getNextHighestDepth());
merlin.loadMovie("popups/merlin.swf");
btnBlastOff.onRollOver = _root.useArrow;
btnBlastOff.onRelease = function()
{
   char.clickClipTarget(this);
};
btnBlastOff.targetFunction = function()
{
   char._xscale = - char.charScale;
   this.nextFrame();
   _root.takeClick._visible = true;
   window.skies.mag = 1;
   window.skies.vy = 0;
   window.skies.onEnterFrame = function()
   {
      this.mag *= -1;
      this._x += this.mag;
      _X = _X - this.mag;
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
   _root.popup("astro_computer.swf",true);
};
_root.makeBackground();
var Chars = new Array();
numChars = 3;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
