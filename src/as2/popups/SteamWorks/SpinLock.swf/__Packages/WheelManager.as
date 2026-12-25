class WheelManager
{
   static var mTotalWheelsStopped = 0;
   static var mSegmentColors = [65280, 255, 16776960, 16711680];
   static var mTargetSequence = "0516";
   static var mCurrentSequence = "";
   static var mTotalSegments = 4;
   function WheelManager()
   {
   }
   static function init(scope)
   {
      WheelManager.mScope = scope;
      WheelManager.mGroup = new ClipManager();
      mx.events.EventDispatcher.initialize(WheelManager);
   }
   static function setTotalSegments(total)
   {
      WheelManager.mTotalSegments = total;
   }
   static function start()
   {
      WheelManager.mTotalWheelsStopped = 0;
      WheelManager.mCurrentSequence = "";
      var _loc1_ = WheelManager.mGroup.getElementByIndex(WheelManager.mTotalWheelsStopped);
      _loc1_.spin();
   }
   static function update()
   {
      WheelManager.mGroup.groupApply(0, "update");
   }
   static function add(position, asset, scale, velocity, acceleration, segments) /*: 8 5 7 3 6 4 2 */
   {
      var _loc1_ = new Wheel(WheelManager.mScope, position, asset, scale, velocity, acceleration, segments);
      _loc1_.setID(WheelManager.mGroup.addElement(_loc1_));
      _loc1_.addEventListener("WheelClicked", WheelManager.wheelClickedEvent);
      _loc1_.addEventListener("WheelStopped", WheelManager.wheelStoppedEvent);
   }
   static function createLock(totalWheels, pos, minScale, maxScale, minVelocity, maxVelocity, minAcceleration, maxAcceleration, wheelAssets) /*: 20 13 16 17 10 12 18 15 11 6 */
   {
      WheelManager.mTotalWheels = totalWheels;
      WheelManager.mPosition = pos;
      var _loc8_ = (maxScale - minScale) / WheelManager.mTotalWheels;
      var _loc4_ = maxScale;
      var _loc7_ = (maxVelocity - minVelocity) / WheelManager.mTotalWheels;
      var _loc5_ = minVelocity;
      var _loc9_ = (maxAcceleration - minAcceleration) / WheelManager.mTotalWheels;
      var _loc3_ = maxAcceleration;
      var _loc14_ = undefined;
      var _loc19_ = undefined;
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < WheelManager.mTotalWheels; _loc1_++)
      {
         _loc2_ = wheelAssets[_loc1_];
         if(_loc2_ == undefined)
         {
            _loc2_ = wheelAssets[0];
         }
         WheelManager.add(WheelManager.mPosition, _loc2_, _loc4_, _loc5_, _loc3_, WheelManager.mTotalSegments);
         trace("Wheel " + (_loc1_ + 1) + " : acceleration : " + _loc3_ + " scale : " + _loc4_ + " veloc : " + _loc5_);
         _loc4_ -= _loc8_;
         _loc5_ += _loc7_;
         _loc3_ -= _loc9_;
      }
   }
   static function createTargetWheel(container, asset) /*: 10 5 7 */
   {
      var _loc2_ = container._width;
      var _loc9_ = _loc2_ / WheelManager.mTotalWheels;
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      for(var _loc1_ = 0; _loc1_ < WheelManager.mTotalWheels; _loc1_++)
      {
         _loc3_ = container.getNextHighestDepth();
         _loc4_ = container.attachMovie(asset, asset + _loc3_, _loc3_, {_width: _loc2_, _height: _loc2_});
         utils.ColorUtils.setClipColor(_loc4_, utils.ColorUtils.convertHexToRGB(WheelManager.mSegmentColors[WheelManager.mTargetSequence[_loc1_] - 1]));
         _loc2_ -= _loc9_;
      }
   }
   static function resetWheels()
   {
      WheelManager.mGroup.groupApply(0, "reset");
   }
   static function resetWheelColors()
   {
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < WheelManager.mTotalWheels; _loc1_++)
      {
         _loc2_ = WheelManager.mGroup.getElementByIndex(_loc1_);
         _loc2_.changeColor(null, 0.25);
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
   static function wheelStoppedEvent(e) /*: 6 5 */
   {
      var _loc1_ = e.target;
      WheelManager.mTotalWheelsStopped++;
      WheelManager.mCurrentSequence += String(_loc1_.getSegment() - 1);
      if(WheelManager.mTotalWheelsStopped == WheelManager.mTotalWheels)
      {
         WheelManager.checkSequence();
      }
      else
      {
         _loc2_ = WheelManager.mGroup.getElementByIndex(WheelManager.mTotalWheelsStopped);
         _loc2_.spin();
      }
      WheelManager.dispatchEvent({type: "UpdateSequence", segment: Number(_loc1_.getSegment() - 1)});
      trace("WheelManager :: Wheel stopped at segment : " + (_loc1_.getSegment() - 1) + ".\nWheels stopped : " + WheelManager.mTotalWheelsStopped + " / " + WheelManager.mTotalWheels);
   }
   static function checkSequence()
   {
      trace("WheelManager :: Checking Sequence...mCurrentSequence : " + WheelManager.mCurrentSequence + ", mTargetSequence : " + WheelManager.mTargetSequence);
      if(WheelManager.mCurrentSequence == WheelManager.mTargetSequence)
      {
         WheelManager.sequenceValid();
      }
      else
      {
         WheelManager.sequenceInvalid();
      }
   }
   static function sequenceValid() /*: 2 */
   {
      WheelManager.dispatchEvent({type: "sequenceValid"});
   }
   static function sequenceInvalid() /*: 2 */
   {
      WheelManager.dispatchEvent({type: "sequenceInvalid"});
   }
}
