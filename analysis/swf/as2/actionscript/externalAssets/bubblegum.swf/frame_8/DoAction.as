function explode()
{
   bubble._visible = glow._visible = false;
   delete glow.onEnterFrame;
   var _loc3_;
   var _loc2_;
   var _loc5_ = 0;
   var _loc4_;
   while(_loc5_ < totalFireworks)
   {
      _loc3_ = createEmptyMovieClip("firework" + _loc5_,getNextHighestDepth());
      _loc3_.numParticles = totalParticles;
      _loc3_.baseX = _loc3_._x;
      _loc3_.baseY = _loc3_._y;
      _loc3_.animationTime = 0;
      _loc3_.travelDistance = randomInteger(25,100);
      _loc3_.travelAngle = randomInteger(0,360) * 3.141592653589793 / 180;
      _loc3_.onEnterFrame = function()
      {
         if(this.animationTime >= 1.5707963267948966)
         {
            if(this.numParticles <= 0)
            {
               numFireworks--;
               if(numFireworks <= 0)
               {
                  this._parent.removeMovieClip();
               }
               this.removeMovieClip();
            }
         }
         else
         {
            this.animationTime += 0.02454369260617026;
            this._x = this.baseX + this.travelDistance * Math.sin(this.animationTime) * Math.cos(this.travelAngle);
            this._y = this.baseY + this.travelDistance * Math.sin(this.animationTime) * Math.sin(this.travelAngle);
         }
      };
      _loc4_ = 0;
      while(_loc4_ < totalParticles)
      {
         _loc2_ = _loc3_.createEmptyMovieClip("fireworkParticle" + _loc5_ + "x" + _loc4_,_loc3_.getNextHighestDepth());
         drawCircle(_loc2_,colorList[_loc5_]);
         _loc2_.baseX = _loc2_._x + Math.pow(-1,randomInteger(0,1)) * randomInteger(0,3);
         _loc2_.baseY = _loc2_._y + Math.pow(-1,randomInteger(0,1)) * randomInteger(0,3);
         _loc2_._x = _loc2_.baseX;
         _loc2_._y = _loc2_.baseY;
         _loc2_.animationTime = 0;
         _loc2_.pauseTime = 15;
         _loc2_.travelDistance = randomInteger(0,25);
         _loc2_.travelAngle = randomInteger(0,360) * 3.141592653589793 / 180;
         _loc2_.onEnterFrame = function()
         {
            this.animationTime += 0.02454369260617026;
            this._x = this.baseX + this.travelDistance * Math.sin(this.animationTime) * Math.cos(this.travelAngle);
            this._y = this.baseY + this.travelDistance * Math.sin(this.animationTime) * Math.sin(this.travelAngle);
            this._alpha = 100 * Math.sin(this.animationTime);
            if(this.animationTime >= 1.5707963267948966)
            {
               this._parent.numParticles--;
               this.removeMovieClip();
            }
         };
         _loc4_ = _loc4_ + 1;
      }
      _loc5_ = _loc5_ + 1;
   }
}
function drawCircle(targetClip, color)
{
   var _loc1_ = 2;
   var _loc4_ = _loc1_ * 0.41421356237309515;
   var _loc3_ = _loc1_ * 1.4142135623730951 / 2;
   targetClip.lineStyle(3,0,0);
   targetClip.moveTo(_loc1_,0);
   targetClip.beginFill(color,100);
   targetClip.curveTo(_loc1_,_loc4_,_loc3_,_loc3_);
   targetClip.curveTo(_loc4_,_loc1_,0,_loc1_);
   targetClip.curveTo(- _loc4_,_loc1_,- _loc3_,_loc3_);
   targetClip.curveTo(- _loc1_,_loc4_,- _loc1_,0);
   targetClip.curveTo(- _loc1_,- _loc4_,- _loc3_,- _loc3_);
   targetClip.curveTo(- _loc4_,- _loc1_,0,- _loc1_);
   targetClip.curveTo(_loc4_,- _loc1_,_loc3_,- _loc3_);
   targetClip.curveTo(_loc1_,- _loc4_,_loc1_,0);
   targetClip.endFill();
}
function randomInteger(lowNumber, highNumber)
{
   return Math.floor(Math.random() * (1 + highNumber - lowNumber)) + lowNumber;
}
var totalParticles = 50;
var totalFireworks = 3;
var numFireworks = totalFireworks;
var colorList = new Array(7964108,14705507,7057773);
glow.t = 0;
glow._xscale = glow._yscale = 50;
glow.onEnterFrame = function()
{
   this.t += 0.32;
   this._alpha = 50 - 50 * Math.cos(this.t);
   this._xscale = this._yscale += 2;
};
