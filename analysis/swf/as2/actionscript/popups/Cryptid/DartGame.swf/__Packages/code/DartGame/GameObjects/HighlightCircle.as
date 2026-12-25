class code.DartGame.GameObjects.HighlightCircle
{
   var _beingRevealed;
   var _currentMaskProgress;
   var _highlightCircleClip;
   var _highlightCircleContainer;
   var _highlightCircleMask;
   static var _LIBRARY_ID_HIGHLIGHT_CIRCLE = "HighlightCircle";
   function HighlightCircle(container, id)
   {
      this._highlightCircleContainer = container.createEmptyMovieClip("highlightCircleContainer_INSTANCE_" + id,container.getNextHighestDepth());
      this._highlightCircleContainer._visible = false;
      this._highlightCircleClip = this._highlightCircleContainer.attachMovie(_LIBRARY_ID_HIGHLIGHT_CIRCLE,"highlightCircle_INSTANCE_" + id,this._highlightCircleContainer.getNextHighestDepth());
      this._highlightCircleMask = this._highlightCircleContainer.createEmptyMovieClip("highlightCircleMask_INSTANCE_" + id,this._highlightCircleContainer.getNextHighestDepth());
      this._highlightCircleClip.setMask(this._highlightCircleMask);
      this._beingRevealed = false;
   }
   function moveTo(newLocation)
   {
      this._highlightCircleContainer._x = newLocation.x;
      this._highlightCircleContainer._y = newLocation.y;
   }
   function beginReveal()
   {
      if(this._beingRevealed)
      {
         return undefined;
      }
      this._currentMaskProgress = 0;
      this.redrawMask(this._currentMaskProgress);
      this._highlightCircleContainer._visible = true;
      this._highlightCircleContainer.onEnterFrame = mx.utils.Delegate.create(this,this.animateCircle);
   }
   function animateCircle()
   {
      this._currentMaskProgress += 0.02617993877991494;
      if(this._currentMaskProgress >= 1.5707963267948966)
      {
         this.redrawMask(100);
         this.stopReveal();
      }
      else
      {
         this.redrawMask(100 * Math.sin(this._currentMaskProgress));
      }
   }
   function redrawMask(percentage)
   {
      var _loc2_ = this._highlightCircleClip._width / 2 + 10;
      var _loc4_ = -1.5707963267948966;
      var _loc3_ = (percentage / 100 * 360 - 90) * 3.141592653589793 / 180;
      this._highlightCircleMask.lineStyle(3,0,0);
      this._highlightCircleMask.moveTo(0,0);
      this._highlightCircleMask.beginFill(0,100);
      this._highlightCircleMask.lineTo(_loc2_ * Math.cos(_loc4_),_loc2_ * Math.sin(_loc4_));
      if(_loc4_ >= -1.5707963267948966 && _loc4_ <= 1.5707963267948966 && _loc3_ >= -1.5707963267948966 && _loc3_ <= 1.5707963267948966)
      {
         this._highlightCircleMask.lineTo(_loc2_,_loc2_ * Math.sin(_loc4_));
         this._highlightCircleMask.lineTo(_loc2_,_loc2_ * Math.sin(_loc3_));
      }
      else if(_loc4_ >= 1.5707963267948966 && _loc4_ <= 4.71238898038469 && _loc3_ >= 1.5707963267948966 && _loc3_ <= 4.71238898038469)
      {
         this._highlightCircleMask.lineTo(- _loc2_,_loc2_ * Math.sin(_loc4_));
         this._highlightCircleMask.lineTo(- _loc2_,_loc2_ * Math.sin(_loc3_));
      }
      else if(_loc4_ >= -1.5707963267948966 && _loc4_ <= 1.5707963267948966)
      {
         this._highlightCircleMask.lineTo(_loc2_,_loc2_ * Math.sin(_loc4_));
         this._highlightCircleMask.lineTo(_loc2_,_loc2_);
         if(_loc3_ <= 3.141592653589793)
         {
            this._highlightCircleMask.lineTo(_loc2_ * Math.cos(_loc3_),_loc2_);
         }
         else
         {
            this._highlightCircleMask.lineTo(- _loc2_,_loc2_);
            this._highlightCircleMask.lineTo(- _loc2_,_loc2_ * Math.sin(_loc3_));
         }
      }
      else
      {
         this._highlightCircleMask.lineTo(- _loc2_,_loc2_ * Math.sin(_loc4_));
         this._highlightCircleMask.lineTo(- _loc2_,- _loc2_);
         if(_loc3_ <= 6.283185307179586)
         {
            this._highlightCircleMask.lineTo(_loc2_ * Math.cos(_loc3_),- _loc2_);
         }
         else
         {
            this._highlightCircleMask.lineTo(_loc2_,- _loc2_);
            this._highlightCircleMask.lineTo(_loc2_,_loc2_ * Math.sin(_loc3_));
         }
      }
      this._highlightCircleMask.lineTo(_loc2_ * Math.cos(_loc3_),_loc2_ * Math.sin(_loc3_));
      this._highlightCircleMask.lineTo(0,0);
      this._highlightCircleMask.endFill();
   }
   function show()
   {
      if(this._beingRevealed)
      {
         this.stopReveal();
      }
      this.redrawMask(100);
      this._highlightCircleContainer._visible = true;
   }
   function hide()
   {
      if(this._beingRevealed)
      {
         this.stopReveal();
      }
      this.redrawMask(0);
      this._highlightCircleContainer._visible = false;
   }
   function stopReveal()
   {
      delete this._highlightCircleContainer.onEnterFrame;
      this._beingRevealed = false;
   }
}
