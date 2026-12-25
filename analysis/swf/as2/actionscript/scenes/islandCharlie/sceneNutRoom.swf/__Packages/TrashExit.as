class TrashExit extends MovieClip
{
   var depthMgr;
   var dispatchEvent;
   var falling;
   var onEnterFrame;
   function TrashExit()
   {
      super();
      mx.events.EventDispatcher.initialize(this);
      this.falling = [];
   }
   function init(dMgr)
   {
      this.depthMgr = dMgr;
   }
   function checkObj(obj)
   {
      if(Math.abs(obj._x - this._x) > this._width / 2)
      {
         return false;
      }
      if(obj._y > this._y)
      {
         return false;
      }
      obj.swapDepths(this.depthMgr.getBackDepth());
      this.makeMask(obj);
      this.falling.push(obj);
      if(this.onEnterFrame == null)
      {
         this.onEnterFrame = this.doUpdate;
      }
      return true;
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc3_ = this.falling.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.falling[_loc3_];
         if(_loc2_._y > this._y + 100)
         {
            this.falling[_loc3_] = this.falling[this.falling.length - 1];
            this.falling.pop();
            if(this.falling.length == 0)
            {
               delete this.onEnterFrame;
            }
            _loc2_.myMask.removeMovieClip();
            if(_loc2_.isPlayer == true)
            {
               this.dispatchEvent({target:this,type:"onPlayerFall",player:_loc2_});
            }
            else
            {
               _loc2_.removeMovieClip();
            }
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function makeMask(obj)
   {
      var _loc2_ = this._parent.createEmptyMovieClip(obj._name + "msk",this.depthMgr.getForeDepth());
      _loc2_._x = this._x - 0.6 * this._width;
      _loc2_._y = this._y - this._height;
      _loc2_.beginFill(0,100);
      _loc2_.moveTo(0,-200);
      _loc2_.lineTo(1.2 * this._width,-200);
      _loc2_.lineTo(1.2 * this._width,this._height);
      _loc2_.lineTo(0,this._height);
      _loc2_.endFill();
      obj.myMask = _loc2_;
      obj.setMask(_loc2_);
   }
}
