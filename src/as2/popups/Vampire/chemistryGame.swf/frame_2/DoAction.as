function addCells()
{
   for(var _loc3_ = 0; _loc3_ < numCells; _loc3_++)
   {
      _loc1_ = cellContainer.attachMovie("NewCell", "cell" + cellContainer.getNextHighestDepth(), cellContainer.getNextHighestDepth());
      _loc2_ = randRange(0, 360);
      _loc4_ = randRange(0, 150);
      _loc1_._x = Math.cos(_loc2_) * _loc4_;
      _loc1_._y = Math.sin(_loc2_) * _loc4_;
      _loc1_._xscale = _loc1_._yscale = 80;
      cellArray.push(_loc1_);
      _loc1_.onEnterFrame = cellOnEF;
   }
}
function cellOnEF()
{
   this._x += Math.random() - 0.5;
   this._y += Math.random() - 0.5;
}
function dropFluid() /*: 9 */
{
   if(!testing)
   {
      if(!gameOver)
      {
         if(mandrakeDoses + wolfsbaneDoses + garlicDoses > 0)
         {
            if(wolfsbaneDoses == 3 && garlicDoses == 3 && mandrakeDoses == 1)
            {
               gameOver = true;
               gameWon = true;
            }
            else if(wolfsbaneDoses == 3 && garlicDoses == 3 && _root.camera.scene.char.avatar.checkItem(_root.camera.scene.mandrakeNum) == false)
            {
               twoCorrect = true;
            }
            _root.pointer.gotoAndStop("loading");
            testing = true;
            liquidDrop.liquidM.play();
            liquidDrop.liquidW.play();
            liquidDrop.liquidG.play();
            if(garlicDoses > 0)
            {
               cellArray[0].cillia.play();
               cellArray[1].cillia.play();
               cellArray[2].cillia.play();
               cellArray[3].cillia.play();
               cellArray[4].cillia.play();
            }
            if(mandrakeDoses > 0)
            {
               cellArray[0].chambers.play();
               cellArray[1].chambers.play();
               cellArray[2].chambers.play();
               cellArray[3].chambers.play();
               cellArray[4].chambers.play();
            }
            if(wolfsbaneDoses == 1)
            {
               caurina.transitions.Tweener.addTween(cellArray[0], {_xscale: 95, _yscale: 95, time: 0.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[1], {_xscale: 95, _yscale: 95, time: 0.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[2], {_xscale: 95, _yscale: 95, time: 0.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[3], {_xscale: 95, _yscale: 95, time: 0.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[4], {_xscale: 95, _yscale: 95, time: 0.5, delay: 0, transition: "easeInOutSine"});
            }
            else if(wolfsbaneDoses == 2)
            {
               caurina.transitions.Tweener.addTween(cellArray[0], {_xscale: 107, _yscale: 107, time: 1, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[1], {_xscale: 107, _yscale: 107, time: 1, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[2], {_xscale: 107, _yscale: 107, time: 1, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[3], {_xscale: 107, _yscale: 107, time: 1, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[4], {_xscale: 107, _yscale: 107, time: 1, delay: 0, transition: "easeInOutSine"});
            }
            else if(wolfsbaneDoses == 3)
            {
               caurina.transitions.Tweener.addTween(cellArray[0], {_xscale: 120, _yscale: 120, time: 1.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[1], {_xscale: 120, _yscale: 120, time: 1.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[2], {_xscale: 120, _yscale: 120, time: 1.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[3], {_xscale: 120, _yscale: 120, time: 1.5, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[4], {_xscale: 120, _yscale: 120, time: 1.5, delay: 0, transition: "easeInOutSine"});
            }
            else if(wolfsbaneDoses > 3)
            {
               caurina.transitions.Tweener.addTween(cellArray[0], {_xscale: 130, _yscale: 130, time: 2, delay: 0, transition: "easeInOutSine", onComplete: killCells});
               caurina.transitions.Tweener.addTween(cellArray[1], {_xscale: 130, _yscale: 130, time: 2, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[2], {_xscale: 130, _yscale: 130, time: 2, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[3], {_xscale: 130, _yscale: 130, time: 2, delay: 0, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(cellArray[4], {_xscale: 130, _yscale: 130, time: 2, delay: 0, transition: "easeInOutSine"});
            }
            caurina.transitions.Tweener.addTween(vampCell, {_alpha: 80, time: 0, delay: 5, transition: "easeInOutSine", onComplete: backupCells});
            tweenFluid(true);
         }
      }
   }
}
function killCells()
{
   killCell(cellArray[0]);
   killCell(cellArray[1]);
   killCell(cellArray[2]);
   killCell(cellArray[3]);
   killCell(cellArray[4]);
}
function killCell(c)
{
   delete c.onEnterFrame;
   c.play();
}
function backupCells() /*: 9 */
{
   if(gameWon)
   {
      testComment();
   }
   else if(cellArray[0]._currentframe == 1)
   {
      caurina.transitions.Tweener.addTween(cellArray[0], {_xscale: 80, _yscale: 80, time: 2, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cellArray[1], {_xscale: 80, _yscale: 80, time: 2, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cellArray[2], {_xscale: 80, _yscale: 80, time: 2, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cellArray[3], {_xscale: 80, _yscale: 80, time: 2, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cellArray[4], {_xscale: 80, _yscale: 80, time: 2, delay: 0, transition: "easeInOutSine"});
      vampCell.onEnterFrame = function()
      {
         for(var _loc3_ = 0; _loc3_ < cellArray.length; _loc3_++)
         {
            if(cellArray[_loc3_].cillia._currentframe > 1)
            {
               cellArray[_loc3_].cillia.prevFrame();
            }
            if(cellArray[_loc3_].chambers._currentframe > 1)
            {
               cellArray[_loc3_].chambers.prevFrame();
            }
         }
         if(cellArray[0].cillia._currentframe == 1 && cellArray[1].cillia._currentframe == 1 && cellArray[2].cillia._currentframe == 1 && cellArray[3].cillia._currentframe == 1 && cellArray[4].cillia._currentframe == 1)
         {
            if(cellArray[0].chambers._currentframe == 1 && cellArray[1].chambers._currentframe == 1 && cellArray[2].chambers._currentframe == 1 && cellArray[3].chambers._currentframe == 1 && cellArray[4].chambers._currentframe == 1)
            {
               mandrakeDoses = 0;
               wolfsbaneDoses = 0;
               garlicDoses = 0;
               _root.pointer.gotoAndStop("arrow");
               testComment();
               delete this.onEnterFrame;
            }
         }
      };
   }
   else
   {
      gameOver = true;
      _root.pointer.gotoAndStop("arrow");
      testComment();
   }
}
function testComment()
{
   testsCompleted++;
   char.coordinates.x = 20;
   char.coordinates.y = 0;
   char.localToGlobal(char.coordinates);
   char.coordinates.x += 25;
   char.talkHeight = 120;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   if(gameOver)
   {
      if(gameWon)
      {
         charPhrase = "Success! I've\nfound the formula!";
      }
      else
      {
         charPhrase = "The cells were destroyed!\nI need to try another formula.";
      }
      _root.manualSay(char, charPhrase);
      char.sayFunction = function()
      {
         if(gameWon)
         {
            _root.closePopupFunction = function()
            {
               _root.camera.scene.getSyringe();
               delete _root.closePopupFunction;
            };
         }
         _root.popupClose.btnClose.onRelease();
         delete this.sayFunction;
      };
   }
   else
   {
      if(twoCorrect)
      {
         charPhrase = "Now I just need to\nfind that mandrake!";
      }
      else if(testsCompleted > 3)
      {
         if(testsCompleted % 2 == 0)
         {
            charPhrase = "Maybe I should test\none ingredient at a time\nto see what they do!";
         }
         else
         {
            charPhrase = "Hmm... Something isn't\nright. I need to adjust\nthe formula!";
         }
      }
      else
      {
         charPhrase = "Hmm... Something isn't\nright. I need to adjust\nthe formula!";
      }
      _root.manualSay(char, charPhrase);
      testing = false;
   }
   twoCorrect = false;
}
function suckFluid() /*: 9 */
{
   if(!gameOver)
   {
      if(!testing)
      {
         switch(this)
         {
            case mandrake:
               if(mandrakeDoses + wolfsbaneDoses + garlicDoses < 7)
               {
                  mandrakeDoses++;
                  tweenFluid();
               }
               break;
            case wolfsbane:
               if(mandrakeDoses + wolfsbaneDoses + garlicDoses < 7)
               {
                  wolfsbaneDoses++;
                  tweenFluid();
               }
               break;
            case garlic:
               if(mandrakeDoses + wolfsbaneDoses + garlicDoses < 7)
               {
                  garlicDoses++;
                  tweenFluid();
               }
               break;
         }
         _loc4_ = mandrakeDoses / (mandrakeDoses + wolfsbaneDoses + garlicDoses) * 50 + 30;
         _loc2_ = wolfsbaneDoses / (mandrakeDoses + wolfsbaneDoses + garlicDoses) * 50 + 30;
         _loc3_ = garlicDoses / (mandrakeDoses + wolfsbaneDoses + garlicDoses) * 50 + 50;
         if(_loc4_ == 30)
         {
            _loc4_ = 0;
         }
         if(_loc2_ == 30)
         {
            _loc2_ = 0;
         }
         if(_loc3_ == 50)
         {
            _loc3_ = 0;
         }
         caurina.transitions.Tweener.addTween(this._parent.pip.mandrake, {_alpha: _loc4_, time: 0.5, delay: 0, transition: "easeInOutSine"});
         caurina.transitions.Tweener.addTween(this._parent.pip.wolfsbane, {_alpha: _loc2_, time: 0.5, delay: 0, transition: "easeInOutSine"});
         caurina.transitions.Tweener.addTween(this._parent.pip.garlic, {_alpha: _loc3_, time: 0.5, delay: 0, transition: "easeInOutSine"});
         liquidDrop.liquidM._alpha = _loc4_;
         liquidDrop.liquidW._alpha = _loc2_;
         liquidDrop.liquidG._alpha = _loc3_;
      }
   }
}
function tweenFluid(zeroOut) /*: 8 7 */
{
   var _loc1_ = 0;
   var _loc2_ = mandrakeDoses + wolfsbaneDoses + garlicDoses;
   if(zeroOut)
   {
      _loc2_ = 0;
   }
   switch(_loc2_)
   {
      case 0:
         _loc1_ = maskPos0;
         break;
      case 1:
         _loc1_ = maskPos1;
         break;
      case 2:
         _loc1_ = maskPos2;
         break;
      case 3:
         _loc1_ = maskPos3;
         break;
      case 4:
         _loc1_ = maskPos4;
         break;
      case 5:
         _loc1_ = maskPos5;
         break;
      case 6:
         _loc1_ = maskPos6;
         break;
      case 7:
         _loc1_ = maskPos7;
         break;
   }
   caurina.transitions.Tweener.addTween(pip.masker, {_y: _loc1_, time: 0.5, delay: 0, transition: "easeInOutSine"});
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
caurina.transitions.properties.ColorShortcuts.init();
var easing = 0.2;
var testing = false;
var mandrakeDoses = 0;
var wolfsbaneDoses = 0;
var garlicDoses = 0;
var maskPos0 = 161;
var maskPos1 = 124;
var maskPos2 = 105;
var maskPos3 = 85;
var maskPos4 = 66;
var maskPos5 = 47;
var maskPos6 = 28;
var maskPos7 = 8;
var gameOver = false;
var gameWon = false;
var twoCorrect = false;
var numCells = 5;
var cellArray = [];
var charPhrase = "";
var testsCompleted = 0;
pip.masker._y = maskPos0;
pip.mandrake._alpha = 0;
pip.wolfsbane._alpha = 0;
pip.garlic._alpha = 0;
garlic.hitArea = garlic.hit;
wolfsbane.hitArea = wolfsbane.hit;
mandrake.hitArea = mandrake.hit;
mandrake.onPress = suckFluid;
wolfsbane.onPress = suckFluid;
garlic.onPress = suckFluid;
microscope.hitArea = microscope.hit;
microscope.onRollOver = function()
{
   if(mandrakeDoses + wolfsbaneDoses + garlicDoses > 0)
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   }
};
microscope.onPress = dropFluid;
if(_root.camera.scene.char.avatar.checkItem(_root.camera.scene.mandrakeNum))
{
   mandrake._visible = true;
   mandrake.onRollOver = function()
   {
      if(!testing)
      {
         _root.useArrow();
         _root.pointer.gotoAndStop("pointer");
      }
   };
}
else
{
   mandrake._visible = false;
}
if(_root.camera.scene.char.avatar.checkItem(_root.camera.scene.wolfsbaneNum))
{
   wolfsbane._visible = true;
   wolfsbane.onRollOver = function()
   {
      if(!testing)
      {
         _root.useArrow();
         _root.pointer.gotoAndStop("pointer");
      }
   };
}
else
{
   wolfsbane._visible = false;
}
if(_root.camera.scene.char.avatar.checkItem(_root.camera.scene.garlicNum))
{
   garlic._visible = true;
   garlic.onRollOver = function()
   {
      if(!testing)
      {
         _root.useArrow();
         _root.pointer.gotoAndStop("pointer");
      }
   };
}
else
{
   garlic._visible = false;
}
var wait = 0;
this.onEnterFrame = function() /*: 6 */
{
   wait++;
   if(wait > 10)
   {
      caurina.transitions.Tweener.addTween(blocker, {_alpha: 0, time: 0.5, delay: 0, transition: "easeInOutSine"});
      delete this.onEnterFrame;
   }
};
addCells();
pip.onEnterFrame = function()
{
   this._x += (_xmouse - this._x) * easing;
   this._y += (_ymouse - (this._y - 10)) * easing;
   this._rotation = (0 - (_xmouse - this._x)) * 0.4 + 25;
   for(var _loc7_ = 0; _loc7_ < numCells - 1; _loc7_++)
   {
      _loc3_ = cellArray[_loc7_];
      for(_loc6_ = _loc7_ + 1; _loc6_ < numCells; _loc6_++)
      {
         _loc2_ = cellArray[_loc6_];
         _loc5_ = _loc2_._x - _loc3_._x;
         _loc4_ = _loc2_._y - _loc3_._y;
         _loc8_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         if(_loc8_ < 60)
         {
            if(_loc5_ < 0)
            {
               _loc3_._x += 1;
               _loc2_._x -= 1;
            }
            else
            {
               _loc3_._x -= 1;
               _loc2_._x += 1;
            }
            if(_loc4_ > 0)
            {
               _loc3_._y -= 1;
               _loc2_._y += 1;
            }
            else
            {
               _loc3_._y += 1;
               _loc2_._y -= 1;
            }
         }
      }
   }
};
bg.onRollOver = function()
{
   if(!testing)
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("arrow");
   }
};
_root.popupClose.btnClose.onPress = function()
{
   _root.hideSay(char);
};
