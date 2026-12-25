class Pipe
{
   var dispatchEvent;
   var mClip;
   var mDimensions;
   var mFillEnd;
   var mFillStart;
   var mGridPosition;
   var mID;
   var mPipeClip;
   var mPipeExit;
   var mPipeInitialPosition;
   var mPipeInitialRotation;
   var mPosition;
   var mScope;
   var mState;
   var mSteamClip;
   var mSteamClipStart;
   var mSteamEmitter;
   var mSteamEmitterStart;
   var mSteamFillClip;
   var mType;
   var mSteamIntensity = 0;
   var mPrelockState = 0;
   var mLocked = false;
   var mTileClip = null;
   var mIsExit = false;
   var mIsStart = false;
   static var PIPE_MOVE_TIME = 2;
   static var PIPE_MIN_MOVE_DISTANCE = 1;
   static var PIPE_MAX_MOVE_DISTANCE = 3;
   static var STATE_EMPTY = 0;
   static var STATE_FILLING = 1;
   static var STATE_FULL = 2;
   static var STATE_LOCKED = 3;
   static var STATE_HIDDEN = 4;
   static var STATE_DRAGGING = 5;
   function Pipe(scope, type, position, gridPosition, width, height)
   {
      this.mScope = scope;
      this.mType = type;
      this.mPosition = position;
      this.mGridPosition = gridPosition;
      this.mDimensions = new Object();
      this.mDimensions.width = width;
      this.mDimensions.height = height;
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      this.create();
      this.hide();
   }
   function destroy()
   {
      delete this.mDimensions;
      delete this.mGridPosition;
      delete this.mGridPosition;
      delete this.mScope;
      delete this.mType;
      caurina.transitions.Tweener.removeTweens(this.mPipeClip);
      this.mSteamEmitter.clear();
      this.mSteamEmitterStart.clear();
      this.mSteamEmitter = null;
      this.mSteamEmitterStart = null;
      delete this.mPipeClip.onEnterFrame;
      this.remove();
   }
   function getPosition()
   {
      return this.mPosition;
   }
   function setPosition(position)
   {
      this.mPosition = position;
   }
   function getGridPosition()
   {
      return this.mGridPosition;
   }
   function setGridPosition(position)
   {
      this.mGridPosition = position;
   }
   function restoreClipPosition()
   {
      this.mClip._x = this.mPosition.x;
      this.mClip._y = this.mPosition.y;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function setTile(clip)
   {
      this.mTileClip = clip;
   }
   function getTile()
   {
      return this.mTileClip;
   }
   function clearTile()
   {
      this.mTileClip = null;
   }
   function getState()
   {
      return this.mState;
   }
   function getClip()
   {
      return this.mClip;
   }
   function getOpenings()
   {
      return this.mType._openings;
   }
   function lock(onlyPosition)
   {
      if(!onlyPosition)
      {
         this.mPrelockState = this.mState;
         this.setState(STATE_LOCKED);
      }
      this.mLocked = true;
   }
   function unlock(onlyPosition)
   {
      if(!onlyPosition)
      {
         this.setState(this.mPrelockState);
      }
      this.mLocked = false;
   }
   function isLocked()
   {
      return this.mLocked;
   }
   function isOpen()
   {
      if(this.mState == STATE_EMPTY)
      {
         return true;
      }
      return false;
   }
   function isHidden()
   {
      return this.mState == STATE_HIDDEN;
   }
   function display(scope, fit, position)
   {
      var _loc4_ = this.mScope.getNextHighestDepth();
      var _loc2_ = scope.attachMovie(this.mType._asset,this.mType._asset + _loc4_,_loc4_);
      if(position)
      {
         _loc2_._x = this.mPosition.x;
         _loc2_._y = this.mPosition.y;
      }
      var _loc3_;
      if(fit)
      {
         if(_loc2_._length == _loc2_._width)
         {
            _loc2_._width = this.mDimensions.width;
            _loc2_._height = this.mDimensions.height;
         }
         else
         {
            _loc3_ = this.mDimensions.height / _loc2_._height * 100;
            if(_loc2_._height > _loc2_._width)
            {
               _loc3_ = this.mDimensions.width / _loc2_._width * 100;
            }
            _loc2_._xscale = _loc2_._yscale = _loc3_;
         }
      }
      return _loc2_;
   }
   function create()
   {
      this.mClip = this.display(this.mScope,true,true);
      this.mPipeClip = this.mClip.pipe;
      this.mSteamFillClip = this.mPipeClip.steam;
      this.mSteamFillClip._alpha = 0;
      this.mPipeInitialPosition = new flash.geom.Point(this.mPipeClip._x,this.mPipeClip._y);
      this.mPipeInitialRotation = this.mPipeClip._rotation;
      if(this.mType._type != PipeType.PIPE_TYPE_BLOCKER && this.mType._type != PipeType.PIPE_TYPE_START && this.mType._type != PipeType.PIPE_TYPE_END)
      {
         this.mClip.onRollOver = Delegate.create(this,this.pipeRollOver);
      }
      this.mClip.onRollOut = Delegate.create(this,this.pipeRollOut);
   }
   function pipeRollOver()
   {
      SteamPipes.setHand();
   }
   function pipeRollOut()
   {
      SteamPipes.setArrow();
   }
   function hide()
   {
      this.mClip._visible = false;
      this.setState(STATE_HIDDEN);
   }
   function show()
   {
      this.mClip._visible = true;
      this.setState(STATE_EMPTY);
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function fill(direction, startOverride, endOverride)
   {
      delete this.mClip.onRollOver;
      this.setState(STATE_FILLING);
      var _loc3_ = this.getFillPoint(direction);
      var _loc2_;
      if(this.mType._openings[0] == direction)
      {
         _loc2_ = this.getFillPoint(this.mType._openings[1]);
         this.mPipeExit = this.mType._openings[1];
      }
      else
      {
         _loc2_ = this.getFillPoint(this.mType._openings[0]);
         this.mPipeExit = this.mType._openings[0];
      }
      if(startOverride != undefined)
      {
         _loc3_ = startOverride;
      }
      if(endOverride != undefined)
      {
         _loc2_ = endOverride;
      }
      this.startFillAnimation(_loc3_,_loc2_);
   }
   function setExit(isExit)
   {
      if(isExit == undefined)
      {
         isExit = true;
      }
      this.mIsExit = isExit;
   }
   function isExit()
   {
      return this.mIsExit;
   }
   function setStart(isStart)
   {
      if(isStart == undefined)
      {
         isStart = true;
      }
      this.mIsStart = isStart;
   }
   function isStart()
   {
      return this.mIsStart;
   }
   function getPipeExit()
   {
      return this.mPipeExit;
   }
   function getFillPoint(direction)
   {
      switch(direction)
      {
         case PipeType.NORTH:
            return new flash.geom.Point(this.mClip._width * 0.5,0);
         case PipeType.SOUTH:
            return new flash.geom.Point(this.mClip._width * 0.5,this.mClip._height);
         case PipeType.EAST:
            return new flash.geom.Point(this.mClip._width,this.mClip._height * 0.5);
         case PipeType.WEST:
            return new flash.geom.Point(0,this.mClip._height * 0.5);
         default:
            return;
      }
   }
   function setState(state)
   {
      this.mState = state;
   }
   function startFillAnimation(start, end)
   {
      start.x *= 100 / this.mClip._xscale;
      start.y *= 100 / this.mClip._yscale;
      end.x *= 100 / this.mClip._xscale;
      end.y *= 100 / this.mClip._yscale;
      this.mFillStart = start;
      this.mFillEnd = end;
      var _loc2_ = this.mClip.getNextHighestDepth();
      this.mSteamClip = this.mClip.createEmptyMovieClip("steamClip",_loc2_);
      this.mSteamClip._x = this.mFillEnd.x;
      this.mSteamClip._y = this.mFillEnd.y;
      this.mSteamEmitter = new SteamEmitter(this.mSteamClip);
      this.mSteamEmitter.addEventListener("IntensityChange",Delegate.create(this,this.steamIntensityChangeEvent));
      if(!this.mIsExit && !this.mIsStart)
      {
         this.mSteamClipStart = this.mClip.createEmptyMovieClip("steamClipStart",_loc2_ + 1);
         this.mSteamClipStart._x = this.mFillStart.x;
         this.mSteamClipStart._y = this.mFillStart.y;
         this.mSteamEmitterStart = new SteamEmitter(this.mSteamClipStart);
         this.mSteamEmitterStart.start(this.mType._fillrate);
      }
      this.mSteamEmitter.start(this.mType._fillrate);
      this.mPipeClip.onEnterFrame = Delegate.create(this,this.doPipeMove);
      caurina.transitions.Tweener.addTween(this.mPipeClip,{time:this.mType._fillrate,transition:"linear",_color_redOffset:200,onComplete:Delegate.create(this,this.fillComplete)});
   }
   function fillComplete()
   {
      this.setState(STATE_FULL);
      this.mSteamEmitter.clear();
      if(!this.mIsExit && !this.mIsStart)
      {
         this.mSteamEmitterStart.clear();
      }
      caurina.transitions.Tweener.removeTweens(this.mSteamClip);
      this.mSteamClip.removeMovieClip();
      this.mSteamEmitter.clear();
      delete this.mPipeClip.onEnterFrame;
      this.resetPipePosition();
      this.dispatchEvent({type:"PipeFull",target:this});
   }
   function steamIntensityChangeEvent(event)
   {
      this.mSteamIntensity = event.value;
   }
   function setFillRate(rate)
   {
      this.mType._fillrate = rate;
      if(caurina.transitions.Tweener.isTweening(this.mPipeClip))
      {
         caurina.transitions.Tweener.removeTweens(this.mPipeClip);
         caurina.transitions.Tweener.addTween(this.mPipeClip,{time:this.mType._fillrate,transition:"linear",_color_redOffset:200,onComplete:Delegate.create(this,this.fillComplete)});
      }
   }
   function doPipeMove()
   {
      var _loc3_;
      var _loc2_;
      if(this.getState() != STATE_FULL)
      {
         if(this.mSteamIntensity == 1)
         {
            _loc3_ = this.mSteamIntensity * PIPE_MIN_MOVE_DISTANCE;
            _loc2_ = this.mSteamIntensity * PIPE_MAX_MOVE_DISTANCE;
            if(this.mPipeClip._x != this.mPipeInitialPosition.x || this.mPipeClip._y != this.mPipeInitialPosition.y || this.mPipeClip._rotation != this.mPipeInitialRotation)
            {
               this.resetPipePosition();
            }
            else
            {
               this.mPipeClip._x += utils.Utils.getRandomNumber(_loc3_ * utils.Utils.pickRandomNumber([1,-1]),_loc2_ * utils.Utils.pickRandomNumber([1,-1]));
               this.mPipeClip._y += utils.Utils.getRandomNumber(_loc3_ * utils.Utils.pickRandomNumber([1,-1]),_loc2_ * utils.Utils.pickRandomNumber([1,-1]));
               this.mPipeClip._rotation += utils.Utils.getRandomNumber(_loc3_ * utils.Utils.pickRandomNumber([1,-1]),_loc2_ * utils.Utils.pickRandomNumber([1,-1]));
            }
         }
         else if(this.mSteamIntensity > 0.85)
         {
            if(this.mPipeClip.xMoveRate == undefined)
            {
               this.mPipeClip.xMoveRate = 0;
               this.mPipeClip.yMoveRate = 0;
               this.mPipeClip.direction = 1;
            }
            if(utils.Utils.pickRandomNumber([0,1]) == 0)
            {
               if(this.mPipeClip.xMoveRate > 5)
               {
                  this.mPipeClip.xMoveRate = 0;
               }
               this.mPipeClip._x += this.mSteamIntensity * Math.sin(this.mPipeClip.xMoveRate);
               this.mPipeClip.xMoveRate += 1;
            }
            else
            {
               if(this.mPipeClip.yMoveRate > 5)
               {
                  this.mPipeClip.yMoveRate = 0;
               }
               this.mPipeClip._y += this.mSteamIntensity * Math.sin(this.mPipeClip.yMoveRate);
               this.mPipeClip.yMoveRate += 1;
            }
         }
      }
   }
   function resetPipePosition()
   {
      this.mPipeClip._x = this.mPipeInitialPosition.x;
      this.mPipeClip._y = this.mPipeInitialPosition.y;
      this.mPipeClip._rotation = this.mPipeInitialRotation;
   }
}
