function init()
{
   beatIce = char.avatar.checkEvent("beatIceBoss");
   beatFire = char.avatar.checkEvent("beatFireBoss");
   beatJungle = char.avatar.checkEvent("beatJungleBoss");
   if(!beatFire)
   {
      loader1.unloadClip(char1);
   }
   if(!beatIce)
   {
      loader2.unloadClip(char2);
   }
   if(!beatJungle)
   {
      loader3.unloadClip(char3);
   }
   if(beatIce && beatFire && beatJungle)
   {
   }
   else
   {
      swordTarget.targetFunction = function()
      {
         _root.manualSay(char, "Nothing is happening.");
      };
   }
   if(char.avatar.checkEvent("openedPortal"))
   {
      sword._visible = false;
      setDialogue();
   }
   else
   {
      portal._visible = false;
      portalExit._visible = false;
   }
   portalExit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   portalExit.targetFunction = function()
   {
      char.turn = 1;
      char.onEnterFrame = function()
      {
         this.turn += 0.5;
         this.avatar._rotation -= this.turn;
         this._y -= 2.5;
         this._xscale = this._yscale -= 2;
         if(this._xscale < 5)
         {
            delete this.onEnterFrame;
            this.exitRoom(portalExit);
         }
      };
   };
   if(char.avatar.checkItem(1009))
   {
      loader1.unloadClip(char1);
      loader2.unloadClip(char2);
      loader3.unloadClip(char3);
      sword._visible = portalExit._visible = false;
      portal._visible = true;
      portal.nextFrame();
   }
}
function init2()
{
}
function setDialogue()
{
   char1.talkyText = "It's some sort of portal!";
   char2.talkyText = "You must be\nthe chosen one!";
   char3.talkyText = "You are the chosen one.\nNow go and rescue the princess!";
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
   rocket.nextFrame();
}
baseGround = 1954;
gravity = 0.8;
leftLimit = 0;
rightLimit = 1736;
upLimit = 0;
downLimit = 2055;
roomName = "Asteroid";
roomNo = 160;
hasItems = false;
sword.setMask(swordMask);
sword.onRollOver = _root.useArrow;
sword.onRelease = function()
{
   char.clickClipTarget(swordTarget);
};
swordTarget.targetFunction = function()
{
   delete sword.onRelease;
   delete sword.onRollOver;
   sword.onEnterFrame = function()
   {
      if(light._alpha < 100)
      {
         light._alpha += 10;
      }
      this._y += (425 - this._y) / 12;
      if(this._y < 426)
      {
         this.turn = 1;
         portal._alpha = 0;
         portal._visible = true;
         this.onEnterFrame = function()
         {
            light._alpha -= 5;
            this.turn += 0.5;
            this._rotation -= this.turn;
            this._xscale = this._yscale -= 1;
            if(this._xscale < 51)
            {
               portal._alpha += 2;
               if(portal._alpha >= 100)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
                  char.avatar.completeEvent("openedPortal");
                  portalExit._visible = true;
                  setDialogue();
               }
            }
         };
      }
   };
};
ast.onEnterFrame = function()
{
   this._x += 10;
   this._y += 2;
   this._rotation += 3;
   if(this._x > rightLimit + 200)
   {
      this._x = -200;
      this._y = Math.random() * 600;
      this._xscale = this._yscale = Math.random() * 60 + 170;
   }
};
_root.makeBackground();
_root.makeBackdrop();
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
