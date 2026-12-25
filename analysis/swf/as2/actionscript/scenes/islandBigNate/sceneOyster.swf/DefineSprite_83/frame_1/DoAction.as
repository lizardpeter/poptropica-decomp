function init()
{
   if(char.avatar.checkItem(96) || char.avatar.checkItem(97))
   {
      item96._visible = false;
      item96.id = null;
   }
}
function init2()
{
   _root.iface.bar.onEnterFrame = function()
   {
      if(!pausedGame)
      {
         oxygen -= 0.2;
         if(oxygen < 0)
         {
            _root.takeClick._visible = true;
            this._visible = false;
            delete this.onEnterFrame;
            _root.manualSay(char,"I\'m out of oxygen!!!");
            char.sayFunction = function()
            {
               this.desc = ["Oyster",200,0];
               char.exitRoom(this);
            };
         }
         this._xscale = oxygen;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"random",undefined,"both");
   char1.avatar.nextFrame();
   char2.createNPC(200,200,0,0,"random",undefined,"both");
   char2.avatar.nextFrame();
   char3.createNPC(200,200,0,0,"random",undefined,"both");
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2200;
gravity = 0.7;
diving = true;
leftLimit = 0;
rightLimit = 1677;
upLimit = 0;
downLimit = 1970;
roomName = "Oyster Beds";
roomNo = 143;
hasItems = false;
oxygen = 100;
_root.createEmptyMovieClip("iface",_root.navDepth - 100);
_root.iface.loadMovie("popups/fl_iface.swf");
Bubble1._visible = Bubble2._visible = false;
fg.swapDepths(50000);
bubbleCount = 1000;
Bubble1.wait = 0;
Bubble2.wait = 20;
Bubble1.onEnterFrame = Bubble2.onEnterFrame = function()
{
   this.wait++;
   if(this.wait > 30)
   {
      this.wait = 0;
      if(this.bubbling)
      {
         this.bubbling = false;
      }
      else
      {
         this.bubbling = true;
      }
   }
   if(Math.random() < 0.2 && this.bubbling)
   {
      bubbleCount++;
      bubble = this.duplicateMovieClip("bubble" + bubbleCount,bubbleCount);
      bubble._visible = true;
      bubble._x += Math.random() * 20 - 10;
      bubble._xscale = bubble._yscale = 20;
      bubble.velY = 0;
      bubble.maxVelY = (- Math.random()) * 2 - 7;
      bubble.tScale = Math.random() * 70 + 30;
      bubble.onEnterFrame = function()
      {
         if(this._xscale < this.tScale)
         {
            this._xscale = this._yscale += 1;
         }
         if(this.velY > this.maxVelY)
         {
            this.velY -= 0.5;
         }
         this._y += this.velY;
         if(this._y < -50)
         {
            this.removeMovieClip();
         }
         if(this.hitTest(char))
         {
            char._x += (this._x - char._x) / 12;
            if(char.vSpeed == 0)
            {
               char.vSpeed = -5;
            }
            if(char.vSpeed > -10)
            {
               char.vSpeed -= 1;
            }
         }
      };
   }
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 0;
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
