class MazeMap extends MovieClip
{
   var bgClip;
   var cWidth;
   var canvas;
   var destAngle;
   var destx;
   var desty;
   var dot;
   var fogBitmap;
   var fogPoint;
   var mapImage;
   var mazeBitmap;
   var mazeCols;
   var mazeData;
   var mazeRows;
   var onEnterFrame;
   var rHeight;
   var revealBitmap;
   var revealClip;
   var t;
   var FOG_DEPTH = 10;
   var DOT_DEPTH = 200;
   var turnTime = 12;
   var moveTime = 16;
   var iconDepth = 11;
   function MazeMap()
   {
      super();
   }
   function init(mData)
   {
      this.dot.swapDepths(this.DOT_DEPTH);
      this.mazeBitmap = new flash.display.BitmapData(this.mapImage._width,this.mapImage._height,false,0);
      this.bgClip = this.createEmptyMovieClip("bgClip",this.getNextHighestDepth());
      this.bgClip.attachBitmap(this.mazeBitmap,1,null,true);
      this.bgClip.swapDepths(this.mapImage);
      this.mapImage._visible = false;
      this.setData(mData);
      this.initFog();
   }
   function initFog()
   {
      this.fogBitmap = new flash.display.BitmapData(this.mapImage._width,this.mapImage._height,true,0);
      this.fogBitmap.fillRect(this.fogBitmap.rectangle,4278190080);
      var _loc2_ = this.createEmptyMovieClip("fogClip",1);
      _loc2_.attachBitmap(this.fogBitmap,1,null,true);
      _loc2_.swapDepths(this.FOG_DEPTH);
      this.revealBitmap = new flash.display.BitmapData(this.revealClip._width,this.revealClip._height,true,0);
      this.revealBitmap.draw(this.revealClip);
      this.revealClip.swapDepths(10000);
      this.revealClip.removeMovieClip();
      this.fogPoint = new flash.geom.Point(0,0);
   }
   function setData(mData)
   {
      this.mazeData = mData;
      this.mazeRows = mData.getRows();
      this.mazeCols = mData.getCols();
      this.canvas = this.mapImage.createEmptyMovieClip("canvas",1);
      this.cWidth = this.mapImage._width / this.mazeCols;
      this.rHeight = this.mapImage._height / this.mazeRows;
      this.dot._width = this.cWidth - 4;
      this.dot._height = this.rHeight - 4;
      this.drawMaze();
   }
   function setRoom(r, c)
   {
      this.dot._x = this.cWidth * (c + 0.5);
      this.dot._y = this.rHeight * (r + 0.5);
      this.updateFog();
   }
   function addIcon(idName, r, c)
   {
      var _loc2_ = this.attachMovie(idName,idName,++this.iconDepth);
      _loc2_._width = this.cWidth - 4;
      _loc2_._height = this.rHeight - 4;
      _loc2_._x = this.cWidth * (c + 0.5);
      _loc2_._y = this.rHeight * (r + 0.5);
      return _loc2_;
   }
   function setFacing(f)
   {
      this.dot._rotation = this.destAngle = -90 + 90 * f;
   }
   function moveLoc(r, c)
   {
      this.dot._rotation = this.destAngle;
      this.destx = this.cWidth * (c + 0.5);
      this.desty = this.rHeight * (r + 0.5);
      if(Math.abs(this.dot._x - this.destx) < 1)
      {
         this.dot._x = this.destx;
      }
      if(Math.abs(this.dot._y - this.desty) < 1)
      {
         this.dot._y = this.desty;
      }
      this.t = 0;
      this.onEnterFrame = this.doMove;
   }
   function turnTo(facing)
   {
      this.destAngle = -90 + 90 * facing;
      this.t = 0;
      this.onEnterFrame = this.doTurn;
   }
   function doTurn()
   {
      if(++this.t > this.turnTime)
      {
         this.dot._rotation = this.destAngle;
         delete this.onEnterFrame;
         return undefined;
      }
      var _loc2_ = this.destAngle - this.dot._rotation;
      if(_loc2_ > 180)
      {
         _loc2_ -= 360;
      }
      else if(_loc2_ < -180)
      {
         _loc2_ += 360;
      }
      if(_loc2_ > 0)
      {
         this.dot._rotation += 90 / this.turnTime;
      }
      else
      {
         this.dot._rotation -= 90 / this.turnTime;
      }
   }
   function doMove()
   {
      if(++this.t > this.turnTime)
      {
         delete this.onEnterFrame;
         this.dot._x = this.destx;
         this.dot._y = this.desty;
         this.updateFog();
         return undefined;
      }
      if(this.destx > this.dot._x)
      {
         this.dot._x += this.cWidth / this.moveTime;
      }
      else if(this.destx < this.dot._x)
      {
         this.dot._x -= this.cWidth / this.moveTime;
      }
      if(this.desty > this.dot._y)
      {
         this.dot._y += this.rHeight / this.moveTime;
      }
      else if(this.desty < this.dot._y)
      {
         this.dot._y -= this.rHeight / this.moveTime;
      }
      this.updateFog();
   }
   function drawMaze()
   {
      var _loc5_ = this.mazeData.getPassable();
      var _loc6_ = this.mazeData.getRooms();
      var _loc4_;
      this.canvas.clear();
      this.canvas.lineStyle(2,0);
      var _loc2_;
      var _loc3_;
      _loc3_ = 0;
      while(_loc3_ < this.mazeRows)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mazeCols)
         {
            _loc4_ = _loc6_[_loc3_][_loc2_];
            if(_loc5_[_loc4_.getSceneryFrame(MazeRoom.WALL,MazeRoom.WEST)] != 1)
            {
               this.canvas.moveTo(this.cWidth * _loc2_,this.rHeight * _loc3_);
               this.canvas.lineTo(this.cWidth * _loc2_,this.rHeight * (_loc3_ + 1));
            }
            if(_loc5_[_loc4_.getSceneryFrame(MazeRoom.WALL,MazeRoom.NORTH)] != 1)
            {
               this.canvas.moveTo(this.cWidth * _loc2_,this.rHeight * _loc3_);
               this.canvas.lineTo(this.cWidth * (_loc2_ + 1),this.rHeight * _loc3_);
            }
            _loc2_ = _loc2_ + 1;
         }
         if(_loc5_[_loc4_.getSceneryFrame(MazeRoom.WALL,MazeRoom.EAST)] != 1)
         {
            this.canvas.moveTo(this.cWidth * _loc2_,this.rHeight * _loc3_);
            this.canvas.lineTo(this.cWidth * _loc2_,this.rHeight * (_loc3_ + 1));
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = this.mazeRows - 1;
      _loc2_ = 0;
      while(_loc2_ < this.mazeCols)
      {
         _loc4_ = _loc6_[_loc3_][_loc2_];
         if(_loc5_[_loc4_.getSceneryFrame(MazeRoom.WALL,MazeRoom.SOUTH)] != 1)
         {
            this.canvas.moveTo(this.cWidth * _loc2_,this.rHeight * this.mazeRows);
            this.canvas.lineTo(this.cWidth * (_loc2_ + 1),this.rHeight * this.mazeRows);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.mazeBitmap.draw(this.mapImage);
   }
   function setLocation(r, c, f)
   {
      delete this.onEnterFrame;
      this.setRoom(r,c);
      this.setFacing(f);
   }
   function setMazeSize(rows, cols)
   {
      this.mazeRows = rows;
      this.mazeCols = cols;
      this.cWidth = this.mapImage._width / cols;
      this.rHeight = this.mapImage._height / rows;
      this.dot._width = this.cWidth - 2;
      this.dot._height = this.rHeight - 2;
   }
   function updateFog()
   {
      this.fogPoint.x = this.dot._x - this.revealBitmap.width / 2;
      this.fogPoint.y = this.dot._y - this.revealBitmap.height / 2;
      this.fogBitmap.fillRect(this.fogBitmap.rectangle,4278190080);
      this.fogBitmap.copyChannel(this.revealBitmap,this.revealBitmap.rectangle,this.fogPoint,8,8);
   }
   function setTurnTime(tt)
   {
      this.turnTime = tt;
   }
   function setMoveTime(mt)
   {
      this.moveTime = mt;
   }
}
