class Segment
{
   var mClip;
   var mContainer;
   var mRotate;
   var mScale;
   var mTarget;
   var mIntersection = false;
   var mSize = 28;
   var TARGET_RANGE = 0.8;
   function Segment(container, target, asset, size, intersection, scale)
   {
      this.mContainer = container;
      this.mTarget = target;
      this.mSize = size;
      this.mIntersection = intersection;
      this.mScale = scale;
      var _loc2_ = container.getNextHighestDepth();
      this.mClip = container.attachMovie(asset,asset + _loc2_,_loc2_);
      this.mClip._xscale = this.mClip._yscale = scale;
      this.mRotate = new MouseRotate(container,this.mClip,5);
      this.mRotate.setRotationTarget(target);
   }
   function update()
   {
      var _loc3_ = this.mClip._x - this.mTarget._x;
      var _loc2_ = this.mClip._y - this.mTarget._y;
      var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      if(_loc4_ > this.mSize)
      {
         _loc3_ /= _loc4_;
         _loc2_ /= _loc4_;
         _loc3_ *= this.mSize;
         _loc2_ *= this.mSize;
         this.mClip._x = this.mTarget._x + _loc3_;
         this.mClip._y = this.mTarget._y + _loc2_;
      }
      this.mRotate.updateToTargetRotation();
      if(!caurina.transitions.Tweener.isTweening(this.mClip))
      {
         if(this.mClip._rotation < 0 && this.mClip._xscale < 0)
         {
            caurina.transitions.Tweener.addTween(this.mClip,{time:0.25,transition:"easeInSine",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0,transition:"linear",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:this.mScale});
         }
         else if(this.mClip._rotation > 0 && this.mClip._xscale > 0)
         {
            caurina.transitions.Tweener.addTween(this.mClip,{time:0.25,transition:"easeInSine",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0,transition:"linear",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:- this.mScale});
         }
      }
   }
   function isIntersection()
   {
      return this.mIntersection;
   }
   function getClip()
   {
      return this.mClip;
   }
}
