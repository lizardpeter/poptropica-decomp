function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, "norm", 13806194, 7489066, "casual", "van", 1, "SRshady", "bald", "SRshady", "adams", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16750899, 16750899, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char2.avatar.nextFrame();
   char2._xscale = char2._yscale = char2.charScale = 70;
   delete char2.onRollOver;
   delete char2.onPress;
   char2.isMasked = true;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("shrink_gotShrunken") && !char.avatar.checkEvent("shrink_capturedSilva"))
   {
      char.loadScene("BedroomShrunk02", 1436, 850);
      return;
   }
   char1.avatar.itemFrame = "ShrinkRayGame";
   char1.avatar.loadPart("item", "ShrinkRayGame");
   char1._visible = false;
   if(!char.avatar.checkEvent("shrink_gotShrunken"))
   {
      setMicroscope();
      if(char.avatar.checkEvent("shrink_chasedCat"))
      {
         catIsChased = true;
      }
      else
      {
         catIsIn = true;
      }
   }
   else
   {
      microscope_hit._visible = false;
   }
   setBlimp();
   setClicks();
}
function init2()
{
   if(catIsIn && !char.avatar.FunBrain_so.data.ShrinkCatInBathroom)
   {
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      _root.manualSay(char, "Oops! I let a cat in the house.\nI'd better get it back out.");
      char2._x = char._x;
      char2.targetX = 3360;
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         setCat();
      };
   }
   else if(catIsChased && char.avatar.FunBrain_so.data.ShrinkCatInBathroom)
   {
      char.avatar.FunBrain_so.data.ShrinkCatInBathroom = false;
      char2._visible = false;
      wait = 0;
      _root.takeClick._visible = true;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 60)
         {
            delete onEnterFrame;
            _root.manualSay(char, "That's strange. The cat\nis gone. I wonder how\nit got out the door.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
               _root.manualSay(char, "Anyway... I should search\nthe apartment for clues\nabout what happened to C.J.");
            };
         }
         else if(wait == 20 || wait == 40)
         {
            char._xscale *= -1;
         }
      };
   }
   else
   {
      char2._visible = false;
   }
}
function setCat()
{
   createEmptyMovieClip("catCheck", getNextHighestDepth());
   catCheck.onEnterFrame = function()
   {
      if(Math.abs(char._x - char2._x) < 200)
      {
         delete this.onEnterFrame;
         moveCat();
      }
   };
}
function moveCat()
{
   _root.takeClick._visible = true;
   char2.setMask(catMask);
   panChar = char2;
   char2.canRun = true;
   char2.clickClipTarget(catTarget);
   char2.reachedTargetFunction = function()
   {
      _root.takeClick._visible = false;
      panChar = char;
      char2._visible = false;
      delete char2.onEnterFrame;
      char.avatar.FunBrain_so.data.ShrinkCatInBathroom = true;
   };
   catCheck.onEnterFrame = function()
   {
      if(char2._x < catTarget._x + 200)
      {
         delete this.onEnterFrame;
         char2.canRun = false;
      }
   };
}
function setMicroscope()
{
   microscope_hit.onRollOver = _root.useArrow;
   microscope_hit.onRelease = function()
   {
      if(char.avatar.checkEvent("shrink_chasedCat"))
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
         microscope_hit.onEnterFrame = function()
         {
            if(char._x > microscope_hit._x - 20 && char._x < microscope_hit._x + 20)
            {
               _root.popup("Shrink/microscopeMessage.swf", true, true);
               delete microscope_hit.onEnterFrame;
            }
         };
      }
      else
      {
         _root.manualSay(char, "I'd better get that cat\nback outside first.");
      }
   };
}
function closeMicroMessage()
{
   _root.takeClick._visible = true;
   microscope_hit._visible = false;
   _root.manualSay(char, "Think small?");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      char1._x = char._x + 640;
      char1._visible = true;
      char1.clickTarget(char._x + 150);
      pauseIt = setInterval(function()
      {
         clearInterval(pauseIt);
         panChar = char1;
         if(char._xscale > 0)
         {
            char._xscale = -char._xscale;
         }
         char.avatar.head.mouth.gotoAndStop("angry");
         _root.manualSay(char1, "You’ve been snooping around\na little too much. This\nwill put a stop to that!");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            char.avatar.completeEvent("shrink_gotShrunken");
            if(char._xscale < 0)
            {
               char._xscale = -char._xscale;
            }
            panChar = char;
            char.clickClipTarget(runtoclip);
            char1.canRun = true;
            char1.maxSpeed = char1.runMaxSpeed;
            char1.clickTarget(runtoclip._x + 150);
            doShrink();
         };
      }, 2000);
      char1.interaction = "none";
      char1.Static = true;
      char2.interaction = "none";
      char2.Static = true;
   };
   _root.savedClose();
   _root.closePopup();
}
function doShrink()
{
   runtoclip.onEnterFrame = function()
   {
      if(char1._x <= this._x + 155)
      {
         delete this.onEnterFrame;
         pauseIt2 = setInterval(function()
         {
            clearInterval(pauseIt2);
            char1.avatar.gotoAndPlay("pointPistol");
            char.action("tremble");
            char.avatar.head.mouth.gotoAndStop("angry");
         }, 1000);
         pauseIt3 = setInterval(function()
         {
            clearInterval(pauseIt3);
            char1.avatar.item.active_obj.fireLaser.gotoAndStop(10);
            char.action("tremble");
            char.avatar.head.mouth.gotoAndStop("angry");
            fireCount = 0;
            startShrink();
         }, 2000);
      }
      char.avatar.head.mouth.gotoAndStop("angry");
   };
}
function startShrink()
{
   char.action("tremble");
   for(i = 1; i <= 50; i++)
   {
      dot = fg.attachMovie("PowerParticle", "pp" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
      dot._x = char._x;
      dot._y = char._y - 80;
      dot._xscale = dot._yscale = Math.random() * 50 + 50;
      dot.vx = Math.random() * 40 - 20;
      dot.vy = Math.random() * 40 - 20;
      dot.onEnterFrame = moveExplosion;
   }
   fg.attachMovie("BlueOverlay", "blueOverlay", fg.getNextHighestDepth());
   fg.blueOverlay._alpha = -50;
   shrinkGlow.strength = 2;
   char.filters = [shrinkGlow];
   char.action("falling");
   bg.onEnterFrame = function()
   {
      fireCount++;
      if(fireCount > 5)
      {
         char1.avatar.item.active_obj.fireLaser.gotoAndStop(1);
      }
      shrinkGlow.strength -= 0.2;
      char.filters = [shrinkGlow];
      char._xscale = char._yscale += (25 - char._xscale) / 8;
      if(char._xscale <= 26)
      {
         char.filters = null;
         delete this.onEnterFrame;
         char.loadScene("BedroomShrunk02", 555, 1865, "Shrink");
      }
   };
}
function setBlimp()
{
   _root.convertToBitmap(blimp, false);
   blimp.by = blimp._y;
   blimp.t = 0;
   blimp.onEnterFrame = function()
   {
      this.t += 0.07;
      this._y = this.by + 5 * Math.sin(this.t);
   };
   blimp.onRollOver = _root.useArrow;
   blimp.onRelease = function()
   {
      _root.manualSay(char, "It looks like a toy blimp.");
   };
}
function setClicks()
{
   car.onRollOver = _root.useArrow;
   car.onRelease = function()
   {
      _root.manualSay(char, "Now's not the\ntime to play.");
   };
   snack.onRollOver = _root.useArrow;
   snack.onRelease = function()
   {
      _root.manualSay(char, "Now's not the time\nto for a snack.");
   };
}
function moveExplosion()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 5;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
baseGround = 520;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Apartment Normal";
roomNo = 471;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
char2.isCreature = true;
_root.loadSceneChars(2);
var shrinkGlow = new flash.filters.GlowFilter(59034, 100, 20, 20, 2);
