class Pathfinding
{
   var _mapStatus;
   var _openList;
   var HV_COST = 10;
   var D_COST = 14;
   var ALLOW_DIAGONAL = true;
   var ALLOW_DIAGONAL_CORNERING = true;
   function Pathfinding(horzVertMoveCost, diagMoveCost, allowDiags, allowDiagCorners)
   {
      trace("new pathfinding *********************************************** \n");
      trace("horzVertMoveCost : " + horzVertMoveCost);
      trace("diagMoveCost : " + diagMoveCost);
      trace("allowDiags : " + allowDiags);
      trace("allowDiagCorners : " + allowDiagCorners);
      trace("*************************************************************** ");
      if(horzVertMoveCost != undefined)
      {
         this.HV_COST = horzVertMoveCost;
      }
      if(diagMoveCost != undefined)
      {
         this.D_COST = diagMoveCost;
      }
      if(allowDiags != undefined)
      {
         this.ALLOW_DIAGONAL = allowDiags;
      }
      if(allowDiagCorners != undefined)
      {
         this.ALLOW_DIAGONAL_CORNERING = allowDiagCorners;
      }
   }
   function findPath(map, startX, startY, endX, endY)
   {
      var _loc2_ = this.findPathInternal(map,startY,startX,endY,endX);
      return _loc2_;
   }
   function isOpen(y, x)
   {
      if(this._mapStatus[y][x] != undefined)
      {
         return this._mapStatus[y][x].open;
      }
      return false;
   }
   function isClosed(y, x)
   {
      if(this._mapStatus[y][x] != undefined)
      {
         return this._mapStatus[y][x].closed;
      }
      return false;
   }
   function nearerSquare()
   {
      var _loc5_ = 999999;
      var _loc6_ = 0;
      var _loc3_;
      var _loc4_;
      var _loc2_ = this._openList.length;
      while(_loc2_-- > 0)
      {
         _loc4_ = this._mapStatus[this._openList[_loc2_][0]][this._openList[_loc2_][1]];
         _loc3_ = _loc4_.heuristic + _loc4_.movementCost;
         if(_loc3_ <= _loc5_)
         {
            _loc5_ = _loc3_;
            _loc6_ = _loc2_;
         }
      }
      return _loc6_;
   }
   function closeSquare(y, x)
   {
      var _loc3_ = this._openList.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this._openList[_loc2_][0] == y)
         {
            if(this._openList[_loc2_][1] == x)
            {
               this._openList.splice(_loc2_,1);
               break;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      this._mapStatus[y][x].open = false;
      this._mapStatus[y][x].closed = true;
   }
   function openSquare(y, x, parent, movementCost, heuristic, replacing)
   {
      if(!replacing)
      {
         this._openList.push([y,x]);
         this._mapStatus[y][x] = {heuristic:heuristic,open:true,closed:false};
      }
      this._mapStatus[y][x].parent = parent;
      this._mapStatus[y][x].movementCost = movementCost;
   }
   function findPathInternal(map, startY, startX, endY, endX)
   {
      var _loc10_ = map.length;
      var _loc14_ = map[0].length;
      var _loc5_;
      var _loc4_;
      this._mapStatus = new Array();
      var _loc9_ = 0;
      while(_loc9_ < _loc10_)
      {
         this._mapStatus[_loc9_] = new Array();
         _loc9_ = _loc9_ + 1;
      }
      this._openList = new Array();
      this.openSquare(startY,startX,undefined,0,0,false);
      var _loc13_;
      var _loc3_;
      var _loc2_;
      var _loc6_;
      var _loc8_;
      while(this._openList.length > 0 && !this.isClosed(endY,endX))
      {
         _loc13_ = this.nearerSquare();
         _loc5_ = Number(this._openList[_loc13_][0]);
         _loc4_ = Number(this._openList[_loc13_][1]);
         this.closeSquare(_loc5_,_loc4_);
         _loc3_ = _loc5_ - 1;
         while(_loc3_ < _loc5_ + 2)
         {
            _loc2_ = _loc4_ - 1;
            while(_loc2_ < _loc4_ + 2)
            {
               if(_loc3_ >= 0 && _loc3_ < _loc10_ && _loc2_ >= 0 && _loc2_ < _loc14_ && !(_loc3_ == _loc5_ && _loc2_ == _loc4_) && (this.ALLOW_DIAGONAL || _loc3_ == _loc5_ || _loc2_ == _loc4_) && (this.ALLOW_DIAGONAL_CORNERING || _loc3_ == _loc5_ || _loc2_ == _loc4_ || map[_loc3_][_loc4_] != 0 && map[_loc5_][_loc2_]))
               {
                  if(map[_loc3_][_loc2_] != 0)
                  {
                     if(!this.isClosed(_loc3_,_loc2_))
                     {
                        _loc6_ = this._mapStatus[_loc5_][_loc4_].movementCost + (!(_loc3_ == _loc5_ || _loc2_ == _loc4_) ? this.D_COST : this.HV_COST) * map[_loc3_][_loc2_];
                        if(this.isOpen(_loc3_,_loc2_))
                        {
                           if(_loc6_ < this._mapStatus[_loc3_][_loc2_].movementCost)
                           {
                              this.openSquare(_loc3_,_loc2_,[_loc5_,_loc4_],_loc6_,undefined,true);
                           }
                        }
                        else
                        {
                           _loc8_ = (Math.abs(_loc3_ - endY) + Math.abs(_loc2_ - endX)) * 10;
                           this.openSquare(_loc3_,_loc2_,[_loc5_,_loc4_],_loc6_,_loc8_,false);
                        }
                     }
                  }
               }
               _loc2_ = _loc2_ + 1;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      var _loc20_ = this.isClosed(endY,endX);
      var _loc17_;
      var _loc15_;
      var _loc16_;
      if(_loc20_)
      {
         _loc17_ = new Array();
         _loc5_ = endY;
         _loc4_ = endX;
         while(_loc5_ != startY || _loc4_ != startX)
         {
            _loc17_.push([_loc5_,_loc4_]);
            _loc15_ = this._mapStatus[_loc5_][_loc4_].parent[0];
            _loc16_ = this._mapStatus[_loc5_][_loc4_].parent[1];
            _loc5_ = _loc15_;
            _loc4_ = _loc16_;
         }
         _loc17_.push([startY,startX]);
         _loc17_.reverse();
         return _loc17_;
      }
      return null;
   }
}
