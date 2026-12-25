class shared.MapGrid
{
   var _pathfinding;
   var dispatchEvent;
   var mDebugContainer;
   var mMap;
   var mPathMap;
   var mScope;
   var mVisibleElements;
   static var mGridHeight;
   static var mGridWidth;
   static var mMapHeight;
   static var mMapWidth;
   static var mNodeHeight;
   static var mNodeWidth;
   var DEBUG_MODE = true;
   var mLastMapID = 0;
   static var DRAW_DISTANCE_X = 4;
   static var DRAW_DISTANCE_Y = 3;
   function MapGrid(scope)
   {
      utils.Logger.log("MapGrid :: new MapGrid at : " + scope,utils.Logger.ALL);
      mx.events.EventDispatcher.initialize(this);
      this.mScope = scope;
      this._pathfinding = new Pathfinding(10,14,false,false);
   }
   function createMap(mapWidth, mapHeight, gridWidth, gridHeight)
   {
      this.mMap = new Array(gridHeight);
      this.mPathMap = new Array();
      this.mVisibleElements = new Array();
      mMapWidth = mapWidth;
      mMapHeight = mapHeight;
      mGridWidth = gridWidth;
      mGridHeight = gridHeight;
      mNodeWidth = mMapWidth / gridWidth;
      mNodeHeight = mMapHeight / gridHeight;
      var _loc2_ = 0;
      while(_loc2_ < mGridHeight)
      {
         this.mMap[_loc2_] = new Array(gridWidth);
         _loc2_ = _loc2_ + 1;
      }
   }
   function showDebugNodes()
   {
      if(!this.mDebugContainer)
      {
         this.mDebugContainer = this.mScope.createEmptyMovieClip("debugLayer",this.mScope.getNextHighestDepth());
      }
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < mGridHeight)
      {
         _loc2_ = 0;
         while(_loc2_ < mGridWidth)
         {
            _loc4_ = new shared.mapElement.Debug(this.mDebugContainer,new flash.geom.Point(_loc2_ * mNodeWidth,_loc3_ * mNodeHeight),mNodeWidth,mNodeHeight);
            this.addElement(_loc4_);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function displayNodesInRange(nodePosition)
   {
      if(nodePosition.x == undefined || nodePosition.y == undefined)
      {
         trace("MapGrid :: Can\'t update display for nodePosition : " + nodePosition);
         return undefined;
      }
      this.hideNodesOutOfRange(nodePosition);
      var _loc11_ = nodePosition.x - DRAW_DISTANCE_X;
      var _loc10_ = nodePosition.y - DRAW_DISTANCE_Y;
      var _loc9_ = nodePosition.x + DRAW_DISTANCE_X;
      var _loc8_ = nodePosition.y + DRAW_DISTANCE_Y;
      if(_loc11_ < 0)
      {
         _loc11_ = 0;
      }
      if(_loc10_ < 0)
      {
         _loc10_ = 0;
      }
      if(_loc9_ > mGridWidth - 1)
      {
         _loc9_ = mGridWidth - 1;
      }
      if(_loc8_ > mGridHeight - 1)
      {
         _loc8_ = mGridHeight - 1;
      }
      var _loc3_ = new flash.geom.Point(_loc11_,_loc10_);
      var _loc12_ = new flash.geom.Point(_loc9_,_loc8_);
      var _loc5_ = _loc12_.x - _loc3_.x;
      var _loc7_ = _loc12_.y - _loc3_.y;
      var _loc14_;
      var _loc4_ = _loc3_.y;
      var _loc2_;
      while(_loc4_ <= _loc3_.y + _loc7_)
      {
         _loc2_ = _loc3_.x;
         while(_loc2_ <= _loc3_.x + _loc5_)
         {
            this.displayNode(new flash.geom.Point(_loc2_,_loc4_));
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.dispatchEvent({type:"VisibleNodeUpdate"});
   }
   function displayNode(gridPosition)
   {
      var _loc3_ = this.getElementsByLocation(gridPosition);
      var _loc4_;
      var _loc2_;
      if(_loc3_ != undefined)
      {
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc2_];
            this.displayElement(_loc4_);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function hideElement(element)
   {
      var _loc3_;
      var _loc2_;
      if(element.isVisible())
      {
         if(element.hide())
         {
            _loc2_ = 0;
            while(_loc2_ < this.mVisibleElements.length)
            {
               _loc3_ = this.mVisibleElements[_loc2_];
               if(_loc3_.getMapID() == element.getMapID())
               {
                  this.mVisibleElements.splice(_loc2_,1);
                  return undefined;
               }
               _loc2_ = _loc2_ + 1;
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
      var _loc2_ = 0;
      while(_loc2_ < this.mVisibleElements.length)
      {
         this.hideElement(this.mVisibleElements[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getNodeWidth()
   {
      return mNodeWidth;
   }
   function getNodeHeight()
   {
      return mNodeHeight;
   }
   function getGridWidth()
   {
      return mGridWidth;
   }
   function getGridHeight()
   {
      return mGridHeight;
   }
   function hideNodesOutOfRange(nodePosition)
   {
      var _loc3_;
      var _loc6_;
      var _loc5_ = this.mVisibleElements.length;
      var _loc2_ = 0;
      while(_loc2_ < this.mVisibleElements.length)
      {
         _loc3_ = this.mVisibleElements[_loc2_];
         if(_loc3_.isVisible())
         {
            if(!_loc3_.inRangeOfPosition(nodePosition,DRAW_DISTANCE_X,DRAW_DISTANCE_Y))
            {
               if(_loc3_.hide())
               {
                  this.mVisibleElements.splice(_loc2_,1);
                  _loc2_ = _loc2_ - 1;
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addElement(element, gridPosition)
   {
      if(element == undefined || element.isRemovePending())
      {
         trace("MapGrid :: Can\'t add null or removed element");
         return undefined;
      }
      if(gridPosition == undefined)
      {
         gridPosition = convertToGridPosition(element.getPosition());
      }
      if(this.mMap[gridPosition.y][gridPosition.x] == undefined)
      {
         this.mMap[gridPosition.y][gridPosition.x] = new Array();
      }
      var _loc7_ = element.getDimensions();
      var _loc6_;
      var _loc4_;
      var _loc3_;
      if(_loc7_.width > mNodeWidth || _loc7_.height > mNodeWidth)
      {
         _loc6_ = new flash.geom.Point(Math.ceil(_loc7_.width / mNodeWidth),Math.ceil(_loc7_.height / mNodeHeight));
         _loc4_ = 0;
         while(_loc4_ < _loc6_.y)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc6_.x)
            {
               if(gridPosition.x + _loc3_ < mGridWidth && gridPosition.y + _loc4_ < mGridHeight)
               {
                  if(this.mMap[gridPosition.y + _loc4_][gridPosition.x + _loc3_] == undefined)
                  {
                     this.mMap[gridPosition.y + _loc4_][gridPosition.x + _loc3_] = new Array();
                  }
                  this.mMap[gridPosition.y + _loc4_][gridPosition.x + _loc3_].push(element);
               }
               _loc3_ = _loc3_ + 1;
            }
            _loc4_ = _loc4_ + 1;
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
      if(element.inRangeOfPosition(this.getCenterNode(),DRAW_DISTANCE_X,DRAW_DISTANCE_Y))
      {
         this.displayElement(element);
      }
   }
   function removeElement(targetElement, gridPosition)
   {
      var _loc3_;
      if(gridPosition == undefined)
      {
         _loc3_ = this.getElementsByLocation(convertToGridPosition(targetElement.getPosition()));
      }
      else
      {
         _loc3_ = this.getElementsByLocation(gridPosition);
      }
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_];
         if(_loc4_.getMapID() == targetElement.getMapID())
         {
            _loc3_.splice(_loc2_,1);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function moveElement(element, currentPosition, newPosition)
   {
      this.removeElement(element,currentPosition);
      this.addElement(element,newPosition);
   }
   function getClosestNodeWithinRange(targetNode, distance)
   {
      var _loc6_ = this.getNodesNearNode(targetNode,distance);
      var _loc3_;
      var _loc5_;
      var _loc8_;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_.length)
      {
         _loc3_ = _loc6_[_loc2_];
         if(!targetNode.equals(_loc3_))
         {
            distance = Math.abs(flash.geom.Point.distance(targetNode,_loc3_));
            if(distance < _loc5_ || _loc5_ == undefined)
            {
               _loc5_ = distance;
               _loc8_ = _loc3_;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc8_;
   }
   function getClosestNodeAtDistance(targetNode, distance)
   {
      var _loc6_ = this.getRandomNodeNearNode(targetNode,distance,true);
      var _loc3_;
      var _loc5_;
      var _loc7_;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_.length)
      {
         _loc3_ = _loc6_[_loc2_];
         distance = Math.abs(flash.geom.Point.distance(targetNode,_loc3_));
         if(distance < _loc5_ || _loc5_ == undefined)
         {
            _loc5_ = distance;
            _loc7_ = _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc7_;
   }
   function getNodesNearNode(targetNode, distance)
   {
      return this.getRandomNodeNearNode(targetNode,distance,true,false,true);
   }
   function getRandomNodeNearNode(targetNode, distance, getAllNodes, anyType, fullArea)
   {
      if(targetNode == undefined || targetNode.x == undefined || targetNode.y == undefined)
      {
         trace("MapGrid :: ERROR! Undefined target node!");
         return new flash.geom.Point(0,0);
      }
      var _loc4_ = targetNode.x - distance;
      var _loc8_ = targetNode.x + distance;
      var _loc5_ = targetNode.y - distance;
      var _loc7_ = targetNode.y + distance;
      var _loc9_ = _loc8_ - _loc4_;
      var _loc12_ = _loc7_ - _loc5_;
      var _loc6_ = new Array();
      var _loc3_ = _loc5_;
      var _loc2_;
      while(_loc3_ <= _loc5_ + _loc12_)
      {
         _loc2_ = _loc4_;
         while(_loc2_ <= _loc4_ + _loc9_)
         {
            if(_loc3_ == _loc5_ || _loc3_ == _loc7_ || _loc2_ == _loc4_ || _loc2_ == _loc8_ || fullArea)
            {
               if(this.mPathMap[_loc3_][_loc2_] != undefined && (this.mPathMap[_loc3_][_loc2_] != 0 || anyType))
               {
                  _loc6_.push(new flash.geom.Point(_loc2_,_loc3_));
               }
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc6_.length > 0)
      {
         if(getAllNodes)
         {
            return _loc6_;
         }
         return _loc6_[utils.Utils.getRandomNumber(0,_loc6_.length,Math.floor)];
      }
      trace("MapGrid :: getRandomNodeNearNode : ERROR No nodes available at distance : " + distance + " from " + targetNode);
      return null;
   }
   function getMapPosition()
   {
      var _loc2_ = new flash.geom.Point(this.mScope._x,this.mScope._y);
      return _loc2_;
   }
   function traceMap()
   {
      var _loc5_ = "";
      var _loc3_;
      trace("MapGrid :: tracePathMap : ************************************* size : " + this.mMap.length + "/" + this.mMap[0].length);
      var _loc4_ = 0;
      var _loc2_;
      while(_loc4_ < this.mMap.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mMap[_loc4_].length)
         {
            _loc3_ = this.mMap[_loc4_][_loc2_].length;
            if(_loc3_ == undefined)
            {
               _loc3_ = 0;
            }
            _loc5_ += _loc3_ + " | ";
            _loc2_ = _loc2_ + 1;
         }
         trace(_loc5_);
         _loc5_ = "";
         _loc4_ = _loc4_ + 1;
      }
      trace("***************************************************************");
   }
   function findPathToNode(node1, node2)
   {
      var _loc2_ = this._pathfinding.findPath(this.mPathMap,node1.x,node1.y,node2.x,node2.y);
      return _loc2_;
   }
   function getCenterNode()
   {
      return convertToGridPosition(new flash.geom.Point(- this.mScope._x + shared.Map.viewWidth * 0.5,- this.mScope._y + shared.Map.viewHeight * 0.5));
   }
   function getCenterPosition()
   {
      return new flash.geom.Point(- this.mScope._x + shared.Map.viewWidth * 0.5,- this.mScope._y + shared.Map.viewHeight * 0.5);
   }
   static function convertToGridPosition(position)
   {
      if(position.x != undefined && position.y != undefined)
      {
         position = new flash.geom.Point(Math.floor(position.x / mNodeWidth),Math.floor(position.y / mNodeHeight));
         return position;
      }
   }
   static function convertToMapPosition(gridPosition)
   {
      var _loc1_ = new flash.geom.Point(gridPosition.x * mNodeWidth,gridPosition.y * mNodeHeight);
      return _loc1_;
   }
   static function get nodeWidth()
   {
      return mNodeWidth;
   }
   static function get nodeHeight()
   {
      return mNodeHeight;
   }
   static function get gridWidth()
   {
      return mGridWidth;
   }
   static function get gridHeight()
   {
      return mGridHeight;
   }
   static function get mapWidth()
   {
      return mMapWidth;
   }
   static function get mapHeight()
   {
      return mMapHeight;
   }
}
