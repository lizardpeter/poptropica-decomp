class MazeRoom
{
   static var WEST = 0;
   static var NORTH = 1;
   static var EAST = 2;
   static var SOUTH = 3;
   static var WALL = "w";
   static var BACKDROP = "b";
   static var GROUND = "g";
   static var CEILING = "c";
   static var OBJECT = "o";
   static var HIDE = -1;
   function MazeRoom(r, c) /*: 4 3 2 */
   {
      this.row = r;
      this.col = c;
      this.scenery = {};
   }
   function setSceneryFrame(type, dir, val) /*: 5 4 3 2 */
   {
      this.scenery[type + dir] = val;
   }
   function setDefaultFrame(type, val) /*: 4 3 2 */
   {
      this.scenery[type] = val;
   }
   function setAll(type, val) /*: 4 3 2 */
   {
      this.scenery[type] = val;
      this.scenery[type + MazeRoom.WEST] = val;
      this.scenery[type + MazeRoom.NORTH] = val;
      this.scenery[type + MazeRoom.EAST] = val;
      this.scenery[type + MazeRoom.SOUTH] = val;
   }
   function getSceneryFrame(type, dir)
   {
      var _loc2_ = this.scenery[type + dir];
      if(_loc2_ != null)
      {
         return _loc2_;
      }
      _loc2_ = this.scenery[type];
      if(_loc2_ != null)
      {
         return _loc2_;
      }
      return 1;
   }
   function decode(str)
   {
      var _loc5_ = str.split("*");
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      this.scenery = {};
      for(var _loc3_ = _loc5_.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = _loc5_[_loc3_];
         _loc4_ = _loc2_.indexOf(":");
         if(_loc4_ == -1)
         {
         }
         else
         {
            this.scenery[_loc2_.slice(0, _loc4_)] = _loc2_.slice(_loc4_ + 1, _loc2_.length);
         }
      }
   }
   function encode()
   {
      var _loc2_ = this.encodeScenery(MazeRoom.WALL);
      _loc2_ += this.encodeScenery(MazeRoom.BACKDROP);
      _loc2_ += this.encodeScenery(MazeRoom.GROUND);
      _loc2_ += this.encodeScenery(MazeRoom.CEILING);
      _loc2_ += this.encodeScenery(MazeRoom.OBJECT);
      return _loc2_;
   }
   function encodeScenery(type)
   {
      var _loc6_ = "";
      var _loc5_ = this.scenery[type];
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < 4; _loc2_++)
      {
         _loc4_ = type + _loc2_;
         _loc3_ = this.scenery[_loc4_];
         if(_loc3_ == null || _loc3_ == _loc5_)
         {
         }
         else
         {
            _loc6_ += _loc4_ + ":" + _loc3_ + "*";
         }
      }
      if(_loc5_ != null)
      {
         _loc6_ += type + ":" + _loc5_ + "*";
      }
      return _loc6_;
   }
}
