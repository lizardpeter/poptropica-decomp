class HexGrid
{
   var _backgroundLayer;
   var _container;
   var _currentWaterFlowDelay;
   var _hexes;
   var _hubLayer;
   var _middleRowIndex;
   var _pathCompleted;
   var _pipeCoverLayer;
   var _pipeDepthSwapper;
   var _pipeLayer;
   var _preventRotations;
   var _rotationActive;
   var _systemOn;
   var _tintedPipeLayer;
   var _waterPath;
   static var _HEX_SPACING_HORIZONTAL = 58;
   static var _HEX_SPACING_VERTICAL = 51;
   static var _WATER_FLOW_DELAY = 5;
   function HexGrid(parentContainer, id, gridWidth, gridHeight)
   {
      this._hexes = new Array();
      this._container = parentContainer.createEmptyMovieClip("hexGrid" + id + "MC",parentContainer.getNextHighestDepth());
      this._backgroundLayer = this._container.createEmptyMovieClip("backgroundContainer" + id + "MC",this._container.getNextHighestDepth());
      this._pipeLayer = this._container.createEmptyMovieClip("pipeContainer" + id + "MC",this._container.getNextHighestDepth());
      this._tintedPipeLayer = this._container.createEmptyMovieClip("tintedPipeContainer" + id + "MC",this._container.getNextHighestDepth());
      this._pipeCoverLayer = this._container.createEmptyMovieClip("pipeCoverContainer" + id + "MC",this._container.getNextHighestDepth());
      this._hubLayer = this._container.createEmptyMovieClip("hubContainer" + id + "MC",this._container.getNextHighestDepth());
      if(gridHeight % 2 == 0)
      {
         gridHeight = gridHeight + 1;
      }
      this._middleRowIndex = (gridHeight - 1) / 2;
      if(gridWidth - this._middleRowIndex <= 0)
      {
         gridWidth += Math.abs(gridWidth - this._middleRowIndex) + 1;
      }
      var _loc6_ = 0;
      while(_loc6_ < gridHeight)
      {
         if(_loc6_ < this._middleRowIndex)
         {
            this._hexes.push(new Array(gridWidth - this._middleRowIndex + _loc6_));
         }
         else if(_loc6_ > this._middleRowIndex)
         {
            this._hexes.push(new Array(gridWidth - (_loc6_ - this._middleRowIndex)));
         }
         else
         {
            this._hexes.push(new Array(gridWidth));
         }
         _loc6_ = _loc6_ + 1;
      }
      _loc6_ = 0;
      var _loc7_;
      while(_loc6_ < this._hexes.length)
      {
         _loc7_ = 0;
         while(_loc7_ < this._hexes[_loc6_].length)
         {
            if(_loc6_ == this._middleRowIndex && (_loc7_ == 0 || _loc7_ == this._hexes[this._middleRowIndex].length - 1))
            {
               this._hexes[_loc6_][_loc7_] = new Hex(this._backgroundLayer,this._pipeLayer,this._tintedPipeLayer,this._pipeCoverLayer,this._hubLayer,id + "R" + _loc6_ + "C" + _loc7_,Hex.HUB_TYPE_BLANK);
            }
            else
            {
               this._hexes[_loc6_][_loc7_] = new Hex(this._backgroundLayer,this._pipeLayer,this._tintedPipeLayer,this._pipeCoverLayer,this._hubLayer,id + "R" + _loc6_ + "C" + _loc7_,Hex.HUB_TYPE_UP_1);
            }
            this._hexes[_loc6_][_loc7_].setLocation((0.5 * Math.abs(this._middleRowIndex - _loc6_) + _loc7_) * _HEX_SPACING_HORIZONTAL,_HEX_SPACING_VERTICAL * _loc6_);
            if(_loc7_ == this._hexes[_loc6_].length - 1)
            {
               if(_loc6_ < this._middleRowIndex)
               {
                  this._hexes[_loc6_][_loc7_].setPipePosition(Hex.PIPE_BOTTOM_RIGHT);
               }
               else if(_loc6_ > this._middleRowIndex)
               {
                  this._hexes[_loc6_][_loc7_].setPipePosition(Hex.PIPE_TOP_RIGHT);
               }
            }
            _loc7_ = _loc7_ + 1;
         }
         _loc6_ = _loc6_ + 1;
      }
      this._hexes[this._middleRowIndex][0].isStartingHex = true;
      this._rotationActive = false;
      this._preventRotations = false;
      this._pipeDepthSwapper = this._pipeLayer.createEmptyMovieClip("pipeDepthSwapper" + id + "MC",this._pipeLayer.getNextHighestDepth());
      this._container.onEnterFrame = Delegate.create(this,this.updateState);
   }
   function waterIsFlowing()
   {
      return this._systemOn;
   }
   function waterIsFinishedExpanding()
   {
      return !(this._waterPath.length == 0 && this._currentWaterFlowDelay >= _WATER_FLOW_DELAY) ? false : true;
   }
   function turnOffWater()
   {
      this.clearAllPipes();
      this._systemOn = false;
   }
   function preventRotations()
   {
      this._preventRotations = true;
   }
   function allowRotations()
   {
      this._preventRotations = false;
   }
   function get pathCompleted()
   {
      return this._pathCompleted;
   }
   function centerLocationX(parentContainerWidth)
   {
      this._container._x = parentContainerWidth / 2 - this._container._width / 2;
   }
   function setLocation(newLocaitonX, newLocationY)
   {
      this._container._x = newLocaitonX;
      this._container._y = newLocationY;
   }
   function updateState()
   {
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc2_;
      var _loc3_;
      var _loc9_;
      var _loc10_;
      if(this._systemOn)
      {
         if(0 == this._currentWaterFlowDelay)
         {
            if(this._waterPath.length > 0)
            {
               this._hexes[this._waterPath[0].x][this._waterPath[0].y].initFloodPipe();
               this._waterPath.splice(0,1);
               this._currentWaterFlowDelay = this._currentWaterFlowDelay + 1;
            }
         }
         else
         {
            if(this._currentWaterFlowDelay < _WATER_FLOW_DELAY)
            {
               this._currentWaterFlowDelay = this._currentWaterFlowDelay + 1;
            }
            if(this._waterPath.length > 0 && this._currentWaterFlowDelay >= _WATER_FLOW_DELAY)
            {
               this._currentWaterFlowDelay = 0;
            }
         }
      }
      else if(!this._preventRotations)
      {
         this._rotationActive = false;
         _loc4_ = new flash.geom.Point(-1,-1);
         _loc5_ = -1;
         _loc6_ = new flash.geom.Point(-1,-1);
         _loc7_ = 0;
         while(_loc7_ < this._hexes.length)
         {
            _loc8_ = 0;
            while(_loc8_ < this._hexes[_loc7_].length)
            {
               if(this._hexes[_loc7_][_loc8_].needsDepthIncrease)
               {
                  _loc4_ = new flash.geom.Point(_loc7_,_loc8_);
               }
               if(this._hexes[_loc7_][_loc8_].isRotating)
               {
                  this._rotationActive = true;
                  this.lockAllHexes();
                  _loc8_ = this._hexes[_loc7_].length;
                  _loc7_ = this._hexes.length;
               }
               else
               {
                  this._hexes[_loc7_][_loc8_].unlock();
                  _loc2_ = 0;
                  _loc3_ = this._hexes[_loc7_][_loc8_].getPipePosition();
                  while(_loc2_ < 5 && !this.pipeIsClear(_loc3_,_loc7_,_loc8_))
                  {
                     _loc2_ = _loc2_ + 1;
                     _loc3_ = _loc3_ + 1;
                     if(7 == _loc3_)
                     {
                        _loc3_ = 1;
                     }
                  }
                  this._hexes[_loc7_][_loc8_].extraRotations = _loc2_;
               }
               _loc8_ = _loc8_ + 1;
            }
            _loc7_ = _loc7_ + 1;
         }
         _loc9_ = 0;
         while(_loc9_ < this._hexes.length)
         {
            _loc10_ = 0;
            while(_loc10_ < this._hexes[_loc9_].length)
            {
               if(-1 == _loc6_.x && -1 == _loc6_.y || this._hexes[_loc9_][_loc10_].getPipeDepth() > _loc5_)
               {
                  _loc5_ = this._hexes[_loc9_][_loc10_].getPipeDepth();
                  _loc6_ = new flash.geom.Point(_loc9_,_loc10_);
               }
               _loc10_ = _loc10_ + 1;
            }
            _loc9_ = _loc9_ + 1;
         }
         if(_loc4_.x != -1 && _loc4_.y != -1)
         {
            this._hexes[_loc4_.x][_loc4_.y].swapPipeDepths(this._pipeDepthSwapper);
            this._hexes[_loc6_.x][_loc6_.y].swapPipeDepths(this._pipeDepthSwapper);
            this._hexes[_loc4_.x][_loc4_.y].swapPipeDepths(this._pipeDepthSwapper);
         }
         this._hexes[this._middleRowIndex][this._hexes[this._middleRowIndex].length - 1].lock();
      }
      else
      {
         this.lockAllHexes();
      }
   }
   function lockAllHexes()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._hexes.length)
      {
         _loc3_ = 0;
         while(_loc3_ < this._hexes[_loc2_].length)
         {
            this._hexes[_loc2_][_loc3_].lock();
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function unlockAllHexes()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._hexes.length)
      {
         _loc3_ = 0;
         while(_loc3_ < this._hexes[_loc2_].length)
         {
            this._hexes[_loc2_][_loc3_].unlock();
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function pipeIsClear(currentPipePosition, pipeRow, pipeCol)
   {
      switch(currentPipePosition)
      {
         case Hex.PIPE_TOP_RIGHT:
            if(pipeCol == this._hexes[pipeRow].length - 1)
            {
               return false;
            }
            if(pipeCol + 1 < this._hexes[pipeRow].length)
            {
               if(this._hexes[pipeRow][pipeCol + 1].getPipePosition() == Hex.PIPE_LEFT)
               {
                  return false;
               }
            }
            break;
         case Hex.PIPE_BOTTOM_LEFT:
            if(pipeCol == 0)
            {
               return false;
            }
            if(pipeCol - 1 >= 0)
            {
               if(this._hexes[pipeRow][pipeCol - 1].getPipePosition() == Hex.PIPE_RIGHT)
               {
                  return false;
               }
            }
            break;
         case Hex.PIPE_LEFT:
            if(0 == pipeRow)
            {
               return false;
            }
            if(pipeRow <= this._middleRowIndex)
            {
               if(pipeCol == 0)
               {
                  return false;
               }
               if(pipeRow - 1 >= 0 && pipeCol - 1 >= 0)
               {
                  if(this._hexes[pipeRow - 1][pipeCol - 1].getPipePosition() == Hex.PIPE_BOTTOM_RIGHT)
                  {
                     return false;
                  }
               }
            }
            else if(pipeRow - 1 >= 0)
            {
               if(this._hexes[pipeRow - 1][pipeCol].getPipePosition() == Hex.PIPE_BOTTOM_RIGHT)
               {
                  return false;
               }
            }
            break;
         case Hex.PIPE_RIGHT:
            if(this._hexes.length - 1 == pipeRow)
            {
               return false;
            }
            if(pipeRow < this._middleRowIndex)
            {
               if(pipeRow + 1 < this._hexes.length && pipeCol + 1 < this._hexes[pipeRow + 1].length)
               {
                  if(this._hexes[pipeRow + 1][pipeCol + 1].getPipePosition() == Hex.PIPE_TOP_LEFT)
                  {
                     return false;
                  }
               }
            }
            else
            {
               if(this._hexes[pipeRow].length - 1 == pipeCol)
               {
                  return false;
               }
               if(pipeRow + 1 < this._hexes.length)
               {
                  if(this._hexes[pipeRow + 1][pipeCol].getPipePosition() == Hex.PIPE_TOP_LEFT)
                  {
                     return false;
                  }
               }
            }
            break;
         case Hex.PIPE_BOTTOM_RIGHT:
            if(this._hexes.length - 1 == pipeRow)
            {
               return false;
            }
            if(pipeRow < this._middleRowIndex)
            {
               if(pipeRow + 1 < this._hexes.length)
               {
                  if(this._hexes[pipeRow + 1][pipeCol].getPipePosition() == Hex.PIPE_TOP_RIGHT)
                  {
                     return false;
                  }
               }
            }
            else
            {
               if(0 == pipeCol)
               {
                  return false;
               }
               if(pipeRow + 1 < this._hexes.length && pipeCol - 1 >= 0)
               {
                  if(this._hexes[pipeRow + 1][pipeCol - 1].getPipePosition() == Hex.PIPE_TOP_RIGHT)
                  {
                     return false;
                  }
               }
            }
            break;
         case Hex.PIPE_TOP_LEFT:
            if(0 == pipeRow)
            {
               return false;
            }
            if(pipeRow <= this._middleRowIndex)
            {
               if(this._hexes[pipeRow].length - 1 == pipeCol)
               {
                  return false;
               }
               if(pipeRow - 1 >= 0)
               {
                  if(this._hexes[pipeRow - 1][pipeCol].getPipePosition() == Hex.PIPE_BOTTOM_LEFT)
                  {
                     return false;
                  }
               }
            }
            else if(pipeRow - 1 >= 0 && pipeCol + 1 < this._hexes[pipeRow - 1].length)
            {
               if(this._hexes[pipeRow - 1][pipeCol + 1].getPipePosition() == Hex.PIPE_BOTTOM_LEFT)
               {
                  return false;
               }
            }
      }
      return true;
   }
   function startWaterFlow(startingValue)
   {
      var _loc3_ = false;
      this._pathCompleted = false;
      var _loc5_ = new flash.geom.Point(this._middleRowIndex,0);
      var _loc6_ = new flash.geom.Point(this._middleRowIndex,this._hexes[this._middleRowIndex].length - 1);
      this._waterPath = new Array();
      this._waterPath.push(_loc5_);
      while(!_loc3_)
      {
         _loc5_ = new flash.geom.Point(_loc5_.x,_loc5_.y);
         switch(this._hexes[_loc5_.x][_loc5_.y].getPipePosition())
         {
            case Hex.PIPE_RIGHT:
               _loc5_.y = _loc5_.y + 1;
               break;
            case Hex.PIPE_BOTTOM_RIGHT:
               if(_loc5_.x < this._middleRowIndex)
               {
                  _loc5_.x = _loc5_.x + 1;
                  _loc5_.y = _loc5_.y + 1;
               }
               else
               {
                  _loc5_.x = _loc5_.x + 1;
               }
               break;
            case Hex.PIPE_BOTTOM_LEFT:
               if(_loc5_.x < this._middleRowIndex)
               {
                  _loc5_.x = _loc5_.x + 1;
               }
               else
               {
                  _loc5_.x = _loc5_.x + 1;
                  _loc5_.y = _loc5_.y - 1;
               }
               break;
            case Hex.PIPE_LEFT:
               _loc5_.y = _loc5_.y - 1;
               break;
            case Hex.PIPE_TOP_LEFT:
               if(_loc5_.x <= this._middleRowIndex)
               {
                  _loc5_.x = _loc5_.x - 1;
                  _loc5_.y = _loc5_.y - 1;
               }
               else
               {
                  _loc5_.x = _loc5_.x - 1;
               }
               break;
            case Hex.PIPE_TOP_RIGHT:
               if(_loc5_.x <= this._middleRowIndex)
               {
                  _loc5_.x = _loc5_.x - 1;
               }
               else
               {
                  _loc5_.x = _loc5_.x - 1;
                  _loc5_.y = _loc5_.y + 1;
               }
         }
         if(_loc5_.x < 0 || (_loc5_.x >= this._hexes.length || (_loc5_.y < 0 || _loc5_.y >= this._hexes[_loc5_.x].length)))
         {
            _loc3_ = true;
            this._pathCompleted = false;
         }
         else
         {
            if(this.inWaterPath(_loc5_))
            {
               _loc3_ = true;
            }
            this._waterPath.push(_loc5_);
            if(_loc5_.x == this._middleRowIndex && _loc5_.y == this._hexes[this._middleRowIndex].length - 1)
            {
               _loc3_ = true;
               this._pathCompleted = true;
            }
         }
      }
      var _loc7_;
      var _loc4_;
      if(this._pathCompleted)
      {
         _loc7_ = 0;
         while(_loc7_ < this._waterPath.length)
         {
            startingValue = this._hexes[this._waterPath[_loc7_].x][this._waterPath[_loc7_].y].processValue(startingValue);
            _loc7_ = _loc7_ + 1;
         }
         _loc4_ = startingValue;
      }
      else
      {
         _loc4_ = 0;
      }
      this.lockAllHexes();
      this._currentWaterFlowDelay = 0;
      this._systemOn = true;
      return _loc4_;
   }
   function getOutputValue(inputValue)
   {
      if(this._rotationActive)
      {
         return 1000;
      }
      var _loc3_ = inputValue;
      var _loc4_ = false;
      this._pathCompleted = false;
      var _loc6_ = new flash.geom.Point(this._middleRowIndex,0);
      var _loc7_ = new flash.geom.Point(this._middleRowIndex,this._hexes[this._middleRowIndex].length - 1);
      this._waterPath = new Array();
      this._waterPath.push(_loc6_);
      while(!_loc4_)
      {
         _loc6_ = new flash.geom.Point(_loc6_.x,_loc6_.y);
         switch(this._hexes[_loc6_.x][_loc6_.y].getPipePosition())
         {
            case Hex.PIPE_RIGHT:
               _loc6_.y = _loc6_.y + 1;
               break;
            case Hex.PIPE_BOTTOM_RIGHT:
               if(_loc6_.x < this._middleRowIndex)
               {
                  _loc6_.x = _loc6_.x + 1;
                  _loc6_.y = _loc6_.y + 1;
               }
               else
               {
                  _loc6_.x = _loc6_.x + 1;
               }
               break;
            case Hex.PIPE_BOTTOM_LEFT:
               if(_loc6_.x < this._middleRowIndex)
               {
                  _loc6_.x = _loc6_.x + 1;
               }
               else
               {
                  _loc6_.x = _loc6_.x + 1;
                  _loc6_.y = _loc6_.y - 1;
               }
               break;
            case Hex.PIPE_LEFT:
               _loc6_.y = _loc6_.y - 1;
               break;
            case Hex.PIPE_TOP_LEFT:
               if(_loc6_.x <= this._middleRowIndex)
               {
                  _loc6_.x = _loc6_.x - 1;
                  _loc6_.y = _loc6_.y - 1;
               }
               else
               {
                  _loc6_.x = _loc6_.x - 1;
               }
               break;
            case Hex.PIPE_TOP_RIGHT:
               if(_loc6_.x <= this._middleRowIndex)
               {
                  _loc6_.x = _loc6_.x - 1;
               }
               else
               {
                  _loc6_.x = _loc6_.x - 1;
                  _loc6_.y = _loc6_.y + 1;
               }
         }
         if(_loc6_.x < 0 || (_loc6_.x >= this._hexes.length || (_loc6_.y < 0 || _loc6_.y >= this._hexes[_loc6_.x].length)))
         {
            _loc4_ = true;
            this._pathCompleted = false;
         }
         else
         {
            if(this.inWaterPath(_loc6_))
            {
               _loc4_ = true;
            }
            this._waterPath.push(_loc6_);
            if(_loc6_.x == this._middleRowIndex && _loc6_.y == this._hexes[this._middleRowIndex].length - 1)
            {
               _loc4_ = true;
               this._pathCompleted = true;
            }
         }
      }
      var _loc8_;
      var _loc5_;
      if(this._pathCompleted)
      {
         _loc8_ = 0;
         while(_loc8_ < this._waterPath.length)
         {
            _loc3_ = this._hexes[this._waterPath[_loc8_].x][this._waterPath[_loc8_].y].processValue(_loc3_);
            _loc8_ = _loc8_ + 1;
         }
         _loc5_ = _loc3_ - inputValue;
      }
      else
      {
         _loc5_ = 1000;
      }
      return _loc5_;
   }
   function inWaterPath(targetHex)
   {
      var _loc3_ = 0;
      while(_loc3_ < this._waterPath.length)
      {
         if(targetHex.x == this._waterPath[_loc3_].x && targetHex.y == this._waterPath[_loc3_].y)
         {
            return true;
         }
         _loc3_ = _loc3_ + 1;
      }
      return false;
   }
   function clearAllPipes()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._hexes.length)
      {
         _loc3_ = 0;
         while(_loc3_ < this._hexes[_loc2_].length)
         {
            this._hexes[_loc2_][_loc3_].clearPipe();
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function resetHexes()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._hexes.length)
      {
         _loc3_ = 0;
         while(_loc3_ < this._hexes[_loc2_].length)
         {
            this._hexes[_loc2_][_loc3_].resetHex();
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function regenHexes(currentValue, requestedTarget)
   {
      var _loc5_;
      var _loc4_;
      var _loc11_;
      var _loc12_;
      var _loc6_;
      var _loc7_;
      var _loc9_;
      var _loc10_;
      var _loc8_;
      do
      {
         _loc5_ = currentValue;
         _loc4_ = false;
         _loc11_ = 0;
         while(_loc11_ < this._hexes.length)
         {
            _loc12_ = 0;
            while(_loc12_ < this._hexes[_loc11_].length)
            {
               this._hexes[_loc11_][_loc12_].regenHex();
               _loc12_ = _loc12_ + 1;
            }
            _loc11_ = _loc11_ + 1;
         }
         _loc6_ = new Array();
         _loc7_ = new Array();
         switch(requestedTarget)
         {
            case 5:
            default:
               _loc6_.push(new flash.geom.Point(2,0));
               _loc6_.push(new flash.geom.Point(2,1));
               _loc6_.push(new flash.geom.Point(3,1));
               _loc6_.push(new flash.geom.Point(3,2));
               _loc6_.push(new flash.geom.Point(2,3));
               _loc6_.push(new flash.geom.Point(2,4));
               _loc6_.push(new flash.geom.Point(2,5));
               _loc7_.push(Hex.HUB_TYPE_DOWN_2);
               _loc7_.push(Hex.HUB_TYPE_DOWN_2);
               _loc7_.push(Hex.HUB_TYPE_DOWN_1);
               _loc7_.push(Hex.HUB_TYPE_DOWN_1);
               _loc7_.push(Hex.HUB_TYPE_UP_1);
               break;
            case 7:
               _loc6_.push(new flash.geom.Point(2,0));
               _loc6_.push(new flash.geom.Point(2,1));
               _loc6_.push(new flash.geom.Point(2,2));
               _loc6_.push(new flash.geom.Point(2,3));
               _loc6_.push(new flash.geom.Point(3,2));
               _loc6_.push(new flash.geom.Point(4,2));
               _loc6_.push(new flash.geom.Point(3,3));
               _loc6_.push(new flash.geom.Point(2,4));
               _loc6_.push(new flash.geom.Point(2,5));
               _loc7_.push(Hex.HUB_TYPE_DOWN_2);
               _loc7_.push(Hex.HUB_TYPE_DOWN_2);
               _loc7_.push(Hex.HUB_TYPE_DOWN_2);
               _loc7_.push(Hex.HUB_TYPE_DOWN_1);
               _loc7_.push(Hex.HUB_TYPE_UP_2);
               _loc7_.push(Hex.HUB_TYPE_UP_1);
               _loc7_.push(Hex.HUB_TYPE_UP_1);
               break;
            case 16:
               _loc6_.push(new flash.geom.Point(2,0));
               _loc6_.push(new flash.geom.Point(1,0));
               _loc6_.push(new flash.geom.Point(0,0));
               _loc6_.push(new flash.geom.Point(1,1));
               _loc6_.push(new flash.geom.Point(2,2));
               _loc6_.push(new flash.geom.Point(3,2));
               _loc6_.push(new flash.geom.Point(4,2));
               _loc6_.push(new flash.geom.Point(3,3));
               _loc6_.push(new flash.geom.Point(3,4));
               _loc6_.push(new flash.geom.Point(2,5));
               _loc7_.push(Hex.HUB_TYPE_DOWN_2);
               _loc7_.push(Hex.HUB_TYPE_DOWN_1);
               _loc7_.push(Hex.HUB_TYPE_UP_2);
               _loc7_.push(Hex.HUB_TYPE_UP_2);
               _loc7_.push(Hex.HUB_TYPE_UP_2);
               _loc7_.push(Hex.HUB_TYPE_UP_1);
               _loc7_.push(Hex.HUB_TYPE_UP_1);
               _loc7_.push(Hex.HUB_TYPE_UP_1);
         }
         _loc11_ = 0;
         while(_loc11_ < 100)
         {
            _loc9_ = this.randomInteger(0,_loc7_.length - 1);
            _loc10_ = this.randomInteger(0,_loc7_.length - 1);
            _loc8_ = _loc7_[_loc9_];
            _loc7_[_loc9_] = _loc7_[_loc10_];
            _loc7_[_loc10_] = _loc8_;
            _loc11_ = _loc11_ + 1;
         }
         _loc11_ = 1;
         while(_loc11_ < _loc6_.length - 1)
         {
            this._hexes[_loc6_[_loc11_].x][_loc6_[_loc11_].y].regenHex(_loc7_[_loc11_ - 1]);
            _loc11_ = _loc11_ + 1;
         }
         _loc11_ = 0;
         while(_loc11_ < this._hexes[this._middleRowIndex].length)
         {
            _loc5_ = this._hexes[this._middleRowIndex][_loc11_].processValue(_loc5_);
            _loc11_ = _loc11_ + 1;
         }
         if(requestedTarget == _loc5_)
         {
            _loc4_ = true;
         }
      }
      while(_loc4_);
   }
   function randomInteger(lowNumber, highNumber)
   {
      return Math.floor(Math.random() * (1 + highNumber - lowNumber)) + lowNumber;
   }
}
