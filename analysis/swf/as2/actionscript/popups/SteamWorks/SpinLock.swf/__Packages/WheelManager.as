class WheelManager
{
   static var addEventListener;
   static var dispatchEvent;
   static var mGroup;
   static var mPosition;
   static var mScope;
   static var mTotalWheels;
   static var mTotalWheelsStopped = 0;
   static var mSegmentColors = [65280,255,16776960,16711680];
   static var mTargetSequence = "0516";
   static var mCurrentSequence = "";
   static var mTotalSegments = 4;
   function WheelManager()
   {
   }
   static function init(scope)
   {
      mScope = scope;
      mGroup = new ClipManager();
      mx.events.EventDispatcher.initialize(WheelManager);
   }
   static function setTotalSegments(total)
   {
      mTotalSegments = total;
   }
   static function start()
   {
      mTotalWheelsStopped = 0;
      mCurrentSequence = "";
      var _loc1_ = mGroup.getElementByIndex(mTotalWheelsStopped);
      _loc1_.spin();
   }
   static function update()
   {
      mGroup.groupApply(0,"update");
   }
   static function add(position, asset, scale, velocity, acceleration, segments)
   {
      var _loc1_ = new Wheel(mScope,position,asset,scale,velocity,acceleration,segments);
      _loc1_.setID(mGroup.addElement(_loc1_));
      _loc1_.addEventListener("WheelClicked",wheelClickedEvent);
      _loc1_.addEventListener("WheelStopped",wheelStoppedEvent);
   }
   static function createLock(totalWheels, pos, minScale, maxScale, minVelocity, maxVelocity, minAcceleration, maxAcceleration, wheelAssets)
   {
      mTotalWheels = totalWheels;
      mPosition = pos;
      var _loc8_ = (maxScale - minScale) / mTotalWheels;
      var _loc4_ = maxScale;
      var _loc7_ = (maxVelocity - minVelocity) / mTotalWheels;
      var _loc5_ = minVelocity;
      var _loc9_ = (maxAcceleration - minAcceleration) / mTotalWheels;
      var _loc3_ = maxAcceleration;
      var _loc14_;
      var _loc19_;
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < mTotalWheels)
      {
         _loc2_ = wheelAssets[_loc1_];
         if(_loc2_ == undefined)
         {
            _loc2_ = wheelAssets[0];
         }
         add(mPosition,_loc2_,_loc4_,_loc5_,_loc3_,mTotalSegments);
         trace("Wheel " + (_loc1_ + 1) + " : acceleration : " + _loc3_ + " scale : " + _loc4_ + " veloc : " + _loc5_);
         _loc4_ -= _loc8_;
         _loc5_ += _loc7_;
         _loc3_ -= _loc9_;
         _loc1_ = _loc1_ + 1;
      }
   }
   static function createTargetWheel(container, asset)
   {
      var _loc2_ = container._width;
      var _loc9_ = _loc2_ / mTotalWheels;
      var _loc4_;
      var _loc3_;
      var _loc1_ = 0;
      while(_loc1_ < mTotalWheels)
      {
         _loc3_ = container.getNextHighestDepth();
         _loc4_ = container.attachMovie(asset,asset + _loc3_,_loc3_,{_width:_loc2_,_height:_loc2_});
         utils.ColorUtils.setClipColor(_loc4_,utils.ColorUtils.convertHexToRGB(mSegmentColors[mTargetSequence[_loc1_] - 1]));
         _loc2_ -= _loc9_;
         _loc1_ = _loc1_ + 1;
      }
   }
   static function resetWheels()
   {
      mGroup.groupApply(0,"reset");
   }
   static function resetWheelColors()
   {
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < mTotalWheels)
      {
         _loc2_ = mGroup.getElementByIndex(_loc1_);
         _loc2_.changeColor(null,0.25);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function wheelClickedEvent(e)
   {
      var _loc1_ = e.target;
      if(_loc1_.isSpinning() && !_loc1_.isLocked())
      {
         _loc1_.lock();
         _loc1_.halt();
      }
   }
   static function wheelStoppedEvent(e)
   {
      var _loc1_ = e.target;
      mTotalWheelsStopped++;
      mCurrentSequence += String(_loc1_.getSegment() - 1);
      var _loc2_;
      if(mTotalWheelsStopped == mTotalWheels)
      {
         checkSequence();
      }
      else
      {
         _loc2_ = mGroup.getElementByIndex(mTotalWheelsStopped);
         _loc2_.spin();
      }
      dispatchEvent({type:"UpdateSequence",segment:Number(_loc1_.getSegment() - 1)});
      trace("WheelManager :: Wheel stopped at segment : " + (_loc1_.getSegment() - 1) + ".\nWheels stopped : " + mTotalWheelsStopped + " / " + mTotalWheels);
   }
   static function checkSequence()
   {
      trace("WheelManager :: Checking Sequence...mCurrentSequence : " + mCurrentSequence + ", mTargetSequence : " + mTargetSequence);
      if(mCurrentSequence == mTargetSequence)
      {
         sequenceValid();
      }
      else
      {
         sequenceInvalid();
      }
   }
   static function sequenceValid()
   {
      dispatchEvent({type:"sequenceValid"});
   }
   static function sequenceInvalid()
   {
      dispatchEvent({type:"sequenceInvalid"});
   }
}
