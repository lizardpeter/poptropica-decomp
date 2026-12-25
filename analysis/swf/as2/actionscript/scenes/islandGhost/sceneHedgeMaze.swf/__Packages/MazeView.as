class MazeView extends MovieClip
{
   var animator;
   var backdrop;
   var curCol;
   var curRoom;
   var curRow;
   var exits;
   var facing;
   var frontWall;
   var ground;
   var leftWall;
   var mazeData;
   var mazeMap;
   var object0;
   var object1;
   var onEnterFrame;
   var onPress;
   var rightWall;
   var user;
   var RIGHT = 1;
   var LEFT = -1;
   var MAX_PAN = 100;
   var MAX_Y_PAN = 40;
   function MazeView()
   {
      super();
      this.frontWall.stop();
      this.leftWall.stop();
      this.rightWall.stop();
      this.ground.stop();
      this.backdrop.stop();
      this.object0.stop();
      this.object1.stop();
      this.exits = {};
   }
   function init(dataStr, startRow, startCol, dir)
   {
      this.animator.init(this);
      this.mazeData = new MazeData(dataStr);
      if(dir != null)
      {
         this.facing = dir;
      }
      else
      {
         this.facing = MazeRoom.NORTH;
      }
      this.mazeMap = this._parent.mazeMap;
      this.mazeMap.init(this.mazeData);
      this.mazeMap.setRoom(startRow,startCol);
      this.mazeMap.setFacing(dir);
      this.setRoom(startRow,startCol);
      this.frontWall.onRelease = mx.utils.Delegate.create(this,this.tryForward);
      this.leftWall.onRelease = mx.utils.Delegate.create(this,this.doLeft);
      this.rightWall.onRelease = mx.utils.Delegate.create(this,this.doRight);
      this.enableMove();
   }
   function doForward()
   {
      this.frontWall.passable = true;
      this.tryForward();
   }
   function tryForward()
   {
      if(this.frontWall.exitObj != null)
      {
         this.user.onExitClick(this.frontWall.exitObj);
      }
      if(this.frontWall.passable != true)
      {
         return undefined;
      }
      if(this.facing == MazeRoom.SOUTH)
      {
         if(this.curRow + 1 >= this.mazeData.getRows())
         {
            return undefined;
         }
         this.curRow++;
      }
      else if(this.facing == MazeRoom.NORTH)
      {
         if(this.curRow <= 0)
         {
            return undefined;
         }
         this.curRow--;
      }
      else if(this.facing == MazeRoom.EAST)
      {
         if(this.curCol + 1 >= this.mazeData.getCols())
         {
            return undefined;
         }
         this.curCol++;
      }
      else if(this.facing == MazeRoom.WEST)
      {
         if(this.curCol <= 0)
         {
            return undefined;
         }
         this.curCol--;
      }
      this.curRoom = this.mazeData.getRoom(this.curRow,this.curCol);
      this.animator.doForward();
      this.mazeMap.moveLoc(this.curRow,this.curCol);
      this.disableMove();
      this.user.startChangeRoom();
   }
   function doLeft()
   {
      this.facing = (this.facing + 3) % 4;
      this.mazeMap.turnTo(this.facing);
      this.animator.doScroll(this.LEFT);
      this.displayRoom();
      this.disableMove();
   }
   function doRight()
   {
      this.facing = (this.facing + 1) % 4;
      this.mazeMap.turnTo(this.facing);
      this.animator.doScroll(this.RIGHT);
      this.displayRoom();
      this.disableMove();
   }
   function endTurn(turnDir)
   {
      this.user.onChangeFacing(this.facing);
      this.enableMove();
   }
   function doUpdate()
   {
      var _loc2_ = (- (this._x + this._xmouse - 320)) / 4;
      if(Math.abs(_loc2_) > this.MAX_PAN)
      {
         _loc2_ = this.MAX_PAN * _loc2_ / Math.abs(_loc2_);
      }
      this._x = _loc2_;
      _loc2_ = (- (this._y + this._ymouse - 240)) / 4;
      if(Math.abs(_loc2_) > this.MAX_Y_PAN)
      {
         _loc2_ = this.MAX_Y_PAN * _loc2_ / Math.abs(_loc2_);
      }
      this._y = _loc2_;
   }
   function endMove()
   {
      this.user.onChangeRoom(this.curRoom,this.curRow,this.curCol);
      this.enableMove();
   }
   function setRoom(r, c)
   {
      this.curRow = r;
      this.curCol = c;
      this.curRoom = this.mazeData.getRoom(r,c);
      this.displayRoom();
      this.user.onChangeRoom(this.curRoom,r,c);
   }
   function refreshData()
   {
      var _loc3_ = this.mazeData.getRows();
      var _loc2_ = this.mazeData.getCols();
      this.mazeMap.setData(this.mazeData);
      if(this.curRow >= _loc3_)
      {
         this.curRow = _loc3_ - 1;
      }
      if(this.curCol >= _loc2_)
      {
         this.curCol = _loc2_ - 1;
      }
      this.setRoom(this.curRow,this.curCol);
   }
   function displayRoom()
   {
      var _loc3_ = (this.facing + 3) % 4;
      this.showScenery(this.frontWall,MazeRoom.WALL,this.facing);
      this.frontWall.passable = this.mazeData.isPassable(this.frontWall._currentframe);
      var _loc2_ = "e" + this.curRow + "_" + this.curCol + "_" + this.facing;
      if(this.exits[_loc2_] != null)
      {
         this.frontWall.exitObj = this.exits[_loc2_];
      }
      else
      {
         this.frontWall.exitObj = null;
      }
      this.showScenery(this.leftWall,MazeRoom.WALL,_loc3_);
      this.showScenery(this.rightWall,MazeRoom.WALL,(this.facing + 1) % 4);
      this.showScenery(this.backdrop,MazeRoom.BACKDROP,this.facing);
      this.showScenery(this.ground,MazeRoom.GROUND,this.facing);
      this.showScenery(this.object0,MazeRoom.OBJECT,_loc3_);
      this.showScenery(this.object1,MazeRoom.OBJECT,this.facing);
   }
   function showScenery(clip, type, dir)
   {
      var _loc2_ = this.curRoom.getSceneryFrame(type,dir);
      clip._visible = true;
      if(_loc2_ == null)
      {
         clip.gotoAndStop(1);
      }
      else if(_loc2_ == MazeRoom.HIDE)
      {
         clip._visible = false;
      }
      else
      {
         clip.gotoAndStop(_loc2_);
      }
   }
   function enableMove()
   {
      delete this.onPress;
      this.onEnterFrame = this.doUpdate;
   }
   function disableMove()
   {
      this.onPress = this.empty;
      delete this.onEnterFrame;
   }
   function setLocation(r, c, dir)
   {
      if(dir != null)
      {
         this.facing = dir;
      }
      this.setRoom(r,c);
      this.mazeMap.setLocation(r,c,this.facing);
   }
   function setFacing(dir)
   {
      this.facing = dir;
      this.mazeMap.setFacing(dir);
      this.displayRoom();
   }
   function addExit(exitName, r, c, f)
   {
      this.exits["e" + r + "_" + c + "_" + f] = new MazeExit(exitName,r,c,f);
   }
   function getMap()
   {
      return this.mazeMap;
   }
   function getFacing()
   {
      return this.facing;
   }
   function getMazeData()
   {
      return this.mazeData;
   }
   function getCurRow()
   {
      return this.curRow;
   }
   function getCurCol()
   {
      return this.curCol;
   }
   function setUser(client)
   {
      this.user = client;
   }
   function getCurRoom()
   {
      return this.curRoom;
   }
   function empty()
   {
   }
}
