function releaseMike() /*: 8 */
{
   wait = 0;
   caurina.transitions.Tweener.addTween(rot, {targ1: 90, targ2: 270, time: 2, transition: "easeInOutSine", onUpdate: applyRotation});
   this.onEnterFrame = function()
   {
      wait++;
      if(wait == 28)
      {
         delete char1.onEnterFrame;
      }
      if(wait > 30)
      {
         this.onEnterFrame = function()
         {
            char1._y += fallSpeed;
            fallSpeed++;
            if(char1._y > 800)
            {
               _root.camera.scene.winSaveMike();
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function rotate()
{
   if(onOne)
   {
      onOne = false;
      rotateToTwo();
   }
   else
   {
      onOne = true;
      rotateToOne();
   }
   gameState = "Rotating";
   if(gameState != "GameOver")
   {
      targGuideUp();
   }
}
function rotateToTwo() /*: 8 */
{
   caurina.transitions.Tweener.addTween(rot, {targ1: 90, targ2: 270, time: 2, delay: 0, transition: "easeInOutSine", onUpdate: applyRotation, onComplete: showHud});
}
function rotateToOne() /*: 8 */
{
   caurina.transitions.Tweener.addTween(rot, {targ1: 0, targ2: 180, time: 2, delay: 0, transition: "easeInOutSine", onUpdate: applyRotation, onComplete: showHud});
}
function applyRotation()
{
   clamp1._rotation = rot.targ1;
   clamp2._rotation = rot.targ2;
}
function showHud() /*: 5 */
{
   meterAngle = -1;
   showGuideNum = 0;
   caurina.transitions.Tweener.addTween(hud.meter, {_alpha: 100, time: 0.25, delay: 0, transition: "easeInOutSine"});
   targGuideUp();
   gameState = "ReadyForPull";
}
function targGuideUp() /*: 6 */
{
   if(showGuideNum < 3)
   {
      showGuideNum++;
      caurina.transitions.Tweener.addTween(targGuide, {_alpha: 100, time: 0.25, delay: 0, transition: "easeInOutSine", onComplete: toggleTargGuide});
   }
   else
   {
      showGuideNum = 0;
   }
}
function toggleTargGuide() /*: 6 */
{
   caurina.transitions.Tweener.addTween(targGuide, {_alpha: 0, time: 0.25, delay: 0, transition: "easeInOutSine", onComplete: targGuideUp});
}
function startPull() /*: 6 */
{
   gameState = "Extending";
   releaseTarg = extendTarg + (defaultRest - extendTarg) * (Math.floor(hud.meter.arrows._x * 0.5) * 0.01);
   caurina.transitions.Tweener.addTween(hud.meter, {_alpha: 0, delay: 1, time: 0.25, delay: 0, transition: "easeInOutSine"});
   clamp1.onEnterFrame = function()
   {
      if(this.arm._y > extendTarg)
      {
         this.arm._y -= 4;
      }
      else if(this.arm.rightClamp._rotation > -30)
      {
         this.arm.rightClamp._rotation -= 5;
         this.arm.leftClamp._rotation += 5;
      }
      else
      {
         pull();
      }
      this._parent.clamp2.arm._y = this.arm._y;
      this._parent.clamp2.arm.rightClamp._rotation = this.arm.rightClamp._rotation;
      this._parent.clamp2.arm.leftClamp._rotation = this.arm.leftClamp._rotation;
   };
}
function pull()
{
   gameState = "Pulling";
   clamp1.set1 = false;
   clamp1.set2 = false;
   clamp1.onEnterFrame = function()
   {
      if(this.arm._y > releaseTarg)
      {
         if(this.arm.rightClamp._rotation < 0)
         {
            this.arm.rightClamp._rotation += 5;
            this.arm.leftClamp._rotation -= 5;
         }
         else
         {
            this.set2 = true;
         }
         gameState = "Opening";
      }
      else if(onOne)
      {
         if(char1.avatar._yscale < 200)
         {
            char1.avatar._yscale += 3;
         }
      }
      else if(char1.avatar._xscale < 200)
      {
         char1.avatar._xscale += 3;
      }
      if(this.arm._y < defaultRest)
      {
         this.arm._y += 4;
      }
      else
      {
         this.set1 = true;
      }
      if(this.set1 == true && this.set2 == true)
      {
         delete this.onEnterFrame;
         rotate();
      }
      this._parent.clamp2.arm._y = this.arm._y;
      this._parent.clamp2.arm.rightClamp._rotation = this.arm.rightClamp._rotation;
      this._parent.clamp2.arm.leftClamp._rotation = this.arm.leftClamp._rotation;
   };
}
char1._alpha = 100;
hud.meter._alpha = 0;
delete char1.onRollOver;
delete char1.onPress;
bg.onRollOver = _root.useArrow;
_root.pointer.gotoAndStop("arrow");
var onOne = true;
var rot = {targ1: 0, targ2: 180};
var extendTarg = 305;
var releaseTarg = 400;
var defaultRest = 435;
var defaultExtend = 305;
var showGuideNum = 0;
var fallSpeed = 0;
var meterXSpeed = 0.1;
var meterCenterX = 102;
var meterAngle = -1;
var meterRange = 100;
var originalHeight = char1.avatar._yscale;
var originalWidth = char1.avatar._xscale;
var gameState = "ReadyForRotate";
rotate();
var originalBodyPos = char1.avatar.body._y;
this.onEnterFrame = function() /*: 7 */
{
   if(gameState != "Pulling")
   {
      if(char1.avatar._yscale > originalHeight)
      {
         char1.avatar._yscale -= 0.25;
      }
      if(char1.avatar._xscale > originalWidth)
      {
         char1.avatar._xscale -= 0.25;
      }
   }
   if(gameState != "Pulling")
   {
      if(Math.abs(100 - char1.avatar._yscale) < 10)
      {
         if(Math.abs(100 - char1.avatar._xscale) < 10)
         {
            delete this.onEnterFrame;
            delete bg.onPress;
            caurina.transitions.Tweener.addTween(hud.meter, {_alpha: 0, time: 0.25, transition: "easeInOutSine", onComplete: function()
            {
               hud._visible = false;
            }});
            _root.trc("GAME OVER");
            gameState = "GameOver";
            releaseMike();
         }
      }
   }
   char1.avatar.body._y = originalBodyPos;
};
bg.onPress = function()
{
   switch(gameState)
   {
      case "ReadyForRotate":
         rotate();
         break;
      case "Rotating":
         break;
      case "ReadyForPull":
         startPull();
         break;
      case "Pulling":
         break;
      case "Opening":
         break;
      case "Extending":
         break;
   }
};
hud.meter.onEnterFrame = function()
{
   if(gameState != "Pulling" && gameState != "Extending" && gameState != "Opening")
   {
      this.arrows._x = meterCenterX + Math.sin(meterAngle) * meterRange;
      meterAngle += meterXSpeed;
   }
};
