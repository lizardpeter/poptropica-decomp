class code.AppleBobbing.utils.FrameTweenManager
{
   static var TWEEN_TYPE_TRANSLATE = 1;
   static var _TWEEN_TYPE_TRANSLATE_PARAMETER_INDEX_DESTINATION = 0;
   function FrameTweenManager(parentContainer, id)
   {
      this._container = parentContainer.createEmptyMovieClip("frameTweenMC_" + id, parentContainer.getNextHighestDepth());
      this._container.onEnterFrame = mx.utils.Delegate.create(this, this.processTweens);
      this._activeTweens = new Array();
   }
   function animationsExist()
   {
      return this._activeTweens.length > 0;
   }
   function addTween(tweeningMovieClip, tweenType, parameters)
   {
      switch(tweenType)
      {
         case code.AppleBobbing.utils.FrameTweenManager.TWEEN_TYPE_TRANSLATE:
            if(parameters.length > 2)
            {
               parameters.splice(2);
            }
            if(isNaN(parameters[0].x) && isNaN(parameters[0].y))
            {
               parameters[0] = new flash.geom.Point(0, 0);
            }
            else if(isNaN(parameters[0].x))
            {
               parameters[0].x = 0;
            }
            else if(isNaN(parameters[0].y))
            {
               parameters[0].y = 0;
            }
            if(isNaN(parameters[1]))
            {
               parameters[1] = 0;
            }
            parameters.push(Math.atan((parameters[0].y - tweeningMovieClip._y) / (parameters[0].x - tweeningMovieClip._x)));
            if(parameters[0].x < tweeningMovieClip._x)
            {
               parameters[2] += 3.141592653589793;
            }
            if(parameters[0].x == tweeningMovieClip._x)
            {
               if(parameters[0].y == tweeningMovieClip._y)
               {
                  return;
               }
               else if(tweeningMovieClip._y < parameters[0].y)
               {
                  parameters.push(true);
               }
               else
               {
                  parameters.push(false);
               }
            }
            else if(tweeningMovieClip._x < parameters[0].x)
            {
               parameters.push(true);
            }
            else
            {
               parameters.push(false);
            }
            parameters.push(1);
            parameters.push(0);
            parameters.push(flash.geom.Point.distance(new flash.geom.Point(tweeningMovieClip._x, tweeningMovieClip._y), parameters[0]));
            parameters.push(new flash.geom.Point(tweeningMovieClip._x, tweeningMovieClip._y));
            break;
      }
      this._activeTweens.push(new code.AppleBobbing.utils.FrameTweenObject(tweeningMovieClip, tweenType, parameters));
   }
   function processTweens()
   {
      for(var _loc2_ = 0; _loc2_ < this._activeTweens.length; _loc2_++)
      {
         switch(this._activeTweens[_loc2_].tweenType)
         {
            case code.AppleBobbing.utils.FrameTweenManager.TWEEN_TYPE_TRANSLATE:
               _loc4_ = flash.geom.Point.distance(new flash.geom.Point(this._activeTweens[_loc2_].tweeningMovieClip._x, this._activeTweens[_loc2_].tweeningMovieClip._y), this._activeTweens[_loc2_].parameters[0]);
               _loc8_ = _loc4_ / this._activeTweens[_loc2_].parameters[6];
               this._activeTweens[_loc2_].tweeningMovieClip._xscale = this._activeTweens[_loc2_].tweeningMovieClip._yscale = 100 + _loc8_ * 50;
               if(this._activeTweens[_loc2_].parameters[5] <= 90)
               {
                  this._activeTweens[_loc2_].parameters[4] *= 1.2;
                  if(this._activeTweens[_loc2_].parameters[4] > this._activeTweens[_loc2_].parameters[1])
                  {
                     this._activeTweens[_loc2_].parameters[4] = this._activeTweens[_loc2_].parameters[1];
                  }
               }
               else if(_loc4_ <= 90)
               {
                  this._activeTweens[_loc2_].parameters[4] *= 0.8;
                  if(_loc4_ > 0 && this._activeTweens[_loc2_].parameters[4] < 0.4)
                  {
                     this._activeTweens[_loc2_].parameters[4] = 0.4;
                  }
               }
               else
               {
                  this._activeTweens[_loc2_].parameters[4] = this._activeTweens[_loc2_].parameters[1];
               }
               _loc3_ = flash.geom.Point.polar(this._activeTweens[_loc2_].parameters[4], this._activeTweens[_loc2_].parameters[2]);
               this._activeTweens[_loc2_].parameters[5] += flash.geom.Point.distance(new flash.geom.Point(0, 0), _loc3_);
               _loc6_ = this._activeTweens[_loc2_].tweeningMovieClip._x + _loc3_.x;
               _loc5_ = this._activeTweens[_loc2_].tweeningMovieClip._y + _loc3_.y;
               _loc7_ = _loc3_.x / _loc3_.y;
               _loc10_ = _loc5_ - _loc7_ * _loc6_;
               _loc9_ = -1 / _loc7_;
               _loc11_ = this._activeTweens[_loc2_].parameters[0].y - _loc9_ * this._activeTweens[_loc2_].parameters[0].x;
               if(this._activeTweens[_loc2_].parameters[0].x == this._activeTweens[_loc2_].tweeningMovieClip._x && this._activeTweens[_loc2_].parameters[3] && _loc5_ > this._activeTweens[_loc2_].parameters[0].y || this._activeTweens[_loc2_].parameters[0].x == this._activeTweens[_loc2_].tweeningMovieClip._x && !this._activeTweens[_loc2_].parameters[3] && _loc5_ < this._activeTweens[_loc2_].parameters[0].y || this._activeTweens[_loc2_].parameters[3] && _loc6_ > this._activeTweens[_loc2_].parameters[0].x || !this._activeTweens[_loc2_].parameters[3] && _loc6_ < this._activeTweens[_loc2_].parameters[0].x)
               {
                  this._activeTweens[_loc2_].tweeningMovieClip._x = this._activeTweens[_loc2_].parameters[0].x;
                  this._activeTweens[_loc2_].tweeningMovieClip._y = this._activeTweens[_loc2_].parameters[0].y;
               }
               else
               {
                  _loc3_ = flash.geom.Point.polar(this._activeTweens[_loc2_].parameters[5], this._activeTweens[_loc2_].parameters[2]);
                  this._activeTweens[_loc2_].tweeningMovieClip._x = this._activeTweens[_loc2_].parameters[7].x + _loc3_.x;
                  this._activeTweens[_loc2_].tweeningMovieClip._y = this._activeTweens[_loc2_].parameters[7].y + _loc3_.y;
               }
               if(this._activeTweens[_loc2_].tweeningMovieClip._x == this._activeTweens[_loc2_].parameters[0].x && this._activeTweens[_loc2_].tweeningMovieClip._y == this._activeTweens[_loc2_].parameters[0].y)
               {
                  this._activeTweens.splice(_loc2_, 1);
               }
               break;
         }
      }
   }
}
