class Board extends MovieClip
{
   var f0;
   var f1;
   var f2;
   var foxes;
   var hare;
   var s0;
   var s1;
   var s2;
   var s3;
   var s4;
   var s5;
   var s6;
   var s7;
   var s8;
   var s9;
   var s10;
   var spaces;
   static var NUM_SPACES = 11;
   static var EMPTY = 0;
   static var FOX = 1;
   static var HARE = 2;
   var curTurn = HARE;
   function Board()
   {
      super();
   }
   function init(client)
   {
      this.initSpaces();
      this.foxes = [this.f0,this.f1,this.f2];
      this.f0.loc = this.s0;
      this.f1.loc = this.s1;
      this.f2.loc = this.s3;
      this.s0.piece = this.f0;
      this.s1.piece = this.f1;
      this.s3.piece = this.f2;
      this.s0.team = this.s1.team = this.s3.team = FOX;
      this.hare.loc = this.s10;
      this.hare._x = this.s10._x;
      this.hare._y = this.s10._y;
      this.s10.piece = this.hare;
      this.s10.team = HARE;
   }
   function initSpaces()
   {
      this.spaces = new Array(NUM_SPACES);
      var _loc2_ = 0;
      while(_loc2_ < NUM_SPACES)
      {
         this.spaces[_loc2_] = this["s" + _loc2_];
         this.spaces[_loc2_].id = _loc2_;
         this.spaces[_loc2_].team = EMPTY;
         _loc2_ = _loc2_ + 1;
      }
      this.s0.links = [this.s1,this.s2,this.s3];
      this.s1.links = [this.s0,this.s2,this.s4,this.s5];
      this.s2.links = [this.s0,this.s1,this.s3,this.s5];
      this.s3.links = [this.s0,this.s2,this.s5,this.s6];
      this.s4.links = [this.s1,this.s5,this.s7];
      this.s5.links = [this.s1,this.s2,this.s3,this.s4,this.s6,this.s7,this.s8,this.s9];
      this.s6.links = [this.s3,this.s5,this.s9];
      this.s7.links = [this.s4,this.s5,this.s8,this.s10];
      this.s8.links = [this.s5,this.s7,this.s9,this.s10];
      this.s9.links = [this.s5,this.s6,this.s8,this.s10];
      this.s10.links = [this.s7,this.s8,this.s9];
      this.s0.order = 0;
      this.s1.order = this.s2.order = this.s3.order = 1;
      this.s4.order = this.s5.order = this.s6.order = 2;
      this.s7.order = this.s8.order = this.s9.order = 3;
      this.s10.order = 4;
   }
   function getFoxMoves()
   {
      var _loc6_ = [];
      var _loc3_;
      var _loc5_;
      var _loc4_ = this.foxes.length - 1;
      var _loc2_;
      while(_loc4_ >= 0)
      {
         _loc5_ = this.foxes[_loc4_].loc;
         _loc3_ = _loc5_.links;
         _loc2_ = _loc3_.length - 1;
         while(_loc2_ >= 0)
         {
            if(_loc3_[_loc2_].team == EMPTY && _loc3_[_loc2_].order >= _loc5_.order)
            {
               _loc6_.push([_loc5_,_loc3_[_loc2_],this.foxes[_loc4_]]);
            }
            _loc2_ = _loc2_ - 1;
         }
         _loc4_ = _loc4_ - 1;
      }
      return _loc6_;
   }
   function getHareMoves()
   {
      var _loc4_ = [];
      var _loc3_ = this.hare.loc.links;
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         if(_loc3_[_loc2_].team == EMPTY)
         {
            _loc4_.push([this.hare.loc,_loc3_[_loc2_],this.hare]);
         }
         _loc2_ = _loc2_ - 1;
      }
      return _loc4_;
   }
   function tryMove(st, end)
   {
      if(st.team == EMPTY || end.team != EMPTY)
      {
         return false;
      }
      if(st.team == FOX && end.order < st.order)
      {
         return false;
      }
      var _loc2_ = st.links.length - 1;
      while(_loc2_ >= 0)
      {
         if(st.links[_loc2_] == end)
         {
            this.doMove(st,end);
            return true;
         }
         _loc2_ = _loc2_ - 1;
      }
      return false;
   }
   function doMove(st, end)
   {
      end.team = st.team;
      st.team = EMPTY;
      if(this.curTurn == FOX)
      {
         this.curTurn = HARE;
      }
      else
      {
         this.curTurn = FOX;
      }
   }
   function undoMove(st, end)
   {
      st.team = end.team;
      end.team = EMPTY;
      if(this.curTurn == FOX)
      {
         this.curTurn = HARE;
      }
      else
      {
         this.curTurn = FOX;
      }
   }
   function getUtil()
   {
      var _loc7_ = this.hare.loc;
      var _loc5_ = _loc7_.links;
      var _loc6_ = 0;
      var _loc4_;
      var _loc3_ = 0;
      _loc3_ -= 3 * _loc7_.order;
      var _loc2_ = 0;
      while(_loc2_ < this.foxes.length)
      {
         _loc4_ = this.foxes[_loc2_].loc.order;
         if(_loc4_ == 0)
         {
            _loc3_ += 20;
         }
         _loc3_ += _loc4_ / 3;
         _loc2_ = _loc2_ + 1;
      }
      _loc6_ = 0;
      _loc2_ = _loc5_.length - 1;
      while(_loc2_ >= 0)
      {
         if(_loc5_[_loc2_].team == EMPTY)
         {
            _loc3_ = _loc3_ + 1;
            _loc6_ = _loc6_ + 1;
         }
         _loc2_ = _loc2_ - 1;
      }
      if(this.curTurn == HARE && _loc6_ == 0)
      {
         return -500;
      }
      return _loc3_;
   }
   function checkWin()
   {
      if(this.hare.loc == this.s0)
      {
         return HARE;
      }
      if(this.curTurn != HARE)
      {
         return 0;
      }
      var _loc3_ = this.hare.loc.links;
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         if(_loc3_[_loc2_].team == EMPTY)
         {
            return 0;
         }
         _loc2_ = _loc2_ - 1;
      }
      return FOX;
   }
   function isTerminal()
   {
      return false;
   }
   function getSpaces()
   {
      return this.spaces;
   }
}
