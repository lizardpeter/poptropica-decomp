function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.navBar._visible = false;
   delete bg.onPress;
   delete bg.onRelease;
   delete bg.onRollOver;
   char._visible = false;
   mazeView.addExit("entrance",START_ROW,START_COL,MazeRoom.WEST);
   mazeView.addExit("exit",END_ROW,END_COL,MazeRoom.EAST);
   var _loc3_ = _root.camera.scene.char.avatar.FunBrain_so;
   if(_loc3_.data.ghostMazeLoc == 2)
   {
      mazeView.init(dataString,END_ROW,END_COL,MazeRoom.SOUTH);
   }
   else
   {
      mazeView.init(dataString,START_ROW,START_COL,MazeRoom.EAST);
   }
   mazeView.setUser(this);
   computePath();
   initArrows();
}
function init2()
{
   var _loc1_ = mazeView.getCurRoom();
   onChangeRoom(_loc1_,_loc1_.row,_loc1_.col);
}
function initArrows()
{
   leftArrow._visible = rightArrow._visible = frontArrow._visible = false;
   mazeView.leftWall.myArrow = leftArrow;
   mazeView.leftWall.onRollOver = arrowIn;
   mazeView.leftWall.onRollOut = arrowOut;
   mazeView.rightWall.myArrow = rightArrow;
   mazeView.rightWall.onRollOver = arrowIn;
   mazeView.rightWall.onRollOut = arrowOut;
   mazeView.frontWall.myArrow = frontArrow;
   mazeView.frontWall.onRollOver = function()
   {
      if(this.passable == true || this.exitObj != null)
      {
         this.myArrow._visible = true;
         this.myArrow.onEnterFrame = showArrow;
      }
   };
   mazeView.frontWall.onRollOut = arrowOut;
}
function computePath()
{
   var _loc2_ = mazeView.getMazeData();
   var _loc3_ = new AStar(_loc2_);
   _loc3_.setMapInfo(_loc2_.getDist,_loc2_.getLinks);
   var _loc1_ = _loc3_.findPath(_loc2_.getRoom(START_ROW,START_COL),_loc2_.getRoom(END_ROW,END_COL));
   mazePath = [];
   while(_loc1_ != null)
   {
      mazePath.unshift(_loc1_.loc);
      _loc1_ = _loc1_.prev;
   }
}
function onChangeFacing(newFacing)
{
   if(nextRoom != null)
   {
      setPetals(mazeView.getCurRoom(),false);
   }
}
function startChangeRoom()
{
   petals.gotoAndStop(1);
}
function onChangeRoom(curRoom, curRow, curCol)
{
   if(curRow == END_ROW && curCol == END_COL)
   {
      char.avatar.completeEvent("ghost_exitedCatacombs");
   }
   nextRoom = null;
   var _loc1_ = mazePath.length - 2;
   while(_loc1_ >= 0)
   {
      if(mazePath[_loc1_] == curRoom)
      {
         nextRoom = mazePath[_loc1_ + 1];
         break;
      }
      _loc1_ = _loc1_ - 1;
   }
   if(nextRoom == null)
   {
      petals.gotoAndStop(1);
      return undefined;
   }
   setPetals(curRoom,true);
}
function setPetals(curRoom, animate)
{
   var _loc1_ = MazeRoom.NORTH;
   if(nextRoom.row > curRoom.row)
   {
      _loc1_ = MazeRoom.SOUTH;
   }
   else if(nextRoom.col > curRoom.col)
   {
      _loc1_ = MazeRoom.EAST;
   }
   else if(nextRoom.col < curRoom.col)
   {
      _loc1_ = MazeRoom.WEST;
   }
   _loc1_ = (_loc1_ + 4 - mazeView.getFacing()) % 4;
   if(_loc1_ == 0)
   {
      petals.gotoAndStop(4);
      petals.animation.gotoAndPlay(1);
   }
   else if(_loc1_ == 3)
   {
      if(mazeView.leftWall._currentframe == 2)
      {
         petals.gotoAndStop(3);
      }
      else
      {
         petals.gotoAndStop(6);
      }
      petals.animation.gotoAndPlay(1);
   }
   else
   {
      if(_loc1_ != 1)
      {
         petals.gotoAndStop(1);
         return undefined;
      }
      if(mazeView.rightWall._currentframe == 2)
      {
         petals.gotoAndStop(2);
      }
      else
      {
         petals.gotoAndStop(5);
      }
      petals.animation.gotoAndPlay(1);
   }
   if(animate == false)
   {
      petals.animation.gotoAndStop(petals.animation._totalframes);
   }
}
function onExitClick(mazeExit)
{
   if(mazeExit.row == END_ROW && mazeExit.col == END_COL)
   {
      char.loadScene("FoggyForest",1620,710);
   }
   else
   {
      char.loadScene("GraveLotA",319,385);
   }
}
function arrowIn()
{
   this.myArrow._visible = true;
   this.myArrow.onEnterFrame = showArrow;
}
function arrowOut()
{
   this.myArrow.onEnterFrame = hideArrow;
}
function showArrow()
{
   this._alpha += 8;
   if(this._alpha >= 100)
   {
      delete this.onEnterFrame;
   }
}
function hideArrow()
{
   this._alpha -= 8;
   if(this._alpha <= 0)
   {
      this._visible = false;
      delete this.onEnterFrame;
   }
}
baseGround = 480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Catacombs";
roomNo = 553;
var START_ROW = 3;
var START_COL = 4;
var END_ROW = 2;
var END_COL = 1;
var mazePath;
var petals = mazeView.petals;
var nextRoom;
var dataString = "r:6c:6|0,0,1,1|w2:2*w3:3*|w0:2*w2:2*w3:3*|w0:2*|w2:2*w3:3*|w0:2*w2:2*|w0:2*w3:3*|w1:3*|w1:3*w2:2*|w0:2*w2:2*w3:3*|w0:2*w1:3*|w2:2*w3:3*|w0:2*w1:3*|w2:3*w3:3*|w0:3*w2:5*|w1:3*w3:3*|w2:2*w3:3*|w0:2*w1:3*w3:3*|w3:3*|w1:3*w2:2*|w0:2*w3:3*|w1:3*w3:2*|w1:3*w3:3*|w0:4*w1:3*w2:2*|w0:2*w1:3*w3:2*|w2:2*w3:2*|w0:2*w1:3*w2:3*|w0:3*w1:2*|w1:3*w2:2*|w0:2*w3:3*|w1:2*w3:3*|w1:2*w2:3*|w0:3*w2:1*|w0:1*w2:2*|w0:2*w1:1*w2:2*|w0:2*w1:3*w2:2*|w0:2*w1:3*|";
_root.makeBackground();
_root.loadSceneChars(0);
petals.stop();
