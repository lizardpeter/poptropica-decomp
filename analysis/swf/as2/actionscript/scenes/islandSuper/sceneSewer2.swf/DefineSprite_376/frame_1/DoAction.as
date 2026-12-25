function init()
{
   if(char.avatar.checkEvent("beatBoss4"))
   {
      money._visible = false;
      clearRats();
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
   else
   {
      i = 1;
      while(i <= 5)
      {
         fly = Fly.duplicateMovieClip("fly" + getNextHighestDepth(),getNextHighestDepth());
         fly._x = char1._x;
         fly._y = char1._y - 150;
         i++;
      }
      char1.targetFunction = function()
      {
         char1.action("focus");
      };
      wheel.onRollOver = _root.useArrow;
      wheel.onRelease = function()
      {
         char.clickClipTarget(wheelTarget);
      };
      wheelTarget.targetFunction = function()
      {
         delete wheel.onRollOver;
         delete wheel.onRelease;
         _root.takeClick._visible = true;
         wheel.onEnterFrame = function()
         {
            this._rotation += 2;
            if(this._rotation > 70)
            {
               this._rotation = 0;
               delete this.onEnterFrame;
               panWait = 0;
               checkPan.onEnterFrame = function()
               {
                  panWait++;
                  if(panWait > 108.5)
                  {
                     _root.takeClick._visible = false;
                     this.onEnterFrame = function()
                     {
                        if(char._x < 700 & char._y < 805)
                        {
                           flyTarget = endTarget;
                           noSting = true;
                           delete this.onEnterFrame;
                        }
                     };
                  }
                  else if(panWait > 93)
                  {
                     panChar = char;
                  }
                  else if(panWait <= 45)
                  {
                     if(panWait > 35)
                     {
                        startWater();
                        if(!bossDown)
                        {
                           flyTarget = char;
                           bossDown = true;
                           clearRats();
                           _root.showSound("splat",char1._x,char1._y - 50,3);
                           char1.action("dizzy");
                           char1.targetFunction = function()
                           {
                              flyTarget = endTarget;
                              char.action("handcuff");
                              char.avatar.completeEvent("beatBoss4");
                           };
                        }
                     }
                     else if(panWait > 20)
                     {
                        startWater();
                     }
                     else
                     {
                        panChar = char1;
                     }
                  }
               };
            }
         };
      };
   }
   delete Fly.onEnterFrame;
   Fly._visible = false;
}
function init2()
{
   if(!char.avatar.checkEvent("beatBoss4"))
   {
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan",getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 201.5)
         {
            _root.takeClick._visible = false;
            delete this.onEnterFrame;
         }
         else if(panWait > 186)
         {
            panChar = char;
         }
         else if(panWait > 46.5 && !posedBoss)
         {
            posedBoss = true;
            _root.responding = true;
            _root.showSay(char1,"You found me!?\nWell let\'s see how you\nlike my little friends!");
         }
         else if(panWait > 15)
         {
            panChar = char1;
         }
      };
   }
}
function captureVillain()
{
   _root.popup("supernews.swf",false);
}
function clearRats()
{
   i = 1;
   while(i <= 7)
   {
      rat = this["rat" + i];
      delete rat.onEnterFrame;
      rat.id = null;
      rat._visible = false;
      i++;
   }
}
function startWater()
{
   drop = Drop.duplicateMovieClip("drop" + getNextHighestDepth(),getNextHighestDepth());
   drop._x += Math.random() * 60 - 30;
   drop._y += Math.random() * 20 - 10;
   drop._alpha = 100;
   drop._rotation = Math.random() * 360;
   drop._xscale = drop._yscale = 0;
   drop.velY = 0;
   drop.onEnterFrame = function()
   {
      this.velY += 1;
      this._y += this.velY;
      if(this._xscale < 100)
      {
         this._xscale = this._yscale += 20;
      }
      if(this._y > 970)
      {
         this.removeMovieClip();
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16046256,8280105,"squint","prisoner4","handlebar",1,"prisoner4","prisoner1",1,1,1,1,1);
   char1.avatar.nextFrame();
   char1.interaction = "none";
   char1.avatar.meanEyes();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1250;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2246;
upLimit = 0;
downLimit = 1328;
roomName = "Sewer Room 2";
roomNo = 97;
hasItems = false;
flyTarget = startTarget;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",char1);
Chars.push(char1);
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
