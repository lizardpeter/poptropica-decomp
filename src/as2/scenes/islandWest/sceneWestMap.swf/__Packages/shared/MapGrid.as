class shared.MapGrid
{
   var DEBUG_MODE = true;
   var mLastMapID = 0;
   static var DRAW_DISTANCE_X = 4;
   static var DRAW_DISTANCE_Y = 3;
   function MapGrid(scope)
   {
      utils.Logger.log("MapGrid :: new MapGrid at : " + scope, utils.Logger.ALL);
      mx.events.EventDispatcher.initialize(this);
      this.mScope = scope;
      this._pathfinding = new Pathfinding(10, 14, false, false);
   }
   function createMap(mapWidth, mapHeight, gridWidth, gridHeight)
   {
      this.mMap = new Array(gridHeight);
      this.mPathMap = new Array();
      this.mVisibleElements = new Array();
      shared.MapGrid.mMapWidth = mapWidth;
      shared.MapGrid.mMapHeight = mapHeight;
      shared.MapGrid.mGridWidth = gridWidth;
      shared.MapGrid.mGridHeight = gridHeight;
      shared.MapGrid.mNodeWidth = shared.MapGrid.mMapWidth / gridWidth;
      shared.MapGrid.mNodeHeight = shared.MapGrid.mMapHeight / gridHeight;
      for(var _loc2_ = 0; _loc2_ < shared.MapGrid.mGridHeight; _loc2_++)
      {
         this.mMap[_loc2_] = new Array(gridWidth);
      }
   }
   function showDebugNodes()
   {
      if(!this.mDebugContainer)
      {
         this.mDebugContainer = this.mScope.createEmptyMovieClip("debugLayer", this.mScope.getNextHighestDepth());
      }
      for(var _loc3_ = 0; _loc3_ < shared.MapGrid.mGridHeight; _loc3_++)
      {
         for(_loc2_ = 0; _loc2_ < shared.MapGrid.mGridWidth; _loc2_++)
         {
            _loc4_ = new shared.mapElement.Debug(this.mDebugContainer, new flash.geom.Point(_loc2_ * shared.MapGrid.mNodeWidth, _loc3_ * shared.MapGrid.mNodeHeight), shared.MapGrid.mNodeWidth, shared.MapGrid.mNodeHeight);
            this.addElement(_loc4_);
         }
      }
   }
   function displayNodesInRange(nodePosition)
   {
      if(nodePosition.x == undefined || nodePosition.y == undefined)
      {
         trace("MapGrid :: Can't update display for nodePosition : " + nodePosition);
         return;
      }
      this.hideNodesOutOfRange(nodePosition);
      var _loc11_ = nodePosition.x - shared.MapGrid.DRAW_DISTANCE_X;
      var _loc10_ = nodePosition.y - shared.MapGrid.DRAW_DISTANCE_Y;
      var _loc9_ = nodePosition.x + shared.MapGrid.DRAW_DISTANCE_X;
      var _loc8_ = nodePosition.y + shared.MapGrid.DRAW_DISTANCE_Y;
      if(_loc11_ < 0)
      {
         _loc11_ = 0;
      }
      if(_loc10_ < 0)
      {
         _loc10_ = 0;
      }
      if(_loc9_ > shared.MapGrid.mGridWidth - 1)
      {
         _loc9_ = shared.MapGrid.mGridWidth - 1;
      }
      if(_loc8_ > shared.MapGrid.mGridHeight - 1)
      {
         _loc8_ = shared.MapGrid.mGridHeight - 1;
      }
      var _loc3_ = new flash.geom.Point(_loc11_, _loc10_);
      var _loc12_ = new flash.geom.Point(_loc9_, _loc8_);
      var _loc5_ = _loc12_.x - _loc3_.x;
      var _loc7_ = _loc12_.y - _loc3_.y;
      var _loc14_ = undefined;
      for(var _loc4_ = _loc3_.y; _loc4_ <= _loc3_.y + _loc7_; _loc4_++)
      {
         for(_loc2_ = _loc3_.x; _loc2_ <= _loc3_.x + _loc5_; _loc2_++)
         {
            this.displayNode(new flash.geom.Point(_loc2_, _loc4_));
         }
      }
      this.dispatchEvent({type: "VisibleNodeUpdate"});
   }
   function displayNode(gridPosition)
   {
      var _loc3_ = this.getElementsByLocation(gridPosition);
      var _loc4_ = undefined;
      if(_loc3_ != undefined)
      {
         for(_loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
         {
            _loc4_ = _loc3_[_loc2_];
            this.displayElement(_loc4_);
         }
      }
   }
   function hideElement(element)
   {
      var _loc3_ = undefined;
      if(element.isVisible())
      {
         if(element.hide())
         {
            for(_loc2_ = 0; _loc2_ < this.mVisibleElements.length; _loc2_++)
            {
               _loc3_ = this.mVisibleElements[_loc2_];
               if(_loc3_.getMapID() == element.getMapID())
               {
                  this.mVisibleElements.splice(_loc2_, 1);
                  return;
               }
            }
         }
      }
   }
   function displayElement(element)
   {
      if(!element.isVisible())
      {
         element.display();
         this.mVisibleElements.push(element);
      }
   }
   function getElementsByLocation(gridPosition)
   {
      var _loc2_ = this.mMap[gridPosition.y][gridPosition.x];
      return _loc2_;
   }
   function hideVisibleNodes()
   {
      for(var _loc2_ = 0; _loc2_ < this.mVisibleElements.length; _loc2_++)
      {
         this.hideElement(this.mVisibleElements[_loc2_]);
      }
   }
   function getNodeWidth()
   {
      return shared.MapGrid.mNodeWidth;
   }
   function getNodeHeight()
   {
      return shared.MapGrid.mNodeHeight;
   }
   function getGridWidth()
   {
      return shared.MapGrid.mGridWidth;
   }
   function getGridHeight()
   {
      return shared.MapGrid.mGridHeight;
   }
   function hideNodesOutOfRange(nodePosition)
   {
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = this.mVisibleElements.length;
      for(var _loc2_ = 0; _loc2_ < this.mVisibleElements.length; _loc2_++)
      {
         _loc3_ = this.mVisibleElements[_loc2_];
         if(_loc3_.isVisible())
         {
            if(!_loc3_.inRangeOfPosition(nodePosition, shared.MapGrid.DRAW_DISTANCE_X, shared.MapGrid.DRAW_DISTANCE_Y))
            {
               if(_loc3_.hide())
               {
                  this.mVisibleElements.splice(_loc2_, 1);
                  _loc2_--;
               }
            }
         }
      }
   }
   function addElement(element, gridPosition)
   {
      if(element == undefined || element.isRemovePending())
      {
         trace("MapGrid :: Can't add null or removed element");
         return;
      }
      if(gridPosition == undefined)
      {
         gridPosition = shared.MapGrid.convertToGridPosition(element.getPosition());
      }
      if(this.mMap[gridPosition.y][gridPosition.x] == undefined)
      {
         this.mMap[gridPosition.y][gridPosition.x] = new Array();
      }
      var _loc7_ = element.getDimensions();
      if(_loc7_.width > shared.MapGrid.mNodeWidth || _loc7_.height > shared.MapGrid.mNodeWidth)
      {
         _loc6_ = new flash.geom.Point(Math.ceil(_loc7_.width / shared.MapGrid.mNodeWidth), Math.ceil(_loc7_.height / shared.MapGrid.mNodeHeight));
         for(_loc4_ = 0; _loc4_ < _loc6_.y; _loc4_++)
         {
            for(_loc3_ = 0; _loc3_ < _loc6_.x; _loc3_++)
            {
               if(gridPosition.x + _loc3_ < shared.MapGrid.mGridWidth && gridPosition.y + _loc4_ < shared.MapGrid.mGridHeight)
               {
                  if(this.mMap[gridPosition.y + _loc4_][gridPosition.x + _loc3_] == undefined)
                  {
                     this.mMap[gridPosition.y + _loc4_][gridPosition.x + _loc3_] = new Array();
                  }
                  this.mMap[gridPosition.y + _loc4_][gridPosition.x + _loc3_].push(element);
               }
            }
         }
      }
      else
      {
         this.mMap[gridPosition.y][gridPosition.x].push(element);
      }
      if(element.getMapID() == null)
      {
         element.setMapID(this.mLastMapID++);
      }
      if(element.inRangeOfPosition(this.getCenterNode(), shared.MapGrid.DRAW_DISTANCE_X, shared.MapGrid.DRAW_DISTANCE_Y))
      {
         this.displayElement(element);
      }
   }
   function removeElement(targetElement, gridPosition)
   {
      var _loc3_ = undefined;
      if(gridPosition == undefined)
      {
         _loc3_ = this.getElementsByLocation(shared.MapGrid.convertToGridPosition(targetElement.getPosition()));
      }
      else
      {
         _loc3_ = this.getElementsByLocation(gridPosition);
      }
      var _loc4_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc4_ = _loc3_[_loc2_];
         if(_loc4_.getMapID() == targetElement.getMapID())
         {
            _loc3_.splice(_loc2_, 1);
            return;
         }
      }
   }
   function moveElement(element, currentPosition, newPosition)
   {
      this.removeElement(element, currentPosition);
      this.addElement(element, newPosition);
   }
   function getClosestNodeWithinRange(targetNode, distance)
   {
      var _loc6_ = this.getNodesNearNode(targetNode, distance);
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc8_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc6_.length; _loc2_++)
      {
         _loc3_ = _loc6_[_loc2_];
         if(!targetNode.equals(_loc3_))
         {
            distance = Math.abs(flash.geom.Point.distance(targetNode, _loc3_));
            if(distance < _loc5_ || _loc5_ == undefined)
            {
               _loc5_ = distance;
               _loc8_ = _loc3_;
            }
         }
      }
      return _loc8_;
   }
   function getClosestNodeAtDistance(targetNode, distance)
   {
      var _loc6_ = this.getRandomNodeNearNode(targetNode, distance, true);
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc7_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc6_.length; _loc2_++)
      {
         _loc3_ = _loc6_[_loc2_];
         distance = Math.abs(flash.geom.Point.distance(targetNode, _loc3_));
         if(distance < _loc5_ || _loc5_ == undefined)
         {
            _loc5_ = distance;
            _loc7_ = _loc3_;
         }
      }
      return _loc7_;
   }
   function getNodesNearNode(targetNode, distance) /*: 4 3 2 */
   {
      return this.getRandomNodeNearNode(targetNode, distance, true, false, true);
   }
   function getRandomNodeNearNode(targetNode, distance, getAllNodes, anyType, fullArea) /*: 16 13 14 15 10 11 */
   {
      if(targetNode == undefined || targetNode.x == undefined || targetNode.y == undefined)
      {
         trace("MapGrid :: ERROR! Undefined target node!");
         return new flash.geom.Point(0, 0);
      }
      var _loc4_ = targetNode.x - distance;
      var _loc8_ = targetNode.x + distance;
      var _loc5_ = targetNode.y - distance;
      var _loc7_ = targetNode.y + distance;
      var _loc9_ = _loc8_ - _loc4_;
      var _loc12_ = _loc7_ - _loc5_;
      var _loc6_ = new Array();
      for(var _loc3_ = _loc5_; _loc3_ <= _loc5_ + _loc12_; _loc3_++)
      {
         for(_loc2_ = _loc4_; _loc2_ <= _loc4_ + _loc9_; _loc2_++)
         {
            if(_loc3_ == _loc5_ || _loc3_ == _loc7_ || _loc2_ == _loc4_ || _loc2_ == _loc8_ || fullArea)
            {
               if(this.mPathMap[_loc3_][_loc2_] != undefined && (this.mPathMap[_loc3_][_loc2_] != 0 || anyType))
               {
                  _loc6_.push(new flash.geom.Point(_loc2_, _loc3_));
               }
            }
         }
      }
      if(_loc6_.length > 0)
      {
         if(getAllNodes)
         {
            return _loc6_;
         }
         else
         {
            return _loc6_[utils.Utils.getRandomNumber(0, _loc6_.length, Math.floor)];
         }
      }
      else
      {
         trace("MapGrid :: getRandomNodeNearNode : ERROR No nodes available at distance : " + distance + " from " + targetNode);
         return null;
      }
   }
   function getMapPosition()
   {
      var _loc2_ = new flash.geom.Point(this.mScope._x, this.mScope._y);
      return _loc2_;
   }
   function traceMap()
   {
      var _loc5_ = "";
      var _loc3_ = undefined;
      trace("MapGrid :: tracePathMap : ************************************* size : " + this.mMap.length + "/" + this.mMap[0].length);
      for(var _loc4_ = 0; _loc4_ < this.mMap.length; _loc4_++)
      {
         for(_loc2_ = 0; _loc2_ < this.mMap[_loc4_].length; _loc2_++)
         {
            _loc3_ = this.mMap[_loc4_][_loc2_].length;
            if(_loc3_ == undefined)
            {
               _loc3_ = 0;
            }
            _loc5_ += _loc3_ + " | ";
         }
         trace(_loc5_);
         _loc5_ = "";
      }
      trace("***************************************************************");
   }
   function findPathToNode(node1, node2) /*: 5 4 3 */
   {
      var _loc2_ = this._pathfinding.findPath(this.mPathMap, node1.x, node1.y, node2.x, node2.y);
      return _loc2_;
   }
   function getCenterNode()
   {
      return shared.MapGrid.convertToGridPosition(new flash.geom.Point(-this.mScope._x + shared.Map.__get__viewWidth() * 0.5, -this.mScope._y + shared.Map.__get__viewHeight() * 0.5));
   }
   function getCenterPosition()
   {
      return new flash.geom.Point(-this.mScope._x + shared.Map.__get__viewWidth() * 0.5, -this.mScope._y + shared.Map.__get__viewHeight() * 0.5);
   }
   static function convertToGridPosition(position)
   {
      if(position.x != undefined && position.y != undefined)
      {
         position = new flash.geom.Point(Math.floor(position.x / shared.MapGrid.mNodeWidth), Math.floor(position.y / shared.MapGrid.mNodeHeight));
         return position;
      }
   }
   static function convertToMapPosition(gridPosition)
   {
      var _loc1_ = new flash.geom.Point(gridPosition.x * shared.MapGrid.mNodeWidth, gridPosition.y * shared.MapGrid.mNodeHeight);
      return _loc1_;
   }
   static function get nodeWidth()
   {
      return shared.MapGrid.mNodeWidth;
   }
   static function get nodeHeight()
   {
      return shared.MapGrid.mNodeHeight;
   }
   static function get gridWidth()
   {
      return shared.MapGrid.mGridWidth;
   }
   static function get gridHeight()
   {
      return shared.MapGrid.mGridHeight;
   }
   static function get mapWidth()
   {
      return shared.MapGrid.mMapWidth;
   }
   static function get mapHeight()
   {
      return shared.MapGrid.mMapHeight;
   }
}
