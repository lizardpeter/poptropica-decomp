function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkItem(28) || char.avatar.checkEvent("returnedMedal"))
   {
      char2.talkyText = "That was an impressive grab!";
   }
}
function movePulleys()
{
   for(i = 1; i <= 3; i++)
   {
      p = this["p" + i];
      h = this["h" + i];
      p.rad = 3.141592653589793 * p.deg / 180;
      p._x = h._x += h.speed = pDir * pSpeed * Math.cos(p.rad);
      p._y = h._y += pDir * pSpeed * Math.sin(p.rad);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, norm, 16771210, 3355443, "open", 1, 1, 1, "leoassist", "leoassist", "leoassist", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, norm, 16771210, 5915433, "open", "fisherman", "beardShort1", 1, "leoassist", "leoassist", "leoassist", 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2750;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 2800;
roomName = "Da Vinci Workshop Outside";
roomNo = 62;
hasItems = false;
pSpeed = 5;
pDir = 1;
createEmptyMovieClip("hTest", getNextHighestDepth());
hTest.onEnterFrame = function()
{
   if(char.currentHit == h2 && h3._x > 2296)
   {
      pDir = -1;
      movePulleys();
   }
   else if(char.currentHit == h3 && h2._x < 2226)
   {
      pDir = 1;
      movePulleys();
   }
   else
   {
      h1.speed = h2.speed = h3.speed = 0;
      if(h3._x <= 2296)
      {
         h3._y = p3._y = 1212;
      }
      else if(h2._x >= 2226)
      {
         h2._y = p2._y = 1200;
      }
   }
};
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
