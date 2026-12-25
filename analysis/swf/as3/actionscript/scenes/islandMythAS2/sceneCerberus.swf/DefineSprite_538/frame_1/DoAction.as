function init()
{
   if(!char.avatar.checkEvent("myth_sawCerberus"))
   {
      char.avatar.completeEvent("myth_sawCerberus");
   }
   setHeads();
   if(char.avatar.checkEvent("myth_movedBoulder"))
   {
      boulder._visible = false;
      boulderHit.id = null;
      boulderWall.id = null;
      setHercHelped();
   }
   else
   {
      char1._visible = false;
      door._visible = false;
      setBoulder();
   }
   if(char.avatar.checkEvent("myth_openedGate"))
   {
      char1._visible = false;
   }
}
function init2()
{
   if(char.avatar.FunBrain_so.data.transportingHercules)
   {
      char.avatar.FunBrain_so.data.transportingHercules = false;
      _root.takeClick._visible = true;
      setHercules();
   }
}
function setHercHelped()
{
   char1._xscale *= -1;
   char1.interaction = "phrase";
   char1.talkyText = "Where to next?";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char.avatar.FunBrain_so.data.transportingHercules = true;
   };
   char1.sayFunction = function()
   {
      char.avatar.FunBrain_so.data.transportingHercules = true;
      _root.takeClick._visible = false;
      _root.popup("Myth/mirror.swf",true);
   };
}
function setHercules()
{
   char1._visible = true;
   panChar = char1;
   _root.manualSay(char1,"A little pebble like\nthis is no match for\nHerc\'s mighty muscles!");
   char1.sayFunction = function()
   {
      char1._xscale *= -1;
      char1.action("push");
      char1.onEnterFrame = function()
      {
         this._x += 2;
         boulder._x += 2;
         if(this._x > rightLimit)
         {
            delete this.onEnterFrame;
            this._visible = false;
            boulder._visible = false;
            boulderHit.id = null;
            boulderWall.id = null;
            this._xscale *= -1;
            door._visible = true;
            _root.manualSay(char1,"Go on ahead. I\'ll be\nwaiting out here.");
            char1.sayFunction = function()
            {
               _root.takeClick._visible = false;
               panChar = char;
               char.avatar.completeEvent("myth_movedBoulder");
            };
         }
      };
   };
}
function setBoulder()
{
   boulder.onRollOver = _root.useArrow;
   boulder.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   boulder.targetFunction = function()
   {
      char._xscale = - char._charScale;
      _root.manualSay(char,"I\'m not strong enough\nto do this, but somebody\nelse might be.");
   };
}
function setHeads()
{
   i = 1;
   while(i <= 3)
   {
      head = this["head" + i];
      head.br = head._rotation;
      head.t = i;
      head.onEnterFrame = moveHead;
      i++;
   }
}
function moveHead()
{
   this.t += 0.1;
   this._rotation = this.br + 20 * Math.sin(this.t);
   this.neck._rotation = 20 * Math.sin(this.t - 2);
   this.neck.faces._rotation = - this._rotation - this.neck._rotation;
   if(!char.hurting && this.neck.faces.hit.hitTest(char.avatar.hit))
   {
      char.hitChar(-4,-5,char.dir * 10,"chomp");
      this.t += 1;
      shakeFace(this.neck.faces);
   }
}
function shakeFace(clip)
{
   clip.wait = 0;
   clip.bx = clip._x;
   clip.gotoAndStop(2);
   clip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 8)
      {
         delete this.onEnterFrame;
         this.gotoAndStop(1);
         this._x = this.bx;
      }
      this._x = this.bx + Math.random() * 4 - 2;
   };
}
function sleepHeads()
{
   if(_root.char._x > 920)
   {
      _root.manualSay(char,"I need to be closer\nto the beast.");
      return undefined;
   }
   i = 1;
   while(i <= 3)
   {
      head = this["head" + i];
      head.neck.faces.gotoAndPlay(3);
      head.onEnterFrame = sleepHead;
      if(!char.avatar.checkItem(WHISKER_NUM))
      {
         head.onRollOver = _root.useArrow;
         head.onRelease = function()
         {
            char.clickClipTarget(whisker);
         };
      }
      i++;
   }
   whisker.targetFunction = function()
   {
      i = 1;
      while(i <= 3)
      {
         head = this._parent["head" + i];
         delete head.onRollOver;
         delete head.onRelease;
         i++;
      }
      char._xscale = - char.charScale;
      char.avatar.getItem(WHISKER_NUM);
      _root.pickedItem = WHISKER_NUM;
      _root.popup("getcard.swf");
   };
}
function sleepHead()
{
   if(this._rotation > -115)
   {
      this._rotation -= 2;
   }
   else
   {
      this.snoreWait = 0;
      this.t = Math.random() * 6;
      this.onEnterFrame = snore;
   }
   this.neck._rotation += (- this.neck._rotation) / 4;
   this.neck.faces._rotation = - this._rotation;
}
function snore()
{
   this.t += 0.1;
   if(Math.sin(this.t) > 0)
   {
      this.snoreWait++;
      if(this.snoreWait > 4)
      {
         this.snoreWait = 0;
         zee = attachMovie("Z","zee" + getNextHighestDepth(),getNextHighestDepth());
         zee._x = this._x - 200;
         zee._y = this._y;
         zee._alpha = 75;
         zee.vx = (- Math.random()) * 2 - 2;
         zee.vy = 0;
         zee.onEnterFrame = moveZee;
      }
   }
}
function moveZee()
{
   this.vx += 0.1;
   this.vy -= 0.5;
   this.vx *= 0.95;
   this.vy *= 0.95;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,15121533,4470824,"squint","hercules","hercules",1,"hercules","bare",1,1,1,"hercules","hercules");
   char1.avatar.nextFrame();
   char1.charScale = char1._xscale = char1._yscale = 130;
   _root.nextFrame();
}
baseGround = 1158;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hades Cerberus";
roomNo = 279;
hasItems = false;
WHISKER_NUM = 166;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
