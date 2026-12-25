class MazeData
{
   var cols;
   var passable;
   var rooms;
   var rows;
   function MazeData(dataStr)
   {
      this.rooms = [];
      this.passable = [];
      this.rows = this.cols = 0;
      if(dataStr != null && dataStr != "")
      {
         this.decode(dataStr);
      }
      else
      {
         this.rows = this.cols = 6;
         this.initRooms();
      }
   }
   function setPassable(frame, canPass)
   {
      if(canPass == true)
      {
         this.passable[frame] = 1;
      }
      else
      {
         this.passable[frame] = 0;
      }
   }
   function isPassable(frame)
   {
      if(frame >= this.passable.length || this.passable[frame] == null)
      {
         return false;
      }
      if(this.passable[frame] == 1)
      {
         return true;
      }
      return false;
   }
   function initRooms()
   {
      this.rooms = new Array(this.rows);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.rows)
      {
         this.rooms[_loc3_] = new Array(this.cols);
         _loc2_ = 0;
         while(_loc2_ < this.cols)
         {
            this.rooms[_loc3_][_loc2_] = new MazeRoom(_loc3_,_loc2_);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function decode(str)
   {
      var _loc4_ = 2;
      var _loc3_ = str.indexOf("c:",_loc4_);
      var _loc8_ = Number(str.slice(_loc4_,_loc3_));
      if(isNaN(_loc8_))
      {
         return undefined;
      }
      _loc4_ = _loc3_ + 2;
      _loc3_ = str.indexOf("|",_loc4_);
      var _loc7_ = Number(str.slice(_loc4_,_loc3_));
      if(isNaN(_loc7_))
      {
         return undefined;
      }
      this.setRows(_loc8_);
      this.setCols(_loc7_);
      _loc4_ = _loc3_ + 1;
      _loc3_ = str.indexOf("|",_loc4_);
      this.decodePassable(str.slice(_loc4_,_loc3_));
      var _loc5_ = 0;
      var _loc2_;
      while(_loc5_ < this.rows)
      {
         _loc2_ = 0;
         while(_loc2_ < this.cols)
         {
            _loc4_ = _loc3_ + 1;
            _loc3_ = str.indexOf("|",_loc4_);
            if(_loc3_ == -1)
            {
               return undefined;
            }
            this.rooms[_loc5_][_loc2_].decode(str.slice(_loc4_,_loc3_));
            _loc2_ = _loc2_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function encode()
   {
      var _loc4_ = "r:" + this.rows + "c:" + this.cols + "|" + this.encodePassable() + "|";
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.rows)
      {
         _loc2_ = 0;
         while(_loc2_ < this.cols)
         {
            _loc4_ += this.rooms[_loc3_][_loc2_].encode() + "|";
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function decodePassable(str)
   {
      this.passable = str.split(",");
      var _loc2_ = this.passable.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.passable[_loc2_] == "1")
         {
            this.passable[_loc2_] = 1;
         }
         else
         {
            this.passable[_loc2_] = 0;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function encodePassable()
   {
      var _loc2_ = this.passable.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.passable[_loc2_] == null)
         {
            this.passable[_loc2_] = 0;
         }
         _loc2_ = _loc2_ - 1;
      }
      return this.passable.join(",");
   }
   function setMazeSize(r, c)
   {
      this.setRows(r);
      this.setCols(c);
   }
   function setRows(r)
   {
      this.rooms.length = r;
      var _loc3_ = this.rows;
      var _loc2_;
      while(_loc3_ < r)
      {
         this.rooms[_loc3_] = new Array(this.cols);
         _loc2_ = 0;
         while(_loc2_ < this.cols)
         {
            this.rooms[_loc3_][_loc2_] = new MazeRoom(_loc3_,_loc2_);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      this.rows = r;
   }
   function setCols(c)
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.rows)
      {
         this.rooms[_loc3_].length = c;
         _loc2_ = this.cols;
         while(_loc2_ < c)
         {
            this.rooms[_loc3_][_loc2_] = new MazeRoom(_loc3_,_loc2_);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      this.cols = c;
   }
   function getDist(room1, room2)
   {
      var _loc2_ = room1.row - room2.row;
      var _loc1_ = room1.col - room2.col;
      return _loc2_ * _loc2_ + _loc1_ * _loc1_;
   }
   function getLinks(room)
   {
      var _loc4_ = room.row;
      var _loc5_ = room.col;
      var _loc2_ = [];
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL,MazeRoom.NORTH)] == 1)
      {
         _loc2_.push({loc:this.rooms[_loc4_ - 1][_loc5_],cost:1});
      }
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL,MazeRoom.SOUTH)] == 1)
      {
         _loc2_.push({loc:this.rooms[_loc4_ + 1][_loc5_],cost:1});
      }
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL,MazeRoom.EAST)] == 1)
      {
         _loc2_.push({loc:this.rooms[_loc4_][_loc5_ + 1],cost:1});
      }
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL,MazeRoom.WEST)] == 1)
      {
         _loc2_.push({loc:this.rooms[_loc4_][_loc5_ - 1],cost:1});
      }
      return _loc2_;
   }
   function getRoom(i, j)
   {
      return this.rooms[i][j];
   }
   function getRows()
   {
      return this.rows;
   }
   function getCols()
   {
      return this.cols;
   }
   function getPassable()
   {
      return this.passable;
   }
   function getRooms()
   {
      return this.rooms;
   }
}
