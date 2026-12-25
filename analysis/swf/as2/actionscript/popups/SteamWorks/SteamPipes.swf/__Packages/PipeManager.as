class PipeManager
{
   static var addEventListener;
   static var dispatchEvent;
   static var mDimensions;
   static var mGridDimensions;
   static var mGroup;
   static var mPipeContainer;
   static var mPipeDimensions;
   static var mPipeDraggingContainer;
   static var mScope;
   static var mTileContainer;
   static var mTimer;
   static var mInGame = false;
   static var mDraggingPipe = null;
   static var mDraggingClip = null;
   function PipeManager()
   {
   }
   static function init(scope)
   {
      mScope = scope;
      mPipeContainer = mScope.createEmptyMovieClip("pipeContainer",mScope.getNextHighestDepth());
      mTileContainer = mScope.createEmptyMovieClip("tileContainer",mScope.getNextHighestDepth());
      mPipeDraggingContainer = mScope.createEmptyMovieClip("pipeDraggingContainer",mScope.getNextHighestDepth());
      mPipeContainer.onMouseDown = Delegate.create(PipeManager,mouseDownEvent);
      mPipeContainer.onMouseUp = Delegate.create(PipeManager,mouseUpEvent);
      mGroup = new ClipManager();
      mTimer = new FrameTimer();
      mx.events.EventDispatcher.initialize(PipeManager);
   }
   static function getClip()
   {
      return mTileContainer;
   }
   static function destroy()
   {
      mGroup.applyToAll("destroy");
      mPipeContainer.removeMovieClip();
      mTileContainer.removeMovieClip();
      mPipeDraggingContainer.removeMovieClip();
      mGroup.deleteAllElements();
      delete mPipeContainer.onMouseDown;
      delete mPipeContainer.onMouseUp;
      mPipeContainer = null;
      mTileContainer = null;
      mPipeDraggingContainer = null;
   }
   static function clearGrid()
   {
      mGroup.applyToAll("destroy");
      mPipeContainer.removeMovieClip();
      mTileContainer.removeMovieClip();
      mPipeDraggingContainer.removeMovieClip();
      mGroup.deleteAllElements();
      mPipeContainer = mScope.createEmptyMovieClip("pipeContainer",mScope.getNextHighestDepth());
      mTileContainer = mScope.createEmptyMovieClip("tileContainer",mScope.getNextHighestDepth());
      mPipeDraggingContainer = mScope.createEmptyMovieClip("pipeDraggingContainer",mScope.getNextHighestDepth());
      mPipeContainer.onMouseDown = Delegate.create(PipeManager,mouseDownEvent);
      mPipeContainer.onMouseUp = Delegate.create(PipeManager,mouseUpEvent);
   }
   static function start()
   {
      var _loc1_ = mGroup.getElementByID(0,0);
      var _loc2_ = mGroup.getElementByID(mGridDimensions.width - 1,mGridDimensions.height - 1);
      var _loc3_ = _loc1_.getClip();
      removeTile(_loc1_);
      removeTile(_loc2_);
      moveToFront(_loc1_);
      _loc1_.setStart();
      _loc1_.lock(true);
      _loc2_.lock(true);
      _loc2_.setExit();
      mInGame = true;
      mTimer.setTimer(5,Delegate.create(PipeManager,startFill,_loc1_,PipeType.WEST,undefined,new flash.geom.Point(_loc3_._width * 0.65,_loc3_._height * 0.5)));
   }
   static function startFill(pipe, direction, start, end)
   {
      pipe.fill(direction,start,end);
   }
   static function add(pos, gridPos, type, width, height, noTile)
   {
      var _loc4_;
      if(type == undefined)
      {
         _loc4_ = false;
         if((gridPos.x > 1 || gridPos.y > 1) && (gridPos.x < mGridDimensions.width - 2 || gridPos.y < mGridDimensions.height - 2))
         {
            _loc4_ = true;
         }
         type = PipeType.getRandomType(_loc4_);
      }
      var _loc3_ = mTileContainer.getNextHighestDepth();
      var _loc1_ = new Pipe(mPipeContainer,new PipeType(type),pos,gridPos,width,height);
      _loc1_.setID(gridPos.x);
      var _loc7_;
      if(!noTile)
      {
         _loc7_ = mTileContainer.attachMovie(PipeType.PIPE_TILE,PipeType.PIPE_TILE + _loc3_,_loc3_,{_x:pos.x,_y:pos.y,_width:width,_height:height});
         _loc1_.setTile(_loc7_);
      }
      if(type == PipeType.PIPE_TYPE_BLOCKER)
      {
         _loc1_.lock(true);
      }
      _loc1_.addEventListener("PipeFull",pipeFullEvent);
      mGroup.addElement(_loc1_,gridPos.x,gridPos.y);
      return _loc1_;
   }
   static function swap(pipe1, pipe2)
   {
      var _loc7_ = pipe1.getPosition();
      var _loc8_ = pipe2.getPosition();
      var _loc5_ = pipe1.getGridPosition();
      var _loc6_ = pipe2.getGridPosition();
      var _loc4_ = pipe1.getID();
      var _loc3_ = pipe2.getID();
      mGroup.removeGroupedElement(_loc4_,_loc5_.y);
      mGroup.removeGroupedElement(_loc3_,_loc6_.y);
      mGroup.addElement(pipe1,_loc3_,_loc6_.y);
      mGroup.addElement(pipe2,_loc4_,_loc5_.y);
      pipe1.setID(_loc3_);
      pipe2.setID(_loc4_);
      pipe1.setPosition(_loc8_);
      pipe1.setGridPosition(_loc6_);
      pipe1.restoreClipPosition();
      pipe1.show();
      pipe2.setPosition(_loc7_);
      pipe2.setGridPosition(_loc5_);
      pipe2.restoreClipPosition();
      pipe2.show();
   }
   static function createGrid(pos, width, height, gridWidth, gridHeight)
   {
      mDimensions = new Object();
      mDimensions.width = width;
      mDimensions.height = height;
      mDimensions.position = pos;
      mGridDimensions = new Object();
      mGridDimensions.width = gridWidth;
      mGridDimensions.height = gridHeight;
      mPipeDimensions = new Object();
      mPipeDimensions.width = mDimensions.width / mGridDimensions.width;
      mPipeDimensions.height = mDimensions.height / mGridDimensions.height;
      var _loc14_;
      var _loc8_;
      var _loc3_ = pos.x;
      var _loc4_ = pos.y;
      var _loc10_;
      var _loc16_;
      var _loc9_;
      var _loc5_ = 0;
      var _loc6_ = generatePipeTypes(mGridDimensions.width * mGridDimensions.height - 2,0.1);
      var _loc2_ = 0;
      var _loc1_;
      while(_loc2_ < mGridDimensions.height)
      {
         _loc1_ = 0;
         while(_loc1_ < mGridDimensions.width)
         {
            if(_loc2_ == 0 && _loc1_ == 0)
            {
               add(new flash.geom.Point(_loc3_,_loc4_),new flash.geom.Point(_loc1_,_loc2_),PipeType.PIPE_TYPE_START,mPipeDimensions.width,mPipeDimensions.height);
            }
            else if(_loc2_ == mGridDimensions.width - 1 && _loc1_ == mGridDimensions.height - 1)
            {
               add(new flash.geom.Point(_loc3_,_loc4_),new flash.geom.Point(_loc1_,_loc2_),PipeType.PIPE_TYPE_END,mPipeDimensions.width,mPipeDimensions.height);
            }
            else
            {
               add(new flash.geom.Point(_loc3_,_loc4_),new flash.geom.Point(_loc1_,_loc2_),_loc6_[_loc5_],mPipeDimensions.width,mPipeDimensions.height);
               _loc5_ = _loc5_ + 1;
            }
            _loc3_ += mPipeDimensions.width;
            _loc1_ = _loc1_ + 1;
         }
         _loc3_ = pos.x;
         _loc4_ += mPipeDimensions.height;
         _loc2_ = _loc2_ + 1;
      }
   }
   static function setFillRate(rate)
   {
      mGroup.applyToAll("setFillRate",[rate]);
   }
   static function generatePipeTypes(total, percentBlockers)
   {
      var _loc8_ = 0;
      var _loc3_ = new Array();
      var _loc9_ = PipeType.getTotalPipeTypes();
      var _loc7_ = PipeType.getMinPipeType();
      if(percentBlockers != undefined && percentBlockers > 0)
      {
         _loc8_ = Math.floor(total * percentBlockers);
      }
      var _loc6_ = Math.floor((total - _loc8_) / _loc9_);
      var _loc4_ = 0;
      while(_loc4_ < _loc8_)
      {
         _loc3_.push(0);
         _loc4_ = _loc4_ + 1;
      }
      var _loc2_ = 0;
      var _loc1_;
      while(_loc2_ < _loc9_)
      {
         _loc1_ = 0;
         while(_loc1_ < _loc6_)
         {
            _loc3_.push(_loc2_ + _loc7_);
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc10_ = total - _loc3_.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc10_)
      {
         _loc3_.push(PipeType.getRandomType(false));
         _loc5_ = _loc5_ + 1;
      }
      utils.ArrayUtils.shuffleArray(_loc3_);
      if(_loc3_[0] == 0)
      {
         _loc3_[0] = PipeType.getRandomType(false);
      }
      if(_loc3_[_loc3_.length - 1] == 0)
      {
         _loc3_[_loc3_.length - 1] = PipeType.getRandomType(false);
      }
      return _loc3_;
   }
   static function getGridPosition(x, y)
   {
      var _loc2_;
      var _loc1_;
      var _loc3_;
      if(x != undefined && y != undefined)
      {
         _loc2_ = x - mDimensions.position.x;
         _loc1_ = y - mDimensions.position.y;
         if(_loc2_ < 0 || _loc2_ > mDimensions.width || _loc1_ < 0 || _loc1_ > mDimensions.height)
         {
            return null;
         }
         _loc3_ = new flash.geom.Point(Math.floor(_loc2_ / mPipeDimensions.width),Math.floor(_loc1_ / mPipeDimensions.height));
         return _loc3_;
      }
   }
   static function mouseDownEvent(e)
   {
      var _loc2_;
      var _loc1_;
      var _loc5_;
      var _loc6_;
      var _loc4_;
      var _loc3_;
      if(mInGame)
      {
         if(mPipeContainer._xmouse > mDimensions.position.x && mPipeContainer._xmouse < mDimensions.position.x + mDimensions.width && mPipeContainer._ymouse > mDimensions.position.y && mPipeContainer._ymouse < mDimensions.position.y + mDimensions.height)
         {
            _loc2_ = getGridPosition(mPipeContainer._xmouse,mPipeContainer._ymouse);
            _loc1_ = mGroup.getElementByID(_loc2_.x,_loc2_.y);
            if(_loc1_.isOpen() && !_loc1_.isLocked())
            {
               mDraggingPipe = _loc1_;
               mDraggingPipe.lock();
               mDraggingPipe.hide();
               mDraggingClip = mDraggingPipe.display(mPipeDraggingContainer,true,true);
               _loc5_ = mDraggingClip._width;
               _loc6_ = mDraggingClip._height;
               mDraggingClip._xscale *= 1.25;
               mDraggingClip._yscale *= 1.25;
               _loc4_ = (mDraggingClip._width - _loc5_) * 0.5;
               _loc3_ = (mDraggingClip._height - _loc6_) * 0.5;
               mDraggingClip._x -= _loc4_;
               mDraggingClip._y -= _loc3_;
               mDraggingClip.startDrag();
            }
            else if(_loc1_.isHidden())
            {
               removeTile(_loc1_);
            }
         }
      }
   }
   static function removeTile(pipe)
   {
      var _loc1_ = pipe.getTile();
      pipe.show();
      if(_loc1_)
      {
         _loc1_.swapDepths(mTileContainer.getNextHighestDepth());
         if(utils.Utils.pickRandomNumber([0,1]) == 0)
         {
            _loc1_.art.play();
         }
         else
         {
            _loc1_.art.gotoAndStop("cornerPulled");
         }
         caurina.transitions.Tweener.addTween(_loc1_.art,{time:utils.Utils.getRandomNumber(0.75,1.25),transition:"easeInSine",_rotation:utils.Utils.getRandomNumber(-180,180),_y:SteamPipes.STAGE_HEIGHT,onComplete:Delegate.create(PipeManager,removeClip),onCompleteParams:[_loc1_]});
      }
   }
   static function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   static function mouseUpEvent(e)
   {
      var _loc1_;
      var _loc3_;
      var _loc2_;
      if(mDraggingPipe != null && mInGame)
      {
         _loc1_ = getGridPosition(mPipeContainer._xmouse,mPipeContainer._ymouse);
         _loc3_ = mDraggingPipe.getGridPosition();
         mDraggingClip.stopDrag();
         mDraggingClip.removeMovieClip();
         mDraggingPipe.unlock();
         if(_loc1_ != null && !_loc1_.equals(_loc3_))
         {
            _loc2_ = mGroup.getElementByID(_loc1_.x,_loc1_.y);
            if(_loc2_.isOpen() && !_loc2_.isLocked())
            {
               swap(mDraggingPipe,_loc2_);
            }
            else
            {
               mDraggingPipe.show();
            }
         }
         else
         {
            mDraggingPipe.show();
         }
         mDraggingPipe = null;
      }
   }
   static function pipeFullEvent(e)
   {
      var _loc5_ = e.target;
      var _loc6_ = _loc5_.getGridPosition();
      var _loc8_ = _loc5_.getPipeExit();
      var _loc4_ = 0;
      var _loc3_ = 0;
      var _loc2_;
      switch(_loc8_)
      {
         case PipeType.NORTH:
            _loc3_ = -1;
            _loc2_ = PipeType.SOUTH;
            break;
         case PipeType.SOUTH:
            _loc3_ = 1;
            _loc2_ = PipeType.NORTH;
            break;
         case PipeType.EAST:
            _loc4_ = 1;
            _loc2_ = PipeType.WEST;
            break;
         case PipeType.WEST:
            _loc4_ = -1;
            _loc2_ = PipeType.EAST;
      }
      var _loc1_ = mGroup.getElementByID(_loc6_.x + _loc4_,_loc6_.y + _loc3_);
      var _loc7_;
      if(_loc1_ == null || _loc1_ == undefined || !_loc1_.isOpen())
      {
         trace("GAME OVER, hit wall or closed pipe");
         gameOver();
      }
      else if(_loc1_.isExit())
      {
         trace("YOU WIN!");
         gameWin();
      }
      else
      {
         _loc7_ = _loc1_.getOpenings();
         if(_loc7_[0] == _loc2_ || _loc7_[1] == _loc2_)
         {
            moveToFront(_loc1_);
            _loc1_.fill(_loc2_);
         }
         else
         {
            trace("GAME OVER, pipe has no matching opening!");
            gameOver();
         }
      }
   }
   static function moveToFront(pipe)
   {
      var _loc1_ = pipe.getClip();
      _loc1_.swapDepths(mPipeContainer.getNextHighestDepth());
   }
   static function gameDone()
   {
      mInGame = false;
      if(mDraggingPipe != null)
      {
         mDraggingClip.stopDrag();
         mDraggingClip.removeMovieClip();
         mDraggingPipe.show();
         mDraggingPipe.unlock();
         mDraggingPipe = null;
         mDraggingClip = null;
      }
   }
   static function gameOver()
   {
      gameDone();
      dispatchEvent({type:"gameOver"});
   }
   static function gameWin()
   {
      gameDone();
      dispatchEvent({type:"gameWin"});
   }
}
