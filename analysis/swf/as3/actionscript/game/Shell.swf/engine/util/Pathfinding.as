package engine.util
{
   public class Pathfinding
   {
      
      private var _linearMovementCost:Number = 10;
      
      private var _diagonalMovementCost:Number = 14;
      
      private var _allowDiagonalMovment:Boolean = true;
      
      private var _allowDiagonalCornering:Boolean = true;
      
      private var _mapStatus:Array;
      
      private var _openList:Array;
      
      public function Pathfinding(param1:Number = 10, param2:Number = 14, param3:Boolean = true, param4:Boolean = true)
      {
         super();
         _linearMovementCost = param1;
         _diagonalMovementCost = param2;
         _allowDiagonalMovment = param3;
         _allowDiagonalCornering = param4;
      }
      
      public function findPathInternal(param1:Array, param2:Number, param3:Number, param4:Number, param5:Number) : Array
      {
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc6_:Array = null;
         var _loc12_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc18_:Number = param1.length;
         var _loc7_:Number = Number(param1[0].length);
         _mapStatus = [];
         _loc15_ = 0;
         while(_loc15_ < _loc18_)
         {
            _mapStatus[_loc15_] = [];
            _loc15_++;
         }
         _openList = [];
         openSquare(param2,param3,undefined,0,0,false);
         while(_openList.length > 0 && !isClosed(param4,param5))
         {
            _loc9_ = nearerSquare();
            _loc16_ = Number(_openList[_loc9_][0]);
            _loc17_ = Number(_openList[_loc9_][1]);
            closeSquare(_loc16_,_loc17_);
            _loc11_ = _loc16_ - 1;
            while(_loc11_ < _loc16_ + 2)
            {
               _loc13_ = _loc17_ - 1;
               while(_loc13_ < _loc17_ + 2)
               {
                  if(_loc11_ >= 0 && _loc11_ < _loc18_ && _loc13_ >= 0 && _loc13_ < _loc7_ && !(_loc11_ == _loc16_ && _loc13_ == _loc17_) && (_allowDiagonalMovment || _loc11_ == _loc16_ || _loc13_ == _loc17_) && (_allowDiagonalCornering || _loc11_ == _loc16_ || _loc13_ == _loc17_ || param1[_loc11_][_loc17_] != 0 && param1[_loc16_][_loc13_]))
                  {
                     if(param1[_loc11_][_loc13_] != 0)
                     {
                        if(!isClosed(_loc11_,_loc13_))
                        {
                           _loc8_ = _mapStatus[_loc16_][_loc17_].movementCost + (_loc11_ == _loc16_ || _loc13_ == _loc17_ ? _linearMovementCost : _diagonalMovementCost) * param1[_loc11_][_loc13_];
                           if(isOpen(_loc11_,_loc13_))
                           {
                              if(_loc8_ < _mapStatus[_loc11_][_loc13_].movementCost)
                              {
                                 openSquare(_loc11_,_loc13_,[_loc16_,_loc17_],_loc8_,undefined,true);
                              }
                           }
                           else
                           {
                              _loc10_ = (Math.abs(_loc11_ - param4) + Math.abs(_loc13_ - param5)) * 10;
                              openSquare(_loc11_,_loc13_,[_loc16_,_loc17_],_loc8_,_loc10_,false);
                           }
                        }
                     }
                  }
                  _loc13_++;
               }
               _loc11_++;
            }
         }
         var _loc19_:Boolean = isClosed(param4,param5);
         if(_loc19_)
         {
            _loc6_ = [];
            _loc16_ = param4;
            _loc17_ = param5;
            while(_loc16_ != param2 || _loc17_ != param3)
            {
               _loc6_.push([_loc16_,_loc17_]);
               _loc12_ = Number(_mapStatus[_loc16_][_loc17_].parent[0]);
               _loc14_ = Number(_mapStatus[_loc16_][_loc17_].parent[1]);
               _loc16_ = _loc12_;
               _loc17_ = _loc14_;
            }
            _loc6_.push([param2,param3]);
            return _loc6_;
         }
         return null;
      }
      
      private function isOpen(param1:Number, param2:Number) : Boolean
      {
         if(_mapStatus[param1][param2] != undefined)
         {
            return _mapStatus[param1][param2].open;
         }
         return false;
      }
      
      private function isClosed(param1:Number, param2:Number) : Boolean
      {
         if(_mapStatus[param1][param2] != undefined)
         {
            return _mapStatus[param1][param2].closed;
         }
         return false;
      }
      
      private function nearerSquare() : Number
      {
         var _loc5_:Number = 999999;
         var _loc1_:Number = 0;
         var _loc4_:Number = undefined;
         var _loc2_:Object = undefined;
         var _loc3_:Number = _openList.length;
         while(_loc3_-- > 0)
         {
            _loc2_ = _mapStatus[_openList[_loc3_][0]][_openList[_loc3_][1]];
            _loc4_ = _loc2_.heuristic + _loc2_.movementCost;
            if(_loc4_ <= _loc5_)
            {
               _loc5_ = _loc4_;
               _loc1_ = _loc3_;
            }
         }
         return _loc1_;
      }
      
      private function closeSquare(param1:Number, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = _openList.length;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            if(_openList[_loc4_][0] == param1)
            {
               if(_openList[_loc4_][1] == param2)
               {
                  _openList.splice(_loc4_,1);
                  break;
               }
            }
            _loc4_++;
         }
         _mapStatus[param1][param2].open = false;
         _mapStatus[param1][param2].closed = true;
      }
      
      private function openSquare(param1:Number, param2:Number, param3:Array, param4:Number, param5:Number, param6:Boolean) : void
      {
         if(!param6)
         {
            _openList.push([param1,param2]);
            _mapStatus[param1][param2] = {
               "heuristic":param5,
               "open":true,
               "closed":false
            };
         }
         _mapStatus[param1][param2].parent = param3;
         _mapStatus[param1][param2].movementCost = param4;
      }
   }
}

