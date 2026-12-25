class Pathfinding
{
   static var mMapStatus;
   static var mOpenList;
   static var HV_COST = 10;
   static var D_COST = 14;
   static var ALLOW_DIAGONAL = true;
   static var ALLOW_DIAGONAL_CORNERING = true;
   function Pathfinding()
   {
   }
   static function updateSettings(horzVertMoveCost, diagMoveCost, allowDiags, allowDiagCorners)
   {
      trace("new pathfinding *********************************************** \n");
      trace("horzVertMoveCost : " + horzVertMoveCost);
      trace("diagMoveCost : " + diagMoveCost);
      trace("allowDiags : " + allowDiags);
      trace("allowDiagCorners : " + allowDiagCorners);
      trace("*************************************************************** ");
      HV_COST = horzVertMoveCost;
      D_COST = diagMoveCost;
      ALLOW_DIAGONAL = allowDiags;
      ALLOW_DIAGONAL_CORNERING = allowDiagCorners;
   }
   static function findPath(map, startX, startY, endX, endY)
   {
      var _loc1_ = findPathInternal(map,startY,startX,endY,endX);
      return _loc1_;
   }
   static function isOpen(y, x)
   {
      if(mMapStatus[y][x] != undefined)
      {
         return mMapStatus[y][x].open;
      }
      return false;
   }
   static function isClosed(y, x)
   {
      if(mMapStatus[y][x] != undefined)
      {
         return mMapStatus[y][x].closed;
      }
      return false;
   }
   static function nearerSquare()
   {
      var _loc4_ = 999999;
      var _loc5_ = 0;
      var _loc2_;
      var _loc3_;
      var _loc1_ = mOpenList.length;
      while(_loc1_-- > 0)
      {
         _loc3_ = mMapStatus[mOpenList[_loc1_][0]][mOpenList[_loc1_][1]];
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
      var _loc2_ = mOpenList.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc2_)
      {
         if(mOpenList[_loc1_][0] == y)
         {
            if(mOpenList[_loc1_][1] == x)
            {
               mOpenList.splice(_loc1_,1);
               break;
            }
         }
         _loc1_ = _loc1_ + 1;
      }
      mMapStatus[y][x].open = false;
      mMapStatus[y][x].closed = true;
   }
   static function openSquare(y, x, parent, movementCost, heuristic, replacing)
   {
      if(!replacing)
      {
         mOpenList.push([y,x]);
         mMapStatus[y][x] = {heuristic:heuristic,open:true,closed:false};
      }
      mMapStatus[y][x].parent = parent;
      mMapStatus[y][x].movementCost = movementCost;
   }
   static function findPathInternal(map, startY, startX, endY, endX)
   {
      var _loc9_ = map.length;
      var _loc13_ = map[0].length;
      var _loc4_;
      var _loc3_;
      mMapStatus = new Array();
      var _loc8_ = 0;
      while(_loc8_ < _loc9_)
      {
         mMapStatus[_loc8_] = new Array();
         _loc8_ = _loc8_ + 1;
      }
      mOpenList = new Array();
      openSquare(startY,startX,undefined,0,0,false);
      var _loc12_;
      var _loc2_;
      var _loc1_;
      var _loc5_;
      var _loc7_;
      while(mOpenList.length > 0 && !isClosed(endY,endX))
      {
         _loc12_ = nearerSquare();
         _loc4_ = Number(mOpenList[_loc12_][0]);
         _loc3_ = Number(mOpenList[_loc12_][1]);
         closeSquare(_loc4_,_loc3_);
         _loc2_ = _loc4_ - 1;
         while(_loc2_ < _loc4_ + 2)
         {
            _loc1_ = _loc3_ - 1;
            while(_loc1_ < _loc3_ + 2)
            {
               if(_loc2_ >= 0 && _loc2_ < _loc9_ && _loc1_ >= 0 && _loc1_ < _loc13_ && !(_loc2_ == _loc4_ && _loc1_ == _loc3_) && (ALLOW_DIAGONAL || _loc2_ == _loc4_ || _loc1_ == _loc3_) && (ALLOW_DIAGONAL_CORNERING || _loc2_ == _loc4_ || _loc1_ == _loc3_ || map[_loc2_][_loc3_] != 0 && map[_loc4_][_loc1_]))
               {
                  if(map[_loc2_][_loc1_] != 0)
                  {
                     if(!isClosed(_loc2_,_loc1_))
                     {
                        _loc5_ = mMapStatus[_loc4_][_loc3_].movementCost + (!(_loc2_ == _loc4_ || _loc1_ == _loc3_) ? D_COST : HV_COST) * map[_loc2_][_loc1_];
                        if(isOpen(_loc2_,_loc1_))
                        {
                           if(_loc5_ < mMapStatus[_loc2_][_loc1_].movementCost)
                           {
                              openSquare(_loc2_,_loc1_,[_loc4_,_loc3_],_loc5_,undefined,true);
                           }
                        }
                        else
                        {
                           _loc7_ = (Math.abs(_loc2_ - endY) + Math.abs(_loc1_ - endX)) * 10;
                           openSquare(_loc2_,_loc1_,[_loc4_,_loc3_],_loc5_,_loc7_,false);
                        }
                     }
                  }
               }
               _loc1_ = _loc1_ + 1;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      var _loc19_ = isClosed(endY,endX);
      var _loc16_;
      var _loc14_;
      var _loc15_;
      if(_loc19_)
      {
         _loc16_ = new Array();
         _loc4_ = endY;
         _loc3_ = endX;
         while(_loc4_ != startY || _loc3_ != startX)
         {
            _loc16_.push([_loc4_,_loc3_]);
            _loc14_ = mMapStatus[_loc4_][_loc3_].parent[0];
            _loc15_ = mMapStatus[_loc4_][_loc3_].parent[1];
            _loc4_ = _loc14_;
            _loc3_ = _loc15_;
         }
         _loc16_.push([startY,startX]);
         _loc16_.reverse();
         return _loc16_;
      }
      return null;
   }
}
