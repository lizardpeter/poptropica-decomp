function init()
{
   if(char.avatar.checkItem(1009))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thank you for bringing\nback the princess!";
   }
   if(char.avatar.checkItem(115) || char.avatar.checkEvent("gotMerlin"))
   {
      mouse.removeMovieClip();
   }
   else
   {
      createEmptyMovieClip("mouseCheck",getNextHighestDepth());
      mouseCheck.onEnterFrame = function()
      {
         if(char._x > 600 && char.speed > 0)
         {
            mouse.tX = 1300;
         }
         else if(char._x > 600)
         {
            mouse.tX = char._x + 200;
         }
         else
         {
            mouse.tX = 800;
         }
      };
   }
   if(char.avatar.checkItem(118) || char.avatar.checkItem(116))
   {
      item118._visible = false;
      item118.id = null;
      delete item118.onEnterFrame;
   }
}
function init2()
{
}
function useCheese()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(cheese);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,100,0,0,"specific",0,null,16769649,6710886,"open","astroServant1",1,1,"astroServant1","astroServant1","astroServant1",1,1,1,"astroServant1");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 468;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1164;
upLimit = 0;
downLimit = 530;
roomName = "Castle Lady Room";
roomNo = 167;
hasItems = false;
createEmptyMovieClip("mouse",getNextHighestDepth());
mouse._x = 800;
mouse._y = baseGround;
mouse.loadMovie("popups/mouse.swf");
cheese._visible = false;
cheese.targetFunction = function()
{
   char._xscale = - char.charScale;
   char.action("place");
   placeFunction = function()
   {
      cheese._visible = true;
      _root.takeClick._visible = false;
      mouseCheck.onEnterFrame = function()
      {
         mouse.tX = cheese._x;
         mouse.damp = 0.5;
         if(mouse.hitTest(char.hit))
         {
            char.avatar.deleteItem(114);
            char.avatar.getItem(115);
            mouse.removeMovieClip();
            cheese._visible = false;
            delete this.onEnterFrame;
            _root.pickedItem = 115;
            _root.popup("getcard.swf");
         }
      };
   };
};
_root.makeBackground();
_root.makeBackdrop();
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
