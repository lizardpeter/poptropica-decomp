class Pathfinding
{
   static var HV_COST = 10;
   static var D_COST = 14;
   static var ALLOW_DIAGONAL = true;
   static var ALLOW_DIAGONAL_CORNERING = true;
   function Pathfinding()
   {
   }
   static function updateSettings(horzVertMoveCost, diagMoveCost, allowDiags, allowDiagCorners) /*: 5 1 4 3 2 */
   {
      trace("new pathfinding *********************************************** \n");
      trace("horzVertMoveCost : " + horzVertMoveCost);
      trace("diagMoveCost : " + diagMoveCost);
      trace("allowDiags : " + allowDiags);
      trace("allowDiagCorners : " + allowDiagCorners);
      trace("*************************************************************** ");
      Pathfinding.HV_COST = horzVertMoveCost;
      Pathfinding.D_COST = diagMoveCost;
      Pathfinding.ALLOW_DIAGONAL = allowDiags;
      Pathfinding.ALLOW_DIAGONAL_CORNERING = allowDiagCorners;
   }
   static function findPath(map, startX, startY, endX, endY) /*: 7 2 4 3 6 5 */
   {
      var _loc1_ = Pathfinding.findPathInternal(map, startY, startX, endY, endX);
      return _loc1_;
   }
   static function isOpen(y, x)
   {
      if(Pathfinding.mMapStatus[y][x] != undefined)
      {
         return Pathfinding.mMapStatus[y][x].open;
      }
      return false;
   }
   static function isClosed(y, x)
   {
      if(Pathfinding.mMapStatus[y][x] != undefined)
      {
         return Pathfinding.mMapStatus[y][x].closed;
      }
      return false;
   }
   static function nearerSquare()
   {
      var _loc4_ = 999999;
      var _loc5_ = 0;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc1_ = Pathfinding.mOpenList.length;
      while(_loc1_-- > 0)
      {
         _loc3_ = Pathfinding.mMapStatus[Pathfinding.mOpenList[_loc1_][0]][Pathfinding.mOpenList[_loc1_][1]];
         _loc2_ = _loc3_.heuristic + _loc3_.movementCost;
         if(_loc2_ <= _loc4_)
         {
            _loc4_ = _loc2_;
            _loc5_ = _loc1_;
         }
      }
      return _loc5_;
   }
   static function closeSquare(y, x)
   {
      var _loc2_ = Pathfinding.mOpenList.length;
      for(var _loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         if(Pathfinding.mOpenList[_loc1_][0] == y)
         {
            if(Pathfinding.mOpenList[_loc1_][1] == x)
            {
               Pathfinding.mOpenList.splice(_loc1_, 1);
               break;
            }
         }
      }
      Pathfinding.mMapStatus[y][x].open = false;
      Pathfinding.mMapStatus[y][x].closed = true;
   }
   static function openSquare(y, x, parent, movementCost, heuristic, replacing) /*: 9 1 2 7 8 3 6 */
   {
      if(!replacing)
      {
         Pathfinding.mOpenList.push([y, x]);
         Pathfinding.mMapStatus[y][x] = {heuristic: heuristic, open: true, closed: false};
      }
      Pathfinding.mMapStatus[y][x].parent = parent;
      Pathfinding.mMapStatus[y][x].movementCost = movementCost;
   }
   static function findPathInternal(map, startY, startX, endY, endX)
   {
      var _loc9_ = map.length;
      var _loc13_ = map[0].length;
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      Pathfinding.mMapStatus = new Array();
      for(var _loc8_ = 0; _loc8_ < _loc9_; _loc8_++)
      {
         Pathfinding.mMapStatus[_loc8_] = new Array();
      }
      Pathfinding.mOpenList = new Array();
      Pathfinding.openSquare(startY, startX, undefined, 0, 0, false);
      while(Pathfinding.mOpenList.length > 0 && !Pathfinding.isClosed(endY, endX))
      {
         _loc12_ = Pathfinding.nearerSquare();
         _loc4_ = Number(Pathfinding.mOpenList[_loc12_][0]);
         _loc3_ = Number(Pathfinding.mOpenList[_loc12_][1]);
         Pathfinding.closeSquare(_loc4_, _loc3_);
         for(_loc2_ = _loc4_ - 1; _loc2_ < _loc4_ + 2; _loc2_++)
         {
            for(_loc1_ = _loc3_ - 1; _loc1_ < _loc3_ + 2; _loc1_++)
            {
               if(_loc2_ >= 0 && _loc2_ < _loc9_ && _loc1_ >= 0 && _loc1_ < _loc13_ && !(_loc2_ == _loc4_ && _loc1_ == _loc3_) && (Pathfinding.ALLOW_DIAGONAL || _loc2_ == _loc4_ || _loc1_ == _loc3_) && (Pathfinding.ALLOW_DIAGONAL_CORNERING || _loc2_ == _loc4_ || _loc1_ == _loc3_ || map[_loc2_][_loc3_] != 0 && map[_loc4_][_loc1_]))
               {
                  if(map[_loc2_][_loc1_] != 0)
                  {
                     if(!Pathfinding.isClosed(_loc2_, _loc1_))
                     {
                        _loc5_ = Pathfinding.mMapStatus[_loc4_][_loc3_].movementCost + (_loc2_ == _loc4_ || _loc1_ == _loc3_ ? Pathfinding.HV_COST : Pathfinding.D_COST) * map[_loc2_][_loc1_];
                        if(Pathfinding.isOpen(_loc2_, _loc1_))
                        {
                           if(_loc5_ < Pathfinding.mMapStatus[_loc2_][_loc1_].movementCost)
                           {
                              Pathfinding.openSquare(_loc2_, _loc1_, [_loc4_, _loc3_], _loc5_, undefined, true);
                           }
                        }
                        else
                        {
                           _loc7_ = (Math.abs(_loc2_ - endY) + Math.abs(_loc1_ - endX)) * 10;
                           Pathfinding.openSquare(_loc2_, _loc1_, [_loc4_, _loc3_], _loc5_, _loc7_, false);
                        }
                     }
                     else
                     {
                     }
                  }
                  else
                  {
                  }
               }
            }
         }
      }
      var _loc19_ = Pathfinding.isClosed(endY, endX);
      if(_loc19_)
      {
         _loc16_ = new Array();
         _loc4_ = endY;
         for(_loc3_ = endX; _loc4_ != startY || _loc3_ != startX; _loc3_ = _loc15_)
         {
            _loc16_.push([_loc4_, _loc3_]);
            _loc14_ = Pathfinding.mMapStatus[_loc4_][_loc3_].parent[0];
            _loc15_ = Pathfinding.mMapStatus[_loc4_][_loc3_].parent[1];
            _loc4_ = _loc14_;
         }
         _loc16_.push([startY, startX]);
         _loc16_.reverse();
         return _loc16_;
      }
      else
      {
         return null;
      }
   }
}
