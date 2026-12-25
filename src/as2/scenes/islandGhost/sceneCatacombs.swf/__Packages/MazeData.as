class MazeData
{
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
      else
      {
         return false;
      }
   }
   function initRooms()
   {
      this.rooms = new Array(this.rows);
      for(var _loc3_ = 0; _loc3_ < this.rows; _loc3_++)
      {
         this.rooms[_loc3_] = new Array(this.cols);
         for(_loc2_ = 0; _loc2_ < this.cols; _loc2_++)
         {
            this.rooms[_loc3_][_loc2_] = new MazeRoom(_loc3_, _loc2_);
         }
      }
   }
   function decode(str)
   {
      var _loc4_ = 2;
      var _loc3_ = str.indexOf("c:", _loc4_);
      var _loc8_ = Number(str.slice(_loc4_, _loc3_));
      if(isNaN(_loc8_))
      {
         return;
      }
      _loc4_ = _loc3_ + 2;
      _loc3_ = str.indexOf("|", _loc4_);
      var _loc7_ = Number(str.slice(_loc4_, _loc3_));
      if(isNaN(_loc7_))
      {
         return;
      }
      this.setRows(_loc8_);
      this.setCols(_loc7_);
      _loc4_ = _loc3_ + 1;
      _loc3_ = str.indexOf("|", _loc4_);
      this.decodePassable(str.slice(_loc4_, _loc3_));
      for(var _loc5_ = 0; _loc5_ < this.rows; _loc5_++)
      {
         for(_loc2_ = 0; _loc2_ < this.cols; _loc2_++)
         {
            _loc4_ = _loc3_ + 1;
            _loc3_ = str.indexOf("|", _loc4_);
            if(_loc3_ == -1)
            {
               return;
            }
            this.rooms[_loc5_][_loc2_].decode(str.slice(_loc4_, _loc3_));
         }
      }
   }
   function encode()
   {
      var _loc4_ = "r:" + this.rows + "c:" + this.cols + "|" + this.encodePassable() + "|";
      for(var _loc3_ = 0; _loc3_ < this.rows; _loc3_++)
      {
         for(_loc2_ = 0; _loc2_ < this.cols; _loc2_++)
         {
            _loc4_ += this.rooms[_loc3_][_loc2_].encode() + "|";
         }
      }
      return _loc4_;
   }
   function decodePassable(str)
   {
      this.passable = str.split(",");
      for(var _loc2_ = this.passable.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.passable[_loc2_] == "1")
         {
            this.passable[_loc2_] = 1;
         }
         else
         {
            this.passable[_loc2_] = 0;
         }
      }
   }
   function encodePassable()
   {
      for(var _loc2_ = this.passable.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.passable[_loc2_] == null)
         {
            this.passable[_loc2_] = 0;
         }
      }
      return this.passable.join(",");
   }
   function setMazeSize(r, c) /*: 4 3 2 */
   {
      this.setRows(r);
      this.setCols(c);
   }
   function setRows(r)
   {
      this.rooms.length = r;
      for(var _loc3_ = this.rows; _loc3_ < r; _loc3_++)
      {
         this.rooms[_loc3_] = new Array(this.cols);
         for(_loc2_ = 0; _loc2_ < this.cols; _loc2_++)
         {
            this.rooms[_loc3_][_loc2_] = new MazeRoom(_loc3_, _loc2_);
         }
      }
      this.rows = r;
   }
   function setCols(c)
   {
      for(var _loc3_ = 0; _loc3_ < this.rows; _loc3_++)
      {
         this.rooms[_loc3_].length = c;
         for(_loc2_ = this.cols; _loc2_ < c; _loc2_++)
         {
            this.rooms[_loc3_][_loc2_] = new MazeRoom(_loc3_, _loc2_);
         }
      }
      this.cols = c;
   }
   function getDist(room1, room2) /*: 5 4 3 */
   {
      var _loc2_ = room1.row - room2.row;
      var _loc1_ = room1.col - room2.col;
      return _loc2_ * _loc2_ + _loc1_ * _loc1_;
   }
   function getLinks(room) /*: 8 3 */
   {
      var _loc4_ = room.row;
      var _loc5_ = room.col;
      var _loc2_ = [];
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL, MazeRoom.NORTH)] == 1)
      {
         _loc2_.push({loc: this.rooms[_loc4_ - 1][_loc5_], cost: 1});
      }
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL, MazeRoom.SOUTH)] == 1)
      {
         _loc2_.push({loc: this.rooms[_loc4_ + 1][_loc5_], cost: 1});
      }
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL, MazeRoom.EAST)] == 1)
      {
         _loc2_.push({loc: this.rooms[_loc4_][_loc5_ + 1], cost: 1});
      }
      if(this.passable[room.getSceneryFrame(MazeRoom.WALL, MazeRoom.WEST)] == 1)
      {
         _loc2_.push({loc: this.rooms[_loc4_][_loc5_ - 1], cost: 1});
      }
      return _loc2_;
   }
   function getRoom(i, j) /*: 4 3 2 */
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
