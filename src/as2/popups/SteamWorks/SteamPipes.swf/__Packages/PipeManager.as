class PipeManager
{
   static var mInGame = false;
   static var mDraggingPipe = null;
   static var mDraggingClip = null;
   function PipeManager()
   {
   }
   static function init(scope)
   {
      PipeManager.mScope = scope;
      PipeManager.mPipeContainer = PipeManager.mScope.createEmptyMovieClip("pipeContainer", PipeManager.mScope.getNextHighestDepth());
      PipeManager.mTileContainer = PipeManager.mScope.createEmptyMovieClip("tileContainer", PipeManager.mScope.getNextHighestDepth());
      PipeManager.mPipeDraggingContainer = PipeManager.mScope.createEmptyMovieClip("pipeDraggingContainer", PipeManager.mScope.getNextHighestDepth());
      PipeManager.mPipeContainer.onMouseDown = Delegate.create(PipeManager, PipeManager.mouseDownEvent);
      PipeManager.mPipeContainer.onMouseUp = Delegate.create(PipeManager, PipeManager.mouseUpEvent);
      PipeManager.mGroup = new ClipManager();
      PipeManager.mTimer = new FrameTimer();
      mx.events.EventDispatcher.initialize(PipeManager);
   }
   static function getClip()
   {
      return PipeManager.mTileContainer;
   }
   static function destroy()
   {
      PipeManager.mGroup.applyToAll("destroy");
      PipeManager.mPipeContainer.removeMovieClip();
      PipeManager.mTileContainer.removeMovieClip();
      PipeManager.mPipeDraggingContainer.removeMovieClip();
      PipeManager.mGroup.deleteAllElements();
      delete PipeManager.mPipeContainer.onMouseDown;
      delete PipeManager.mPipeContainer.onMouseUp;
      PipeManager.mPipeContainer = null;
      PipeManager.mTileContainer = null;
      PipeManager.mPipeDraggingContainer = null;
   }
   static function clearGrid()
   {
      PipeManager.mGroup.applyToAll("destroy");
      PipeManager.mPipeContainer.removeMovieClip();
      PipeManager.mTileContainer.removeMovieClip();
      PipeManager.mPipeDraggingContainer.removeMovieClip();
      PipeManager.mGroup.deleteAllElements();
      PipeManager.mPipeContainer = PipeManager.mScope.createEmptyMovieClip("pipeContainer", PipeManager.mScope.getNextHighestDepth());
      PipeManager.mTileContainer = PipeManager.mScope.createEmptyMovieClip("tileContainer", PipeManager.mScope.getNextHighestDepth());
      PipeManager.mPipeDraggingContainer = PipeManager.mScope.createEmptyMovieClip("pipeDraggingContainer", PipeManager.mScope.getNextHighestDepth());
      PipeManager.mPipeContainer.onMouseDown = Delegate.create(PipeManager, PipeManager.mouseDownEvent);
      PipeManager.mPipeContainer.onMouseUp = Delegate.create(PipeManager, PipeManager.mouseUpEvent);
   }
   static function start()
   {
      var _loc1_ = PipeManager.mGroup.getElementByID(0, 0);
      var _loc2_ = PipeManager.mGroup.getElementByID(PipeManager.mGridDimensions.width - 1, PipeManager.mGridDimensions.height - 1);
      var _loc3_ = _loc1_.getClip();
      PipeManager.removeTile(_loc1_);
      PipeManager.removeTile(_loc2_);
      PipeManager.moveToFront(_loc1_);
      _loc1_.setStart();
      _loc1_.lock(true);
      _loc2_.lock(true);
      _loc2_.setExit();
      PipeManager.mInGame = true;
      PipeManager.mTimer.setTimer(5, Delegate.create(PipeManager, PipeManager.startFill, _loc1_, PipeType.WEST, undefined, new flash.geom.Point(_loc3_._width * 0.65, _loc3_._height * 0.5)));
   }
   static function startFill(pipe, direction, start, end) /*: 5 1 3 4 2 */
   {
      pipe.fill(direction, start, end);
   }
   static function add(pos, gridPos, type, width, height, noTile) /*: 15 6 2 5 10 12 14 */
   {
      if(type == undefined)
      {
         _loc4_ = false;
         if((gridPos.x > 1 || gridPos.y > 1) && (gridPos.x < PipeManager.mGridDimensions.width - 2 || gridPos.y < PipeManager.mGridDimensions.height - 2))
         {
            _loc4_ = true;
         }
         type = PipeType.getRandomType(_loc4_);
      }
      var _loc3_ = PipeManager.mTileContainer.getNextHighestDepth();
      var _loc1_ = new Pipe(PipeManager.mPipeContainer, new PipeType(type), pos, gridPos, width, height);
      _loc1_.setID(gridPos.x);
      if(!noTile)
      {
         _loc7_ = PipeManager.mTileContainer.attachMovie(PipeType.PIPE_TILE, PipeType.PIPE_TILE + _loc3_, _loc3_, {_x: pos.x, _y: pos.y, _width: width, _height: height});
         _loc1_.setTile(_loc7_);
      }
      if(type == PipeType.PIPE_TYPE_BLOCKER)
      {
         _loc1_.lock(true);
      }
      _loc1_.addEventListener("PipeFull", PipeManager.pipeFullEvent);
      PipeManager.mGroup.addElement(_loc1_, gridPos.x, gridPos.y);
      return _loc1_;
   }
   static function swap(pipe1, pipe2) /*: 9 2 1 */
   {
      var _loc7_ = pipe1.getPosition();
      var _loc8_ = pipe2.getPosition();
      var _loc5_ = pipe1.getGridPosition();
      var _loc6_ = pipe2.getGridPosition();
      var _loc4_ = pipe1.getID();
      var _loc3_ = pipe2.getID();
      PipeManager.mGroup.removeGroupedElement(_loc4_, _loc5_.y);
      PipeManager.mGroup.removeGroupedElement(_loc3_, _loc6_.y);
      PipeManager.mGroup.addElement(pipe1, _loc3_, _loc6_.y);
      PipeManager.mGroup.addElement(pipe2, _loc4_, _loc5_.y);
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
      PipeManager.mDimensions = new Object();
      PipeManager.mDimensions.width = width;
      PipeManager.mDimensions.height = height;
      PipeManager.mDimensions.position = pos;
      PipeManager.mGridDimensions = new Object();
      PipeManager.mGridDimensions.width = gridWidth;
      PipeManager.mGridDimensions.height = gridHeight;
      PipeManager.mPipeDimensions = new Object();
      PipeManager.mPipeDimensions.width = PipeManager.mDimensions.width / PipeManager.mGridDimensions.width;
      PipeManager.mPipeDimensions.height = PipeManager.mDimensions.height / PipeManager.mGridDimensions.height;
      var _loc14_ = undefined;
      var _loc8_ = undefined;
      var _loc3_ = pos.x;
      var _loc4_ = pos.y;
      var _loc10_ = undefined;
      var _loc16_ = undefined;
      var _loc9_ = undefined;
      var _loc5_ = 0;
      var _loc6_ = PipeManager.generatePipeTypes(PipeManager.mGridDimensions.width * PipeManager.mGridDimensions.height - 2, 0.1);
      for(var _loc2_ = 0; _loc2_ < PipeManager.mGridDimensions.height; _loc2_++)
      {
         for(_loc1_ = 0; _loc1_ < PipeManager.mGridDimensions.width; _loc1_++)
         {
            if(_loc2_ == 0 && _loc1_ == 0)
            {
               PipeManager.add(new flash.geom.Point(_loc3_, _loc4_), new flash.geom.Point(_loc1_, _loc2_), PipeType.PIPE_TYPE_START, PipeManager.mPipeDimensions.width, PipeManager.mPipeDimensions.height);
            }
            else if(_loc2_ == PipeManager.mGridDimensions.width - 1 && _loc1_ == PipeManager.mGridDimensions.height - 1)
            {
               PipeManager.add(new flash.geom.Point(_loc3_, _loc4_), new flash.geom.Point(_loc1_, _loc2_), PipeType.PIPE_TYPE_END, PipeManager.mPipeDimensions.width, PipeManager.mPipeDimensions.height);
            }
            else
            {
               PipeManager.add(new flash.geom.Point(_loc3_, _loc4_), new flash.geom.Point(_loc1_, _loc2_), _loc6_[_loc5_], PipeManager.mPipeDimensions.width, PipeManager.mPipeDimensions.height);
               _loc5_++;
            }
            _loc3_ += PipeManager.mPipeDimensions.width;
         }
         _loc3_ = pos.x;
         _loc4_ += PipeManager.mPipeDimensions.height;
      }
   }
   static function setFillRate(rate)
   {
      PipeManager.mGroup.applyToAll("setFillRate", [rate]);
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
      for(var _loc4_ = 0; _loc4_ < _loc8_; _loc4_++)
      {
         _loc3_.push(0);
      }
      for(var _loc2_ = 0; _loc2_ < _loc9_; _loc2_++)
      {
         for(_loc1_ = 0; _loc1_ < _loc6_; _loc1_++)
         {
            _loc3_.push(_loc2_ + _loc7_);
         }
      }
      var _loc10_ = total - _loc3_.length;
      for(var _loc5_ = 0; _loc5_ < _loc10_; _loc5_++)
      {
         _loc3_.push(PipeType.getRandomType(false));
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
   static function getGridPosition(x, y) /*: 6 5 4 */
   {
      if(x != undefined && y != undefined)
      {
         _loc2_ = x - PipeManager.mDimensions.position.x;
         _loc1_ = y - PipeManager.mDimensions.position.y;
         if(_loc2_ < 0 || _loc2_ > PipeManager.mDimensions.width || _loc1_ < 0 || _loc1_ > PipeManager.mDimensions.height)
         {
            return null;
         }
         _loc3_ = new flash.geom.Point(Math.floor(_loc2_ / PipeManager.mPipeDimensions.width), Math.floor(_loc1_ / PipeManager.mPipeDimensions.height));
         return _loc3_;
      }
   }
   static function mouseDownEvent(e)
   {
      if(PipeManager.mInGame)
      {
         if(PipeManager.mPipeContainer._xmouse > PipeManager.mDimensions.position.x && PipeManager.mPipeContainer._xmouse < PipeManager.mDimensions.position.x + PipeManager.mDimensions.width && PipeManager.mPipeContainer._ymouse > PipeManager.mDimensions.position.y && PipeManager.mPipeContainer._ymouse < PipeManager.mDimensions.position.y + PipeManager.mDimensions.height)
         {
            _loc2_ = PipeManager.getGridPosition(PipeManager.mPipeContainer._xmouse, PipeManager.mPipeContainer._ymouse);
            _loc1_ = PipeManager.mGroup.getElementByID(_loc2_.x, _loc2_.y);
            if(_loc1_.isOpen() && !_loc1_.isLocked())
            {
               PipeManager.mDraggingPipe = _loc1_;
               PipeManager.mDraggingPipe.lock();
               PipeManager.mDraggingPipe.hide();
               PipeManager.mDraggingClip = PipeManager.mDraggingPipe.display(PipeManager.mPipeDraggingContainer, true, true);
               _loc5_ = PipeManager.mDraggingClip._width;
               _loc6_ = PipeManager.mDraggingClip._height;
               PipeManager.mDraggingClip._xscale *= 1.25;
               PipeManager.mDraggingClip._yscale *= 1.25;
               _loc4_ = (PipeManager.mDraggingClip._width - _loc5_) * 0.5;
               _loc3_ = (PipeManager.mDraggingClip._height - _loc6_) * 0.5;
               PipeManager.mDraggingClip._x -= _loc4_;
               PipeManager.mDraggingClip._y -= _loc3_;
               PipeManager.mDraggingClip.startDrag();
            }
            else if(_loc1_.isHidden())
            {
               PipeManager.removeTile(_loc1_);
            }
         }
      }
   }
   static function removeTile(pipe) /*: 9 3 */
   {
      var _loc1_ = pipe.getTile();
      pipe.show();
      if(_loc1_)
      {
         _loc1_.swapDepths(PipeManager.mTileContainer.getNextHighestDepth());
         if(utils.Utils.pickRandomNumber([0, 1]) == 0)
         {
            _loc1_.art.play();
         }
         else
         {
            _loc1_.art.gotoAndStop("cornerPulled");
         }
         caurina.transitions.Tweener.addTween(_loc1_.art, {time: utils.Utils.getRandomNumber(0.75, 1.25), transition: "easeInSine", _rotation: utils.Utils.getRandomNumber(-180, 180), _y: SteamPipes.STAGE_HEIGHT, onComplete: Delegate.create(PipeManager, PipeManager.removeClip), onCompleteParams: [_loc1_]});
      }
   }
   static function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   static function mouseUpEvent(e)
   {
      if(PipeManager.mDraggingPipe != null && PipeManager.mInGame)
      {
         _loc1_ = PipeManager.getGridPosition(PipeManager.mPipeContainer._xmouse, PipeManager.mPipeContainer._ymouse);
         _loc3_ = PipeManager.mDraggingPipe.getGridPosition();
         PipeManager.mDraggingClip.stopDrag();
         PipeManager.mDraggingClip.removeMovieClip();
         PipeManager.mDraggingPipe.unlock();
         if(_loc1_ != null && !_loc1_.equals(_loc3_))
         {
            _loc2_ = PipeManager.mGroup.getElementByID(_loc1_.x, _loc1_.y);
            if(_loc2_.isOpen() && !_loc2_.isLocked())
            {
               PipeManager.swap(PipeManager.mDraggingPipe, _loc2_);
            }
            else
            {
               PipeManager.mDraggingPipe.show();
            }
         }
         else
         {
            PipeManager.mDraggingPipe.show();
         }
         PipeManager.mDraggingPipe = null;
      }
   }
   static function pipeFullEvent(e)
   {
      var _loc5_ = e.target;
      var _loc6_ = _loc5_.getGridPosition();
      var _loc8_ = _loc5_.getPipeExit();
      var _loc4_ = 0;
      var _loc3_ = 0;
      var _loc2_ = undefined;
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
            break;
      }
      var _loc1_ = PipeManager.mGroup.getElementByID(_loc6_.x + _loc4_, _loc6_.y + _loc3_);
      if(_loc1_ == null || _loc1_ == undefined || !_loc1_.isOpen())
      {
         trace("GAME OVER, hit wall or closed pipe");
         PipeManager.gameOver();
      }
      else if(_loc1_.isExit())
      {
         trace("YOU WIN!");
         PipeManager.gameWin();
      }
      else
      {
         _loc7_ = _loc1_.getOpenings();
         if(_loc7_[0] == _loc2_ || _loc7_[1] == _loc2_)
         {
            PipeManager.moveToFront(_loc1_);
            _loc1_.fill(_loc2_);
         }
         else
         {
            trace("GAME OVER, pipe has no matching opening!");
            PipeManager.gameOver();
         }
      }
   }
   static function moveToFront(pipe)
   {
      var _loc1_ = pipe.getClip();
      _loc1_.swapDepths(PipeManager.mPipeContainer.getNextHighestDepth());
   }
   static function gameDone()
   {
      PipeManager.mInGame = false;
      if(PipeManager.mDraggingPipe != null)
      {
         PipeManager.mDraggingClip.stopDrag();
         PipeManager.mDraggingClip.removeMovieClip();
         PipeManager.mDraggingPipe.show();
         PipeManager.mDraggingPipe.unlock();
         PipeManager.mDraggingPipe = null;
         PipeManager.mDraggingClip = null;
      }
   }
   static function gameOver() /*: 2 */
   {
      PipeManager.gameDone();
      PipeManager.dispatchEvent({type: "gameOver"});
   }
   static function gameWin() /*: 2 */
   {
      PipeManager.gameDone();
      PipeManager.dispatchEvent({type: "gameWin"});
   }
}
