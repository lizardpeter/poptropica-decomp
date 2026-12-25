class MazeRoom
{
   var col;
   var row;
   var scenery;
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
   function MazeRoom(r, c)
   {
      this.row = r;
      this.col = c;
      this.scenery = {};
   }
   function setSceneryFrame(type, dir, val)
   {
      this.scenery[type + dir] = val;
   }
   function setDefaultFrame(type, val)
   {
      this.scenery[type] = val;
   }
   function setAll(type, val)
   {
      this.scenery[type] = val;
      this.scenery[type + WEST] = val;
      this.scenery[type + NORTH] = val;
      this.scenery[type + EAST] = val;
      this.scenery[type + SOUTH] = val;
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
      var _loc2_;
      var _loc4_;
      this.scenery = {};
      var _loc3_ = _loc5_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc5_[_loc3_];
         _loc4_ = _loc2_.indexOf(":");
         if(_loc4_ != -1)
         {
            this.scenery[_loc2_.slice(0,_loc4_)] = _loc2_.slice(_loc4_ + 1,_loc2_.length);
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function encode()
   {
      var _loc2_ = this.encodeScenery(WALL);
      _loc2_ += this.encodeScenery(BACKDROP);
      _loc2_ += this.encodeScenery(GROUND);
      _loc2_ += this.encodeScenery(CEILING);
      _loc2_ += this.encodeScenery(OBJECT);
      return _loc2_;
   }
   function encodeScenery(type)
   {
      var _loc6_ = "";
      var _loc5_ = this.scenery[type];
      var _loc4_;
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < 4)
      {
         _loc4_ = type + _loc2_;
         _loc3_ = this.scenery[_loc4_];
         if(!(_loc3_ == null || _loc3_ == _loc5_))
         {
            _loc6_ += _loc4_ + ":" + _loc3_ + "*";
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc5_ != null)
      {
         _loc6_ += type + ":" + _loc5_ + "*";
      }
      return _loc6_;
   }
}
