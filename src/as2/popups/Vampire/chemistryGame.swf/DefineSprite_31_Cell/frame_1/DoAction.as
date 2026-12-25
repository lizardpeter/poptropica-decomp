function stage0_normalEF()
{
   if(this._parent._parent.recStage == 0)
   {
      this._x += Math.random() - 0.5;
      this._y += Math.random() - 0.5;
      for(_loc2_ = 0; _loc2_ < cgArray.length; _loc2_++)
      {
         cgArray[_loc2_].c1._rotation = Math.sin(cgArray[_loc2_].ang) * cilliaRange;
         cgArray[_loc2_].c2._rotation = -cgArray[_loc2_].c1._rotation;
         if(cilliaSpeed != 0)
         {
            cgArray[_loc2_].ang += cilliaSpeed + cgArray[_loc2_].speedOffset;
         }
      }
   }
   else if(this._parent._parent.recStage == 1)
   {
      this._x += Math.random() - 0.5;
      this._y += Math.random() - 0.5;
   }
   else if(this._parent._parent.recStage == 2)
   {
      this._x += Math.random() - 0.5;
      this._y += Math.random() - 0.5;
   }
}
function m1() /*: 8 */
{
   caurina.transitions.Tweener.addTween(this, {_xscale: 120, _yscale: 120, time: 1, delay: 0, transition: "easeInOutSine", onComplete: m1_2});
}
function m1_2() /*: 8 */
{
   caurina.transitions.Tweener.addTween(this, {_xscale: 100, _yscale: 100, time: 1, delay: 2, transition: "easeInOutSine", onComplete: function()
   {
      testing = false;
   }});
}
function m2() /*: 11 */
{
   var _loc2_ = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
   _loc2_._alpha = 0;
   _loc2_.speedOffset = Math.random() * 0.2 - 0.2;
   _loc2_.ang = 0;
   cgArray.push(_loc2_);
   caurina.transitions.Tweener.addTween(cgArray[0], {_rotation: 90, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[1], {_rotation: 180, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[2], {_rotation: cgArray[2]._rotation - 10, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[3], {_rotation: 0, _alpha: 100, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(this, {_xscale: 120, _yscale: 120, time: 1, delay: 0, transition: "easeInOutSine", onComplete: m2_2});
}
function m2_2() /*: 10 */
{
   caurina.transitions.Tweener.addTween(cgArray[0], {_rotation: 40, time: 1, delay: 4, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[1], {_rotation: 160, time: 1, delay: 4, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[2], {_rotation: cgArray[2]._rotation + 10, time: 1, delay: 4, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[3], {_alpha: 0, time: 1, delay: 4, transition: "easeInOutSine", onComplete: m2_3});
   caurina.transitions.Tweener.addTween(this, {_xscale: 100, _yscale: 100, time: 1, delay: 5, transition: "easeInOutSine"});
}
function m2_3()
{
   testing = false;
   cgArray[3].removeMovieClip();
   cgArray.pop();
}
function m3(kill) /*: 14 13 */
{
   var _loc2_ = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
   _loc2_._alpha = 0;
   _loc2_.speedOffset = Math.random() * 0.2 - 0.2;
   _loc2_.ang = 0;
   cgArray.push(_loc2_);
   var _loc4_ = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
   _loc4_._alpha = 0;
   _loc4_.speedOffset = Math.random() * 0.2 - 0.2;
   _loc4_.ang = 0;
   cgArray.push(_loc4_);
   var _loc3_ = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
   _loc3_._alpha = 0;
   _loc3_.speedOffset = Math.random() * 0.2 - 0.2;
   _loc3_.ang = 0;
   cgArray.push(_loc3_);
   _loc2_._rotation = 340;
   _loc4_._rotation = 220;
   _loc3_._rotation = 100;
   caurina.transitions.Tweener.addTween(cgArray[3], {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[4], {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[5], {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine"});
   if(kill)
   {
      caurina.transitions.Tweener.addTween(this, {_xscale: 120, _yscale: 120, time: 3, delay: 0, transition: "easeInOutSine", onStart: m3_4});
   }
   else
   {
      caurina.transitions.Tweener.addTween(this, {_xscale: 120, _yscale: 120, time: 1, delay: 0, transition: "easeInOutSine", onComplete: m3_2});
   }
}
function m3_2() /*: 9 */
{
   caurina.transitions.Tweener.addTween(cgArray[3], {_alpha: 0, time: 1, delay: 4, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[4], {_alpha: 0, time: 1, delay: 4, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cgArray[5], {_alpha: 0, time: 1, delay: 4, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(this, {_xscale: 100, _yscale: 100, time: 1, delay: 4, transition: "easeInOutSine", onComplete: m3_3});
}
function m3_3()
{
   testing = false;
   cgArray[3].removeMovieClip();
   cgArray[4].removeMovieClip();
   cgArray[5].removeMovieClip();
   cgArray.pop();
   cgArray.pop();
   cgArray.pop();
}
function m3_4() /*: 3 */
{
   wait = 0;
   this.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < cgArray.length; _loc2_++)
      {
         cgArray[_loc2_].c1._rotation = Math.sin(cgArray[_loc2_].ang) * cilliaRange;
         cgArray[_loc2_].c2._rotation = -cgArray[_loc2_].c1._rotation;
         cgArray[_loc2_].ang += cilliaSpeed + cgArray[_loc2_].speedOffset;
      }
      this._x += randRange(-5, 5);
      this._y += randRange(-5, 5);
      wait++;
      if(wait > 90)
      {
         testing = false;
         this.bg.gotoAndStop("splat");
         caurina.transitions.Tweener.removeTweens(this);
         this._xscale = 100;
         this._yscale = 100;
         cgArray[3].removeMovieClip();
         cgArray[4].removeMovieClip();
         cgArray[5].removeMovieClip();
         cgArray.pop();
         cgArray.pop();
         cgArray.pop();
         cgArray[0]._visible = false;
         cgArray[1]._visible = false;
         cgArray[2]._visible = false;
         delete this.onEnterFrame;
      }
   };
}
function m9() /*: 7 */
{
   caurina.transitions.Tweener.addTween(this.red, {_alpha: 80, time: 1, delay: 0, transition: "easeInOutSine", onComplete: m9_2});
}
function m9_2() /*: 9 */
{
   caurina.transitions.Tweener.addTween(this.red, {_alpha: 0, time: 1, delay: 1, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(this, {_saturation: 0, time: 1, delay: 1, transition: "easeInOutSine", onStart: function()
   {
      delete this._parent.onEnterFrame;
   }, onComplete: function()
   {
      testing = false;
   }});
}
function m10() /*: 7 */
{
   caurina.transitions.Tweener.addTween(this.red, {_alpha: 80, time: 1, delay: 0, transition: "easeInOutSine", onComplete: m10_2});
}
function m10_2() /*: 9 */
{
   caurina.transitions.Tweener.addTween(this.red, {_alpha: 0, time: 1, delay: 2, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(this, {_saturation: 0, time: 1, delay: 2, transition: "easeInOutSine", onStart: function()
   {
      delete this._parent.onEnterFrame;
   }, onComplete: function()
   {
      testing = false;
   }});
}
function m11() /*: 7 */
{
   caurina.transitions.Tweener.addTween(this.red, {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine", onComplete: function()
   {
      testing = false;
   }});
   caurina.transitions.Tweener.addTween(cg1, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cg2, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cg3, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
}
function m12() /*: 7 */
{
   caurina.transitions.Tweener.addTween(this.red, {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine", onComplete: m12_2});
   caurina.transitions.Tweener.addTween(cg1, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cg2, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(cg3, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
   this.onEnterFrame = function()
   {
      this._x += randRange(-5, 5);
      this._y += randRange(-5, 5);
   };
}
function m12_2()
{
   testing = false;
   delete this._parent.onEnterFrame;
   this._alpha = 0;
   this._parent.bg.gotoAndStop("splat");
}
function w1() /*: 8 */
{
   var _loc6_ = this.attachMovie("Water", "water" + this.getNextHighestDepth(), this.getNextHighestDepth());
   caurina.transitions.Tweener.addTween(this, {_alpha: 100, time: 0, delay: 2, transition: "easeInOutSine", onComplete: function()
   {
      testing = false;
   }});
}
function w2() /*: 7 */
{
   for(var _loc1_ = 0; _loc1_ < cgArray.length; _loc1_++)
   {
      cgArray[_loc1_].c1._alpha = 0;
      cgArray[_loc1_].c2._alpha = 0;
      caurina.transitions.Tweener.addTween(cgArray[_loc1_].c1, {_alpha: 100, time: 1, delay: 2, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cgArray[_loc1_].c2, {_alpha: 100, time: 1, delay: 2, transition: "easeInOutSine", onComplete: function()
      {
         testing = false;
      }});
   }
}
function w3() /*: 7 */
{
   for(var _loc1_ = 0; _loc1_ < cgArray.length; _loc1_++)
   {
      caurina.transitions.Tweener.addTween(cgArray[_loc1_].c1, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cgArray[_loc1_].c2, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: function()
      {
         testing = false;
      }});
   }
}
function w4() /*: 9 */
{
   for(var _loc2_ = 0; _loc2_ < cgArray.length; _loc2_++)
   {
      caurina.transitions.Tweener.addTween(cgArray[_loc2_].c1, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(cgArray[_loc2_].c2, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: function()
      {
         testing = false;
      }});
      caurina.transitions.Tweener.addTween(this, {_saturation: 0, time: 1, delay: 0, transition: "easeInOutSine"});
      delete this.onEnterFrame;
   }
}
function g1(delay, kill)
{
   this.bg.onEnterFrame = function()
   {
      if(cilliaSpeed > 0)
      {
         cilliaSpeed -= 0.01;
      }
      else
      {
         cilliaSpeed = 0;
         var wait = 0;
         if(delay != 1000)
         {
            this.onEnterFrame = function()
            {
               wait++;
               if(wait > delay)
               {
                  this.onEnterFrame = function()
                  {
                     if(cilliaSpeed < 0.5)
                     {
                        cilliaSpeed += 0.01;
                     }
                     else
                     {
                        cilliaSpeed = 0.5;
                        testing = false;
                        delete this.onEnterFrame;
                     }
                  };
               }
            };
         }
         else if(kill)
         {
            trace("Kill");
            testing = false;
            delete this._parent.onEnterFrame;
         }
         else
         {
            testing = false;
            delete this.onEnterFrame;
         }
      }
   };
}
function g4() /*: 7 */
{
   caurina.transitions.Tweener.addTween(this, {_saturation: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: function()
   {
      testing = false;
   }});
   delete this.onEnterFrame;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
caurina.transitions.properties.ColorShortcuts.init();
var cgArray = [];
var cilliaSpeed = 0.5;
var cilliaRange = 15;
var testing = false;
var cg1 = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
cgArray.push(cg1);
var cg2 = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
cgArray.push(cg2);
var cg3 = this.attachMovie("CilliaGroup", "cilliaGroup" + this.getNextHighestDepth(), this.getNextHighestDepth());
cgArray.push(cg3);
cg1._rotation = 40;
cg2._rotation = 160;
cg3._rotation = 280;
cg1.speedOffset = Math.random() * 0.2 - 0.2;
cg2.speedOffset = Math.random() * 0.2 - 0.2;
cg3.speedOffset = Math.random() * 0.2 - 0.2;
cg1.ang = 0;
cg2.ang = 0;
cg3.ang = 0;
this.onEnterFrame = stage0_normalEF;
