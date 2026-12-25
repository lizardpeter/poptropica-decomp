function init()
{
   _root.trackCampaign("CYOA","EnteredBuilding");
   char1.targetFunction = function()
   {
      _root.trackCampaign("CYOA","EngagedInsideNPC");
   };
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16434851,7829367,"open","montgomery","beardMed4","montgomery",44,"egyptArch","fisherman",1,1,1,"montgomery");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1022;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1206;
upLimit = 0;
downLimit = 1066;
roomName = "Nabooti Store";
roomNo = 122;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
numChars = 1;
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
