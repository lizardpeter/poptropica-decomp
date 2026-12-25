function init()
{
   if(char.avatar.checkItem(PEARL_NUM))
   {
      pearl._visible = false;
   }
   else
   {
      setPearl();
   }
   overlay.onEnterFrame = function()
   {
      this._x = panChar._x;
      this._y = panChar._y;
   };
   if(!char.avatar.checkEvent("myth_sawPoseidonBlock"))
   {
      createEmptyMovieClip("checkSaw", getNextHighestDepth(), getNextHighestDepth());
      checkSaw.onEnterFrame = function()
      {
         if(char._x > 1630 && char._y > 1800)
         {
            delete this.onEnterFrame;
            char.avatar.completeEvent("myth_sawPoseidonBlock");
         }
      };
   }
   if(char.avatar.checkEvent("myth_openedBlock"))
   {
      block._visible = false;
      blockHit.id = null;
      setHercHelped();
   }
   else
   {
      char1._visible = false;
      setBlock();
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
      char1.onPress();
   }
   if(char._y < 1500)
   {
      exitClip = exitUp;
   }
   else if(char._x < 1000)
   {
      exitClip = exitLeft;
   }
   else
   {
      exitClip = exitRight;
   }
   _root.iface.bar.onEnterFrame = function()
   {
      if(!pausedGame)
      {
         oxygen -= 0.1;
         if(oxygen < 0)
         {
            _root.takeClick._visible = true;
            this._visible = false;
            delete this.onEnterFrame;
            _root.manualSay(char, "I need air!!!");
            char.sayFunction = function()
            {
               char.loadScene("PoseidonWater", exitClip._x, exitClip._y);
            };
         }
         this._xscale = oxygen;
      }
      if(Math.random() * 90 < 1)
      {
         makeBubbles(char._x, char._y - 70, 3);
      }
   };
}
function setHercHelped()
{
   char1.avatar.gotoAndPlay("swim");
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
      _root.popup("Myth/mirror.swf", true);
   };
}
function setHercules()
{
   char1._visible = true;
   char1.interaction = "phrase";
   char1.talkyText = "Looks like you could use\na hand... or rather, a foot.";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      breakBlock();
   };
}
function breakBlock()
{
   char1.action("stomp");
   blockHit.id = null;
   block.wait = 0;
   block.dir = 1;
   block.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 14)
      {
         _root.showSound("crunch", char1._x, char1._y, 2);
      }
      if(this.wait > 15)
      {
         this._y += this.dir * 2;
         this.dir *= -1;
      }
      if(this.wait > 40)
      {
         char1.avatar.gotoAndPlay("swim");
         this.vy = 0;
         this.onEnterFrame = function()
         {
            this.vy += gravity;
            this._y += this.vy;
            if(this._y > 2400)
            {
               delete this.onEnterFrame;
               this._visible = false;
               sayThanks();
            }
         };
      }
   };
}
function sayThanks()
{
   _root.manualSay(char, "Wow, thanks!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      char1.interaction = "phrase";
      char1.talkyText = "No problem, kid.\nI'll wait here for you.";
      char1.onPress();
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char.avatar.completeEvent("myth_openedBlock");
      };
   };
}
function setPearl()
{
   pearl.onEnterFrame = function()
   {
      if(!clamTop._visible && !char.hurting && this.hitTest(char.avatar.hit))
      {
         delete this.onEnterFrame;
         this._visible = false;
         char.avatar.getItem(PEARL_NUM);
         _root.pickedItem = PEARL_NUM;
         _root.popup("getcard.swf");
      }
   };
}
function makeBubbles(px, py, num) /*: 4 3 2 1 */
{
   for(i = 1; i <= num; i++)
   {
      b = attachMovie("Bubble", "b" + getNextHighestDepth(), getNextHighestDepth());
      b._x = px + Math.random() * 40 - 20;
      b._y = py + Math.random() * 40 - 20;
      b.vy = 0;
      b._xscale = b._yscale = Math.random() * 50 + 75;
      b.onEnterFrame = moveBubble;
   }
}
function moveBubble()
{
   this.vy -= 0.5;
   this._y += this.vy;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setBlock()
{
   block.by = block._y;
   block.t = 0;
   block.onEnterFrame = function()
   {
      if(char.currentHit == blockHit)
      {
         this.t += 1;
         this._y = this.by + 0.5 * Math.sin(this.t);
      }
   };
   block.onRollOver = _root.useArrow;
   block.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   block.targetFunction = function()
   {
      _root.manualSay(char, "I don't have the\nstrength to break\nthrough this barrier.");
   };
}
function moveClam()
{
   if(!pausedGame)
   {
      wait++;
   }
   if(wait > 30)
   {
      wait = 0;
      clamTop.play();
      clamBack.play();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 15121533, 4470824, "squint", "hercules", "hercules", 1, "hercules", "bare", 1, 1, 1, "hercules", "hercules");
   char1.avatar.nextFrame();
   char1.charScale = char1._xscale = char1._yscale = 130;
   _root.nextFrame();
}
baseGround = 2770;
gravity = 0.7;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Poseidon Water";
roomNo = 282;
hasItems = false;
diving = true;
oxygen = 100;
wait = 0;
PEARL_NUM = 165;
onEnterFrame = moveClam;
_root.createEmptyMovieClip("iface", _root.navDepth - 100);
_root.iface.loadMovie("popups/fl_iface.swf");
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
