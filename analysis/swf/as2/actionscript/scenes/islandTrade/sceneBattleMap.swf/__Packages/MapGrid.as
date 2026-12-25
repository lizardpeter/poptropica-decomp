class MapGrid
{
   static var _pathfinding;
   static var mDebugContainer;
   static var mGridHeight;
   static var mGridMap;
   static var mGridWidth;
   static var mMapHeight;
   static var mMapWidth;
   static var mNodeHeight;
   static var mNodeWidth;
   static var mPathMap;
   static var mRandomFieldElements;
   static var mScope;
   static var mVisibleNodes;
   static var DEBUG_MODE = false;
   static var DRAW_DISTANCE_X = 5;
   static var DRAW_DISTANCE_Y = 4;
   function MapGrid()
   {
   }
   static function init(scope)
   {
      trace("MapGrid :: new MapGrid at : " + scope);
      mScope = scope;
      _pathfinding = new Pathfinding(10,14,false,false);
   }
   static function createMap(mapWidth, mapHeight, gridWidth, gridHeight)
   {
      mGridMap = new Array();
      mPathMap = new Array();
      mVisibleNodes = new Array();
      mMapWidth = mapWidth;
      mMapHeight = mapHeight;
      mGridWidth = gridWidth;
      mGridHeight = gridHeight;
      mNodeWidth = mMapWidth / gridWidth;
      mNodeHeight = mMapHeight / gridHeight;
      if(DEBUG_MODE)
      {
         mDebugContainer = mScope.createEmptyMovieClip("debugLayer",mScope.getNextHighestDepth());
      }
      var _loc1_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc1_ < mGridHeight)
      {
         mGridMap[_loc1_] = new Array();
         mPathMap[_loc1_] = new Array();
         _loc2_ = 0;
         while(_loc2_ < mGridWidth)
         {
            mGridMap[_loc1_].push(1);
            mPathMap[_loc1_].push(1);
            if(DEBUG_MODE)
            {
               _loc3_ = new mapElement.Debug(mDebugContainer,new flash.geom.Point(_loc2_,_loc1_));
               updateNode(_loc3_,false);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   static function tracePathMap(grid)
   {
      var _loc2_ = mPathMap;
      if(grid)
      {
         _loc2_ = mGridMap;
      }
      trace("MapGrid :: tracePathMap : " + grid + "*************************************");
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         trace(_loc2_[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
      trace("*************************************************************");
   }
   static function displayNodesInRange(nodePosition)
   {
      if(nodePosition.x == undefined || nodePosition.y == undefined)
      {
         trace("MapGrid :: Can\'t update display for nodePosition : " + nodePosition);
         return undefined;
      }
      hideNodesOutOfRange(nodePosition);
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
      var _loc4_ = new flash.geom.Point(_loc11_,_loc10_);
      var _loc12_ = new flash.geom.Point(_loc9_,_loc8_);
      var _loc5_ = _loc12_.x - _loc4_.x;
      var _loc7_ = _loc12_.y - _loc4_.y;
      var _loc2_;
      var _loc3_ = _loc4_.y;
      var _loc1_;
      while(_loc3_ <= _loc4_.y + _loc7_)
      {
         _loc1_ = _loc4_.x;
         while(_loc1_ <= _loc4_.x + _loc5_)
         {
            if(mGridMap[_loc3_][_loc1_] != 1)
            {
               _loc2_ = mGridMap[_loc3_][_loc1_];
               if(!_loc2_.isVisible())
               {
                  _loc2_.display();
                  mVisibleNodes.push(_loc2_);
               }
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   static function hideVisibleNodes()
   {
      var _loc1_ = 0;
      while(_loc1_ < mVisibleNodes.length)
      {
         mVisibleNodes[_loc1_].hide();
         _loc1_ = _loc1_ + 1;
      }
      mVisibleNodes = new Array();
   }
   static function getNodeWidth()
   {
      return mNodeWidth;
   }
   static function getNodeHeight()
   {
      return mNodeHeight;
   }
   static function getGridWidth()
   {
      return mGridWidth;
   }
   static function getGridHeight()
   {
      return mGridHeight;
   }
   static function hideNodesOutOfRange(nodePosition)
   {
      var _loc3_;
      var _loc2_;
      var _loc9_ = mVisibleNodes.length;
      var _loc1_ = 0;
      var _loc8_;
      var _loc6_;
      var _loc5_;
      var _loc4_;
      while(_loc1_ < mVisibleNodes.length)
      {
         _loc3_ = mVisibleNodes[_loc1_];
         if(_loc3_.isVisible())
         {
            _loc2_ = _loc3_.getGridPosition();
            _loc8_ = _loc3_.getDimensions();
            _loc6_ = new flash.geom.Point(Math.ceil(_loc8_.width / mNodeWidth),Math.ceil(_loc8_.height / mNodeHeight));
            _loc2_ = _loc3_.getGridPosition();
            _loc5_ = 0;
            _loc4_ = 0;
            if(_loc6_.x > 1)
            {
               _loc5_ = _loc6_.x - 1;
            }
            if(_loc6_.y > 1)
            {
               _loc4_ = _loc6_.y - 1;
            }
            if(_loc5_ > mGridWidth - 1)
            {
               _loc5_ = mGridWidth - 1;
            }
            if(_loc4_ > mGridHeight - 1)
            {
               _loc4_ = mGridHeight - 1;
            }
            if(_loc2_.x >= nodePosition.x + DRAW_DISTANCE_X || _loc2_.x + _loc5_ <= nodePosition.x - DRAW_DISTANCE_X || _loc2_.y >= nodePosition.y + DRAW_DISTANCE_Y || _loc2_.y + _loc4_ <= nodePosition.y - DRAW_DISTANCE_Y)
            {
               mVisibleNodes.splice(_loc1_,1);
               _loc1_ = _loc1_ - 1;
               _loc3_.hide();
            }
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   static function updateNode(element, display)
   {
      var _loc2_ = element.getGridPosition();
      var _loc6_ = element.getDimensions();
      var _loc5_ = new flash.geom.Point(Math.ceil(_loc6_.width / mNodeWidth),Math.ceil(_loc6_.height / mNodeHeight));
      var _loc3_;
      var _loc1_;
      if(_loc5_.x > 1 || _loc5_.y > 1)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc5_.y)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc5_.x)
            {
               if(_loc2_.x + _loc1_ < mGridWidth && _loc2_.y + _loc3_ < mGridHeight)
               {
                  mGridMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = element;
                  mPathMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = element.getPathCost();
               }
               _loc1_ = _loc1_ + 1;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         mGridMap[_loc2_.y][_loc2_.x] = element;
         mPathMap[_loc2_.y][_loc2_.x] = element.getPathCost();
      }
      if(display)
      {
         displayNode(_loc2_.x,_loc2_.y);
      }
   }
   static function getNodeData(nodePosition)
   {
      var _loc1_ = new Object();
      _loc1_.element = mGridMap[nodePosition.y][nodePosition.x];
      _loc1_.path = mPathMap[nodePosition.y][nodePosition.x];
      return _loc1_;
   }
   static function clearNodeAtPosition(position)
   {
      clearNode(mGridMap[position.y][position.x],position);
   }
   static function clearNode(element, position)
   {
      var _loc2_ = element.getGridPosition();
      if(position)
      {
         _loc2_ = position.clone();
      }
      var _loc5_ = element.getDimensions();
      var _loc4_ = new flash.geom.Point(Math.ceil(_loc5_.width / mNodeWidth),Math.ceil(_loc5_.height / mNodeHeight));
      var _loc3_;
      var _loc1_;
      if(_loc4_.x > 1 || _loc4_.y > 1)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.y)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc4_.x)
            {
               if(_loc2_.x + _loc1_ < mGridWidth && _loc2_.y + _loc3_ < mGridHeight)
               {
                  mGridMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = 1;
                  mPathMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = 1;
               }
               _loc1_ = _loc1_ + 1;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         mGridMap[_loc2_.y][_loc2_.x] = 1;
         mPathMap[_loc2_.y][_loc2_.x] = 1;
      }
   }
   static function displayNode(x, y)
   {
      var _loc1_ = mGridMap[y][x];
      _loc1_.display(mScope);
   }
   static function generateRandomField(scope, elementTypes, min, max, density)
   {
      var _loc12_ = max.x - min.x;
      var _loc14_ = max.y - min.y;
      var _loc6_;
      var _loc3_;
      var _loc5_;
      var _loc4_;
      var _loc2_ = min.y;
      var _loc1_;
      var _loc8_;
      var _loc9_;
      while(_loc2_ <= min.y + _loc14_)
      {
         _loc1_ = min.x;
         while(_loc1_ <= min.x + _loc12_)
         {
            if(mPathMap[_loc2_][_loc1_] == 1 && mPathMap[_loc2_ - 1][_loc1_ - 1] == 1 && mPathMap[_loc2_][_loc1_ - 1] == 1 && mPathMap[_loc2_ + 1][_loc1_ - 1] == 1 && mPathMap[_loc2_ - 1][_loc1_] == 1 && mPathMap[_loc2_ + 1][_loc1_] == 1 && mPathMap[_loc2_ - 1][_loc1_ + 1] == 1 && mPathMap[_loc2_][_loc1_ + 1] == 1 && mPathMap[_loc2_ + 1][_loc1_ + 1] == 1)
            {
               _loc5_ = elementTypes[utils.Utils.getRandomNumber(0,elementTypes.length,Math.floor)];
               _loc3_ = _loc5_.type;
               if(_loc5_.density)
               {
                  density = _loc5_.density;
               }
               _loc4_ = scope;
               if(_loc5_.scope)
               {
                  _loc4_ = _loc5_.scope;
               }
               if(utils.Utils.getRandomNumber(1,density,Math.round) == 1)
               {
                  if(_loc3_ == "rocks")
                  {
                     _loc3_ = "rocks" + utils.Utils.getRandomNumber(0,5,Math.floor);
                     _loc6_ = new mapElement.Rocks(_loc4_,new flash.geom.Point(_loc1_,_loc2_),_loc3_);
                  }
                  else if(_loc3_ == "booty")
                  {
                     _loc8_ = 1;
                     _loc9_ = 1;
                     _loc6_ = new mapElement.Booty(_loc4_,new flash.geom.Point(_loc1_,_loc2_),"BattleMap/assets/salvage.swf",_loc8_,_loc9_);
                  }
                  else if(_loc3_ == "whirlpool")
                  {
                     _loc6_ = new mapElement.Whirlpool(_loc4_,new flash.geom.Point(_loc1_,_loc2_),_loc3_);
                  }
                  else if(_loc3_ == "storm")
                  {
                     _loc6_ = new mapElement.Storm(_loc4_,new flash.geom.Point(_loc1_,_loc2_),_loc3_);
                  }
                  mRandomFieldElements.push(_loc6_);
               }
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function clearRandomField()
   {
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < mRandomFieldElements.length)
      {
         _loc2_ = mRandomFieldElements[_loc1_];
         clearNode(_loc2_);
         _loc2_.destroy();
         _loc1_ = _loc1_ + 1;
      }
   }
   static function getClosestNodeWithinRange(targetNode, distance)
   {
      var _loc5_ = getNodesNearNode(targetNode,distance);
      var _loc2_;
      var _loc4_;
      var _loc7_;
      var _loc1_ = 0;
      while(_loc1_ < _loc5_.length)
      {
         _loc2_ = _loc5_[_loc1_];
         if(!targetNode.equals(_loc2_))
         {
            distance = Math.abs(flash.geom.Point.distance(targetNode,_loc2_));
            if(distance < _loc4_ || _loc4_ == undefined)
            {
               _loc4_ = distance;
               _loc7_ = _loc2_;
            }
         }
         _loc1_ = _loc1_ + 1;
      }
      return _loc7_;
   }
   static function getClosestNodeAtDistance(targetNode, distance)
   {
      var _loc5_ = getRandomNodeNearNode(targetNode,distance,true);
      var _loc2_;
      var _loc4_;
      var _loc6_;
      var _loc1_ = 0;
      while(_loc1_ < _loc5_.length)
      {
         _loc2_ = _loc5_[_loc1_];
         distance = Math.abs(flash.geom.Point.distance(targetNode,_loc2_));
         if(distance < _loc4_ || _loc4_ == undefined)
         {
            _loc4_ = distance;
            _loc6_ = _loc2_;
         }
         _loc1_ = _loc1_ + 1;
      }
      return _loc6_;
   }
   static function getNodesNearNode(targetNode, distance)
   {
      return getRandomNodeNearNode(targetNode,distance,true,false,true);
   }
   static function getRandomNodeNearNode(targetNode, distance, getAllNodes, anyType, fullArea)
   {
      if(targetNode == undefined || targetNode.x == undefined || targetNode.y == undefined)
      {
         trace("MapGrid :: ERROR! Undefined target node!");
         return new flash.geom.Point(0,0);
      }
      var _loc3_ = targetNode.x - distance;
      var _loc7_ = targetNode.x + distance;
      var _loc4_ = targetNode.y - distance;
      var _loc6_ = targetNode.y + distance;
      var _loc8_ = _loc7_ - _loc3_;
      var _loc11_ = _loc6_ - _loc4_;
      var _loc5_ = new Array();
      var _loc2_ = _loc4_;
      var _loc1_;
      while(_loc2_ <= _loc4_ + _loc11_)
      {
         _loc1_ = _loc3_;
         while(_loc1_ <= _loc3_ + _loc8_)
         {
            if(_loc2_ == _loc4_ || _loc2_ == _loc6_ || _loc1_ == _loc3_ || _loc1_ == _loc7_ || fullArea)
            {
               if(mPathMap[_loc2_][_loc1_] != undefined && (mPathMap[_loc2_][_loc1_] != 0 || anyType))
               {
                  _loc5_.push(new flash.geom.Point(_loc1_,_loc2_));
               }
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc5_.length > 0)
      {
         if(getAllNodes)
         {
            return _loc5_;
         }
         return _loc5_[utils.Utils.getRandomNumber(0,_loc5_.length,Math.floor)];
      }
      trace("MapGrid :: getRandomNodeNearNode : ERROR No nodes available at distance : " + distance + " from " + targetNode);
      return null;
   }
   static function hideNode(x, y)
   {
      var _loc1_ = mGridMap[y][x];
      _loc1_.hide();
   }
   static function getMapPosition()
   {
      var _loc1_ = new flash.geom.Point(mScope._x,mScope._y);
      return _loc1_;
   }
   static function getNodeFromPosition(x, y)
   {
      var _loc1_;
      if(x != undefined && y != undefined)
      {
         _loc1_ = new flash.geom.Point(Math.floor(x / mNodeWidth),Math.floor(y / mNodeHeight));
         return _loc1_;
      }
   }
   static function getNodePosition(x, y)
   {
      var _loc1_ = new flash.geom.Point(x * mNodeWidth,y * mNodeHeight);
      return _loc1_;
   }
   static function findPathToNode(node1, node2)
   {
      var _loc1_ = _pathfinding.findPath(mPathMap,node1.x,node1.y,node2.x,node2.y);
      return _loc1_;
   }
   static function getCenterNode()
   {
      return getNodeFromPosition(- mScope._x + com.poptropica.models.PopModelConst.gameplayWidth * 0.5,- mScope._y + com.poptropica.models.PopModelConst.gameplayHeight * 0.5);
   }
   static function getCenterPosition()
   {
      return new flash.geom.Point(- mScope._x + com.poptropica.models.PopModelConst.gameplayWidth * 0.5,- mScope._y + com.poptropica.models.PopModelConst.gameplayHeight * 0.5);
   }
}
