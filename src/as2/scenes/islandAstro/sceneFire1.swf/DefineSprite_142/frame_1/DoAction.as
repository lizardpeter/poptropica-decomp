function init()
{
   char.setMask(charMask);
   onEnterFrame = function()
   {
      if(char.currentHit == water)
      {
         char.mouseFollow = false;
         _root.takeClick._visible = true;
         _root.manualSay(char, "Aaaaaaah! Hot hot hot!");
         wait = 0;
         onEnterFrame = function()
         {
            if(!freezing)
            {
               freezing = true;
               char.savedEnterFrame = char.onEnterFrame;
               char.onEnterFrame = function()
               {
                  this.avatar._rotation += -this.avatar._rotation / 4;
                  this.avatar.head.mouth.gotoAndStop("angry");
                  this._x += Math.random() * 2 - 1;
               };
            }
            glow.alpha += 0.05;
            char.filters = [glow];
            wait++;
            if(wait > 60)
            {
               delete onEnterFrame;
               delete char.onEnterFrame;
               overlay._alpha = 0;
               _root.hideSay(char);
               overlay.onEnterFrame = function()
               {
                  this._alpha += 10;
                  if(this._alpha >= 150)
                  {
                     resetLevel();
                     this.onEnterFrame = function()
                     {
                        this._alpha -= 10;
                        if(this._alpha <= 0)
                        {
                           delete this.onEnterFrame;
                           _root.takeClick._visible = false;
                        }
                     };
                  }
               };
            }
         };
      }
   };
   savedEnterFrame = onEnterFrame;
}
function init2()
{
}
function resetLevel()
{
   char._x = 558;
   char._y = 1500;
   char.currentHit = null;
   char.ground = baseGround;
   char.speed = 0;
   char.airControl = false;
   char.onEnterFrame = char.savedEnterFrame;
   char.filters = null;
   onEnterFrame = savedEnterFrame;
   freezing = false;
   wait = 0;
   _root.setPosition(_root.camera);
   char.avatar.setParts();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 7821111, 2891798, "open", 16, "shadow2", 1, "africanGuy2", "africanGuy2", 1, 1, 1, "africanGuy2", 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady5", "africanLady5", 1, 1, 1, "africanGuy2", 1);
   char3.avatar.nextFrame();
   char4.createNPC(200, 200, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady6", "africanLady6", 1, 1, 1, "africanLady6", 1);
   char4.avatar.nextFrame();
   rocket.nextFrame();
}
baseGround = 1770;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3840;
upLimit = 0;
downLimit = 1770;
roomName = "Fire Planet 1";
roomNo = 174;
hasItems = false;
var glow = new flash.filters.GlowFilter(14704707, 0, 60, 60, 1.5, 1, true);
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 0;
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
