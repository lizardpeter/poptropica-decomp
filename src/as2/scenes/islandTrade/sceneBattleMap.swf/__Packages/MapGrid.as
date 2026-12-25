class MapGrid
{
   static var DEBUG_MODE = false;
   static var DRAW_DISTANCE_X = 5;
   static var DRAW_DISTANCE_Y = 4;
   function MapGrid()
   {
   }
   static function init(scope)
   {
      trace("MapGrid :: new MapGrid at : " + scope);
      MapGrid.mScope = scope;
      MapGrid._pathfinding = new Pathfinding(10, 14, false, false);
   }
   static function createMap(mapWidth, mapHeight, gridWidth, gridHeight)
   {
      MapGrid.mGridMap = new Array();
      MapGrid.mPathMap = new Array();
      MapGrid.mVisibleNodes = new Array();
      MapGrid.mMapWidth = mapWidth;
      MapGrid.mMapHeight = mapHeight;
      MapGrid.mGridWidth = gridWidth;
      MapGrid.mGridHeight = gridHeight;
      MapGrid.mNodeWidth = MapGrid.mMapWidth / gridWidth;
      MapGrid.mNodeHeight = MapGrid.mMapHeight / gridHeight;
      if(MapGrid.DEBUG_MODE)
      {
         MapGrid.mDebugContainer = MapGrid.mScope.createEmptyMovieClip("debugLayer", MapGrid.mScope.getNextHighestDepth());
      }
      for(var _loc1_ = 0; _loc1_ < MapGrid.mGridHeight; _loc1_++)
      {
         MapGrid.mGridMap[_loc1_] = new Array();
         MapGrid.mPathMap[_loc1_] = new Array();
         for(_loc2_ = 0; _loc2_ < MapGrid.mGridWidth; _loc2_++)
         {
            MapGrid.mGridMap[_loc1_].push(1);
            MapGrid.mPathMap[_loc1_].push(1);
            if(MapGrid.DEBUG_MODE)
            {
               _loc3_ = new mapElement.Debug(MapGrid.mDebugContainer, new flash.geom.Point(_loc2_, _loc1_));
               MapGrid.updateNode(_loc3_, false);
            }
         }
      }
   }
   static function tracePathMap(grid)
   {
      var _loc2_ = MapGrid.mPathMap;
      if(grid)
      {
         _loc2_ = MapGrid.mGridMap;
      }
      trace("MapGrid :: tracePathMap : " + grid + "*************************************");
      for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         trace(_loc2_[_loc1_]);
      }
      trace("*************************************************************");
   }
   static function displayNodesInRange(nodePosition)
   {
      if(nodePosition.x == undefined || nodePosition.y == undefined)
      {
         trace("MapGrid :: Can't update display for nodePosition : " + nodePosition);
         return;
      }
      MapGrid.hideNodesOutOfRange(nodePosition);
      var _loc11_ = nodePosition.x - MapGrid.DRAW_DISTANCE_X;
      var _loc10_ = nodePosition.y - MapGrid.DRAW_DISTANCE_Y;
      var _loc9_ = nodePosition.x + MapGrid.DRAW_DISTANCE_X;
      var _loc8_ = nodePosition.y + MapGrid.DRAW_DISTANCE_Y;
      if(_loc11_ < 0)
      {
         _loc11_ = 0;
      }
      if(_loc10_ < 0)
      {
         _loc10_ = 0;
      }
      if(_loc9_ > MapGrid.mGridWidth - 1)
      {
         _loc9_ = MapGrid.mGridWidth - 1;
      }
      if(_loc8_ > MapGrid.mGridHeight - 1)
      {
         _loc8_ = MapGrid.mGridHeight - 1;
      }
      var _loc4_ = new flash.geom.Point(_loc11_, _loc10_);
      var _loc12_ = new flash.geom.Point(_loc9_, _loc8_);
      var _loc5_ = _loc12_.x - _loc4_.x;
      var _loc7_ = _loc12_.y - _loc4_.y;
      var _loc2_ = undefined;
      for(var _loc3_ = _loc4_.y; _loc3_ <= _loc4_.y + _loc7_; _loc3_++)
      {
         for(_loc1_ = _loc4_.x; _loc1_ <= _loc4_.x + _loc5_; _loc1_++)
         {
            if(MapGrid.mGridMap[_loc3_][_loc1_] != 1)
            {
               _loc2_ = MapGrid.mGridMap[_loc3_][_loc1_];
               if(!_loc2_.isVisible())
               {
                  _loc2_.display();
                  MapGrid.mVisibleNodes.push(_loc2_);
               }
            }
         }
      }
   }
   static function hideVisibleNodes()
   {
      for(var _loc1_ = 0; _loc1_ < MapGrid.mVisibleNodes.length; _loc1_++)
      {
         MapGrid.mVisibleNodes[_loc1_].hide();
      }
      MapGrid.mVisibleNodes = new Array();
   }
   static function getNodeWidth()
   {
      return MapGrid.mNodeWidth;
   }
   static function getNodeHeight()
   {
      return MapGrid.mNodeHeight;
   }
   static function getGridWidth()
   {
      return MapGrid.mGridWidth;
   }
   static function getGridHeight()
   {
      return MapGrid.mGridHeight;
   }
   static function hideNodesOutOfRange(nodePosition)
   {
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      var _loc9_ = MapGrid.mVisibleNodes.length;
      for(var _loc1_ = 0; _loc1_ < MapGrid.mVisibleNodes.length; _loc1_++)
      {
         _loc3_ = MapGrid.mVisibleNodes[_loc1_];
         if(_loc3_.isVisible())
         {
            _loc2_ = _loc3_.getGridPosition();
            _loc8_ = _loc3_.getDimensions();
            _loc6_ = new flash.geom.Point(Math.ceil(_loc8_.width / MapGrid.mNodeWidth), Math.ceil(_loc8_.height / MapGrid.mNodeHeight));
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
            if(_loc5_ > MapGrid.mGridWidth - 1)
            {
               _loc5_ = MapGrid.mGridWidth - 1;
            }
            if(_loc4_ > MapGrid.mGridHeight - 1)
            {
               _loc4_ = MapGrid.mGridHeight - 1;
            }
            if(_loc2_.x >= nodePosition.x + MapGrid.DRAW_DISTANCE_X || _loc2_.x + _loc5_ <= nodePosition.x - MapGrid.DRAW_DISTANCE_X || _loc2_.y >= nodePosition.y + MapGrid.DRAW_DISTANCE_Y || _loc2_.y + _loc4_ <= nodePosition.y - MapGrid.DRAW_DISTANCE_Y)
            {
               MapGrid.mVisibleNodes.splice(_loc1_, 1);
               _loc1_--;
               _loc3_.hide();
            }
         }
      }
   }
   static function updateNode(element, display)
   {
      var _loc2_ = element.getGridPosition();
      var _loc6_ = element.getDimensions();
      var _loc5_ = new flash.geom.Point(Math.ceil(_loc6_.width / MapGrid.mNodeWidth), Math.ceil(_loc6_.height / MapGrid.mNodeHeight));
      if(_loc5_.x > 1 || _loc5_.y > 1)
      {
         for(_loc3_ = 0; _loc3_ < _loc5_.y; _loc3_++)
         {
            for(_loc1_ = 0; _loc1_ < _loc5_.x; _loc1_++)
            {
               if(_loc2_.x + _loc1_ < MapGrid.mGridWidth && _loc2_.y + _loc3_ < MapGrid.mGridHeight)
               {
                  MapGrid.mGridMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = element;
                  MapGrid.mPathMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = element.getPathCost();
               }
            }
         }
      }
      else
      {
         MapGrid.mGridMap[_loc2_.y][_loc2_.x] = element;
         MapGrid.mPathMap[_loc2_.y][_loc2_.x] = element.getPathCost();
      }
      if(display)
      {
         MapGrid.displayNode(_loc2_.x, _loc2_.y);
      }
   }
   static function getNodeData(nodePosition)
   {
      var _loc1_ = new Object();
      _loc1_.element = MapGrid.mGridMap[nodePosition.y][nodePosition.x];
      _loc1_.path = MapGrid.mPathMap[nodePosition.y][nodePosition.x];
      return _loc1_;
   }
   static function clearNodeAtPosition(position)
   {
      MapGrid.clearNode(MapGrid.mGridMap[position.y][position.x], position);
   }
   static function clearNode(element, position)
   {
      var _loc2_ = element.getGridPosition();
      if(position)
      {
         _loc2_ = position.clone();
      }
      var _loc5_ = element.getDimensions();
      var _loc4_ = new flash.geom.Point(Math.ceil(_loc5_.width / MapGrid.mNodeWidth), Math.ceil(_loc5_.height / MapGrid.mNodeHeight));
      if(_loc4_.x > 1 || _loc4_.y > 1)
      {
         for(_loc3_ = 0; _loc3_ < _loc4_.y; _loc3_++)
         {
            for(_loc1_ = 0; _loc1_ < _loc4_.x; _loc1_++)
            {
               if(_loc2_.x + _loc1_ < MapGrid.mGridWidth && _loc2_.y + _loc3_ < MapGrid.mGridHeight)
               {
                  MapGrid.mGridMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = 1;
                  MapGrid.mPathMap[_loc2_.y + _loc3_][_loc2_.x + _loc1_] = 1;
               }
            }
         }
      }
      else
      {
         MapGrid.mGridMap[_loc2_.y][_loc2_.x] = 1;
         MapGrid.mPathMap[_loc2_.y][_loc2_.x] = 1;
      }
   }
   static function displayNode(x, y) /*: 4 3 2 */
   {
      var _loc1_ = MapGrid.mGridMap[y][x];
      _loc1_.display(MapGrid.mScope);
   }
   static function generateRandomField(scope, elementTypes, min, max, density) /*: 16 13 10 7 15 11 */
   {
      var _loc12_ = max.x - min.x;
      var _loc14_ = max.y - min.y;
      var _loc6_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc4_ = undefined;
      for(var _loc2_ = min.y; _loc2_ <= min.y + _loc14_; _loc2_++)
      {
         for(_loc1_ = min.x; _loc1_ <= min.x + _loc12_; _loc1_++)
         {
            if(MapGrid.mPathMap[_loc2_][_loc1_] == 1 && MapGrid.mPathMap[_loc2_ - 1][_loc1_ - 1] == 1 && MapGrid.mPathMap[_loc2_][_loc1_ - 1] == 1 && MapGrid.mPathMap[_loc2_ + 1][_loc1_ - 1] == 1 && MapGrid.mPathMap[_loc2_ - 1][_loc1_] == 1 && MapGrid.mPathMap[_loc2_ + 1][_loc1_] == 1 && MapGrid.mPathMap[_loc2_ - 1][_loc1_ + 1] == 1 && MapGrid.mPathMap[_loc2_][_loc1_ + 1] == 1 && MapGrid.mPathMap[_loc2_ + 1][_loc1_ + 1] == 1)
            {
               _loc5_ = elementTypes[utils.Utils.getRandomNumber(0, elementTypes.length, Math.floor)];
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
               if(utils.Utils.getRandomNumber(1, density, Math.round) == 1)
               {
                  if(_loc3_ == "rocks")
                  {
                     _loc3_ = "rocks" + utils.Utils.getRandomNumber(0, 5, Math.floor);
                     _loc6_ = new mapElement.Rocks(_loc4_, new flash.geom.Point(_loc1_, _loc2_), _loc3_);
                  }
                  else if(_loc3_ == "booty")
                  {
                     _loc8_ = 1;
                     _loc9_ = 1;
                     _loc6_ = new mapElement.Booty(_loc4_, new flash.geom.Point(_loc1_, _loc2_), "BattleMap/assets/salvage.swf", _loc8_, _loc9_);
                  }
                  else if(_loc3_ == "whirlpool")
                  {
                     _loc6_ = new mapElement.Whirlpool(_loc4_, new flash.geom.Point(_loc1_, _loc2_), _loc3_);
                  }
                  else if(_loc3_ == "storm")
                  {
                     _loc6_ = new mapElement.Storm(_loc4_, new flash.geom.Point(_loc1_, _loc2_), _loc3_);
                  }
                  MapGrid.mRandomFieldElements.push(_loc6_);
               }
            }
         }
      }
   }
   static function clearRandomField()
   {
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < MapGrid.mRandomFieldElements.length; _loc1_++)
      {
         _loc2_ = MapGrid.mRandomFieldElements[_loc1_];
         MapGrid.clearNode(_loc2_);
         _loc2_.destroy();
      }
   }
   static function getClosestNodeWithinRange(targetNode, distance)
   {
      var _loc5_ = MapGrid.getNodesNearNode(targetNode, distance);
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      var _loc7_ = undefined;
      for(var _loc1_ = 0; _loc1_ < _loc5_.length; _loc1_++)
      {
         _loc2_ = _loc5_[_loc1_];
         if(!targetNode.equals(_loc2_))
         {
            distance = Math.abs(flash.geom.Point.distance(targetNode, _loc2_));
            if(distance < _loc4_ || _loc4_ == undefined)
            {
               _loc4_ = distance;
               _loc7_ = _loc2_;
            }
         }
      }
      return _loc7_;
   }
   static function getClosestNodeAtDistance(targetNode, distance)
   {
      var _loc5_ = MapGrid.getRandomNodeNearNode(targetNode, distance, true);
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      var _loc6_ = undefined;
      for(var _loc1_ = 0; _loc1_ < _loc5_.length; _loc1_++)
      {
         _loc2_ = _loc5_[_loc1_];
         distance = Math.abs(flash.geom.Point.distance(targetNode, _loc2_));
         if(distance < _loc4_ || _loc4_ == undefined)
         {
            _loc4_ = distance;
            _loc6_ = _loc2_;
         }
      }
      return _loc6_;
   }
   static function getNodesNearNode(targetNode, distance) /*: 3 2 1 */
   {
      return MapGrid.getRandomNodeNearNode(targetNode, distance, true, false, true);
   }
   static function getRandomNodeNearNode(targetNode, distance, getAllNodes, anyType, fullArea) /*: 15 12 13 14 9 10 */
   {
      if(targetNode == undefined || targetNode.x == undefined || targetNode.y == undefined)
      {
         trace("MapGrid :: ERROR! Undefined target node!");
         return new flash.geom.Point(0, 0);
      }
      var _loc3_ = targetNode.x - distance;
      var _loc7_ = targetNode.x + distance;
      var _loc4_ = targetNode.y - distance;
      var _loc6_ = targetNode.y + distance;
      var _loc8_ = _loc7_ - _loc3_;
      var _loc11_ = _loc6_ - _loc4_;
      var _loc5_ = new Array();
      for(var _loc2_ = _loc4_; _loc2_ <= _loc4_ + _loc11_; _loc2_++)
      {
         for(_loc1_ = _loc3_; _loc1_ <= _loc3_ + _loc8_; _loc1_++)
         {
            if(_loc2_ == _loc4_ || _loc2_ == _loc6_ || _loc1_ == _loc3_ || _loc1_ == _loc7_ || fullArea)
            {
               if(MapGrid.mPathMap[_loc2_][_loc1_] != undefined && (MapGrid.mPathMap[_loc2_][_loc1_] != 0 || anyType))
               {
                  _loc5_.push(new flash.geom.Point(_loc1_, _loc2_));
               }
            }
         }
      }
      if(_loc5_.length > 0)
      {
         if(getAllNodes)
         {
            return _loc5_;
         }
         else
         {
            return _loc5_[utils.Utils.getRandomNumber(0, _loc5_.length, Math.floor)];
         }
      }
      else
      {
         trace("MapGrid :: getRandomNodeNearNode : ERROR No nodes available at distance : " + distance + " from " + targetNode);
         return null;
      }
   }
   static function hideNode(x, y) /*: 4 3 2 */
   {
      var _loc1_ = MapGrid.mGridMap[y][x];
      _loc1_.hide();
   }
   static function getMapPosition()
   {
      var _loc1_ = new flash.geom.Point(MapGrid.mScope._x, MapGrid.mScope._y);
      return _loc1_;
   }
   static function getNodeFromPosition(x, y) /*: 4 3 2 */
   {
      if(x != undefined && y != undefined)
      {
         _loc1_ = new flash.geom.Point(Math.floor(x / MapGrid.mNodeWidth), Math.floor(y / MapGrid.mNodeHeight));
         return _loc1_;
      }
   }
   static function getNodePosition(x, y) /*: 4 3 2 */
   {
      var _loc1_ = new flash.geom.Point(x * MapGrid.mNodeWidth, y * MapGrid.mNodeHeight);
      return _loc1_;
   }
   static function findPathToNode(node1, node2) /*: 4 3 2 */
   {
      var _loc1_ = MapGrid._pathfinding.findPath(MapGrid.mPathMap, node1.x, node1.y, node2.x, node2.y);
      return _loc1_;
   }
   static function getCenterNode()
   {
      return MapGrid.getNodeFromPosition(-MapGrid.mScope._x + com.poptropica.models.PopModelConst.__get__gameplayWidth() * 0.5, -MapGrid.mScope._y + com.poptropica.models.PopModelConst.__get__gameplayHeight() * 0.5);
   }
   static function getCenterPosition()
   {
      return new flash.geom.Point(-MapGrid.mScope._x + com.poptropica.models.PopModelConst.__get__gameplayWidth() * 0.5, -MapGrid.mScope._y + com.poptropica.models.PopModelConst.__get__gameplayHeight() * 0.5);
   }
}
