class fx.BubbleEmitter
{
   var mAsset;
   var mClipManager;
   var mContainer;
   var mPosition;
   var mTimer = 0;
   var mUseSetRate = false;
   var mRate = 0;
   var mCurrentRate = 1;
   var FRAME_RATE = 31;
   var MIN_TIME = 0.5;
   var MAX_TIME = 3;
   var RANGE = 25;
   var MIN_SCALE = 15;
   var MAX_SCALE = 30;
   var BASE_Y_SPEED = 0.035;
   var BASE_EXPAND_RATE = 0.01;
   var LIFESPAN = 5;
   var INIT_X_RANGE = 10;
   function BubbleEmitter(container, asset)
   {
      this.mContainer = container;
      this.mAsset = asset;
      this.mClipManager = new GroupManager();
      this.mPosition = new flash.geom.Point(0,0);
      this.create();
   }
   function destroy()
   {
      var _loc3_ = this.mClipManager.getTotalGroupElements();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.removeBubble(this.mClipManager.getElementByIndex(_loc2_));
         _loc2_ = _loc2_ + 1;
      }
   }
   function setLifeSpan(time)
   {
      this.LIFESPAN = time;
   }
   function setPosition(position)
   {
      this.mPosition = position;
   }
   function setRate(rate)
   {
      this.mRate = rate;
      this.mUseSetRate = true;
      this.mCurrentRate = rate * this.FRAME_RATE;
   }
   function create()
   {
      var _loc4_ = this.mContainer.getNextHighestDepth();
      var _loc3_ = utils.Utils.getRandomNumber(this.MIN_SCALE,this.MAX_SCALE);
      var _loc2_ = this.mContainer.attachMovie(this.mAsset,this.mAsset + _loc4_,_loc4_,{_xscale:_loc3_ / 10,_yscale:_loc3_ / 10,_x:this.mPosition.x + utils.Utils.getRandomNumber(- this.INIT_X_RANGE,this.INIT_X_RANGE),_y:this.mPosition.y});
      this.mClipManager.addElement(_loc2_,_loc2_);
      _loc2_.initX = _loc2_._x;
      _loc2_.initY = _loc2_._y;
      _loc2_.maxScale = _loc3_;
      _loc2_.yMaxMoveRate = this.BASE_Y_SPEED * _loc2_.maxScale;
      _loc2_.yMoveRate = 0;
      _loc2_.expandRate = this.BASE_EXPAND_RATE * _loc2_.maxScale;
      _loc2_.range = utils.Utils.getRandomNumber(- this.RANGE,this.RANGE);
      _loc2_.lifespan = 0;
   }
   function update()
   {
      var _loc3_ = this.mClipManager.getTotalGroupElements();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.updateClip(this.mClipManager.getElementByIndex(_loc2_));
         _loc2_ = _loc2_ + 1;
      }
      this.mTimer = this.mTimer + 1;
      if(this.mTimer > this.mCurrentRate)
      {
         this.create();
         this.mTimer = 0;
         if(!this.mUseSetRate)
         {
            this.mCurrentRate = utils.Utils.getRandomNumber(this.MIN_TIME,this.MAX_TIME) * this.FRAME_RATE;
         }
      }
   }
   function removeBubble(clip)
   {
      this.mClipManager.removeElement(clip);
      clip.removeMovieClip();
   }
   function updateClip(clip)
   {
      if(clip.lifespan / this.FRAME_RATE > this.LIFESPAN)
      {
         this.removeBubble(clip);
         return undefined;
      }
      if(clip._xscale < clip.maxScale)
      {
         clip._xscale = clip._yscale += clip.expandRate * 2;
      }
      if(clip.yMoveRate < clip.yMaxMoveRate)
      {
         clip.yMoveRate += clip.expandRate;
      }
      clip._y -= clip.yMoveRate;
      clip.lifespan = clip.lifespan + 1;
      if(clip.direction == 0)
      {
         if(clip._x > clip.initX - clip.range)
         {
            clip.xMoveRate += 0.1;
            clip._x -= 0.5 * Math.sin(clip.xMoveRate);
         }
         else
         {
            clip.direction = 1;
            clip.xMoveRate = 0;
            clip.range = utils.Utils.getRandomNumber(- this.RANGE,this.RANGE);
         }
      }
      else if(clip._x < clip.initX + clip.range)
      {
         clip.xMoveRate += 0.1;
         clip._x += 0.5 * Math.sin(clip.xMoveRate);
      }
      else
      {
         clip.direction = 0;
         clip.xMoveRate = 0;
         clip.range = utils.Utils.getRandomNumber(- this.RANGE,this.RANGE);
      }
   }
}
