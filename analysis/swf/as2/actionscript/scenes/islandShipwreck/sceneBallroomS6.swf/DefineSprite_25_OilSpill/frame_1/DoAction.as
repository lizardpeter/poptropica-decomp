function makeOil()
{
   var _loc3_ = 5 + Math.ceil((100 - spillIntensity) / 4);
   var _loc2_;
   if(counter % _loc3_ == 0)
   {
      this.attachMovie("Oil","oil" + oilNum,this.getNextHighestDepth());
      _loc2_ = this["oil" + oilNum];
      _loc2_.xSpeed = randRange(0,2);
      _loc2_.ySpeed = randRange(-2,1);
      _loc2_.bg._rotation = Math.random() * 360;
      _loc2_.rot = randRange(-2,2);
      _loc2_._xscale = _loc2_._yscale = 25;
      _loc2_.onEnterFrame = moveOil;
      oilNum++;
   }
   counter++;
}
function moveOil()
{
   this._x += this.xSpeed;
   this._y += this.ySpeed;
   this._rotation += this.rot;
   if(this._xscale < 200)
   {
      this._xscale += 3;
      this._yscale += 3;
   }
   if(this._xscale > 100)
   {
      this._alpha -= 2;
   }
   if(this._alpha < 1)
   {
      removeMovieClip(this);
   }
}
function startOil()
{
   this.onEnterFrame = makeOil;
}
function stopOil(shad)
{
   delete this.onEnterFrame;
   delete hit.onRollOver;
   delete hit.onRollOut;
   delete hit.onRelease;
   delete _root.camera.scene.water.onEnterFrame;
   _root.camera.scene.sharedContent.alphaDown(_root.oilLeakCounter.oilMeter);
   shad.onEnterFrame = function()
   {
      if(Math.abs(20 - char.avatar.hand1._y) > 1)
      {
         char.avatar.hand1._y += (20 - char.avatar.hand1._y) * 0.06;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   hole.play();
   this.onEnterFrame = function()
   {
      var _loc4_;
      var _loc3_;
      if(shad._alpha > 0)
      {
         shad._alpha -= 1;
      }
      else
      {
         _loc4_ = _root.camera.scene.char.avatar.FunBrain_so.data.s6Spills;
         _loc3_ = _loc4_.split("");
         _loc3_[sNum] = 1;
         _root.camera.scene.char.avatar.FunBrain_so.data.s6Spills = _loc3_.join("");
         _root.camera.scene.sharedContent.setNumOilLeaks();
         shad._visible = false;
         hit._visible = false;
         delete this.onEnterFrame;
      }
   };
   this._parent.deactivateHit(this);
}
function suckOil(shad)
{
   spillIntensity -= randRange(1,3);
   if(spillIntensity < 0)
   {
      spillIntensity = 0;
      stopOil(shad);
   }
   shad._alpha -= 1;
}
function getSpillIntensity()
{
   return spillIntensity;
}
function setPatched()
{
   delete this.onEnterFrame;
   hit._visible = false;
   hole.gotoAndStop("patched");
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var counter = 0;
var oilNum = 0;
var spillIntensity = 100;
var char = _root.camera.scene.char;
if(patched)
{
   setPatched();
}
else
{
   startOil();
}
