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
   if(char.avatar.checkEvent("ghost_turnedToNight") != true)
   {
      _loc3_ = mazeView.attachMovie("BackdropDusk", "tempbd", mazeview.getNextHighestDepth());
      _loc3_._x = mazeView.backdrop._x;
      _loc3_._y = mazeView.backdrop._y;
      _loc3_.swapDepths(mazeView.backdrop);
      mazeView.backdrop.removeMovieClip();
      _loc3_._name = "backdrop";
   }
   var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so;
   if(_loc4_.data.ghostMazeLoc == 2)
   {
      mazeView.init(dataString, GATE_B_ROW, GATE_B_COL, (GATE_B_FACING + 2) % 4);
   }
   else if(_loc4_.data.ghostMazeLoc == 1)
   {
      mazeView.init(dataString, GATE_A_ROW, GATE_A_COL, (GATE_A_FACING + 2) % 4);
   }
   else
   {
      mazeView.init(dataString, GATE_H_ROW, GATE_H_COL, (GATE_H_FACING + 2) % 4);
   }
   mazeView.addExit("gateH", GATE_H_ROW, GATE_H_COL, GATE_H_FACING);
   mazeView.addExit("gateA", GATE_A_ROW, GATE_A_COL, GATE_A_FACING);
   mazeView.addExit("gateB", GATE_B_ROW, GATE_B_COL, GATE_B_FACING);
   initIcons();
   mazeView.setUser(this);
   initArrows();
}
function init2()
{
}
function initIcons()
{
   var _loc2_ = mazeMap.addIcon("GateH", GATE_H_ROW, GATE_H_COL);
   _loc2_.mazeRow = GATE_H_ROW;
   _loc2_.mazeCol = GATE_H_COL;
   _loc2_.facing = GATE_H_FACING;
   _loc2_.onRollOver = _root.useArrow;
   _loc2_.onRollOut = iconRollOut;
   _loc2_.onRelease = jumpRoom;
   _loc2_ = mazeMap.addIcon("GateA", GATE_A_ROW, GATE_A_COL);
   if(char.avatar.checkEvent("ghost_foundExitA") != true)
   {
      _loc2_._visible = false;
   }
   _loc2_.mazeRow = GATE_A_ROW;
   _loc2_.mazeCol = GATE_A_COL;
   _loc2_.facing = GATE_A_FACING;
   _loc2_.onRollOver = _root.useArrow;
   _loc2_.onRollOut = iconRollOut;
   _loc2_.onRelease = jumpRoom;
   exitAIcon = _loc2_;
   _loc2_ = mazeMap.addIcon("GateB", GATE_B_ROW, GATE_B_COL);
   if(char.avatar.checkEvent("ghost_foundExitB") != true)
   {
      _loc2_._visible = false;
   }
   _loc2_.mazeRow = GATE_B_ROW;
   _loc2_.mazeCol = GATE_B_COL;
   _loc2_.facing = GATE_B_FACING;
   _loc2_.onRollOver = _root.useArrow;
   _loc2_.onRollOut = iconRollOut;
   _loc2_.onRelease = jumpRoom;
   exitBIcon = _loc2_;
}
function onChangeRoom(room, row, col)
{
   if(row == GATE_B_ROW && col == GATE_B_COL)
   {
      if(exitBIcon._visible == false)
      {
         char.avatar.completeEvent("ghost_foundExitB");
         exitBIcon._visible = true;
      }
   }
   else if(row == GATE_A_ROW && col == GATE_A_COL)
   {
      if(exitAIcon._visible == false)
      {
         char.avatar.completeEvent("ghost_foundExitA");
         exitAIcon._visible = true;
      }
   }
}
function iconRollOut()
{
   _root.pointer.gotoAndStop("arrow");
}
function jumpRoom()
{
   mazeView.setLocation(this.mazeRow, this.mazeCol, this.facing);
}
function onExitClick(mazeExit)
{
   var _loc1_ = mazeExit.name;
   if(_loc1_ == "gateA")
   {
      char.loadScene("GraveLotA", 1395, 980);
   }
   else if(_loc1_ == "gateB")
   {
      char.loadScene("GraveLotB", 285, 870);
   }
   else
   {
      char.loadScene("FoggyForest", 1033, 810);
   }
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
baseGround = 640;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hedge Maze";
roomNo = 550;
var GATE_H_ROW = 3;
var GATE_H_COL = 2;
var GATE_H_FACING = MazeRoom.SOUTH;
var GATE_A_ROW = 1;
var GATE_A_COL = 0;
var GATE_A_FACING = MazeRoom.WEST;
var GATE_B_ROW = 0;
var GATE_B_COL = 3;
var GATE_B_FACING = MazeRoom.EAST;
var dataString = "r:4c:4|0,0,1,1,0,0|w2:2*w3:3*b0:3*b1:4*b3:3*o0:3*o1:1*|w0:2*w1:4*w2:8*w3:2*b0:3*b1:3*b3:4*g0:2*o1:-1*o2:-1*|w0:4*w1:4*w2:2*w3:2*b0:2*b1:4*b3:2*o3:1*o:-1*|w0:2*w2:6*w3:3*b0:3*b1:3*b3:2*g3:2*o1:-1*o2:-1*|w0:5*w1:3*w2:4*w3:2*b0:3*b1:3*b3:2*o0:-1*o2:-1*o3:-1*|w0:1*w1:2*w2:2*w3:3*b0:4*b1:4*b3:2*g1:2*o1:-1*o2:-1*o3:5*|w0:2*w1:2*w2:4*w3:4*b0:4*b1:4*b3:2*g1:2*o:-1*|w0:4*w1:3*w2:4*w3:3*b0:3*b1:4*b3:2*g1:2*g3:2*o2:-1*o3:-1*|w0:1*w1:2*w2:3*b0:3*b1:4*b3:2*o0:-1*o1:5*o3:4*|w0:3*w1:3*w2:2*w3:3*b0:3*b1:3*b3:2*o2:-1*o3:-1*|w0:2*w1:4*w3:2*b0:3*b1:4*b3:2*g1:1*g3:2*o0:2*o1:-1*|w0:4*w1:3*w2:4*w3:3*b0:3*b1:4*b3:2*g1:2*g2:2*o0:-1*o2:-1*o3:-1*|w2:2*w3:4*b0:3*b1:3*b3:2*g0:1*g3:2*o0:-1*o1:-1*o2:-1*o3:-1*|w0:3*w1:3*w2:4*b0:3*b1:4*b3:3*g0:2*g1:1*o0:-1*o1:-1*o2:-1*o3:-1*|w0:4*w1:2*w2:2*w3:7*b0:4*b1:4*b3:2*g1:2*o2:-1*o3:-1*|w0:2*w1:3*w2:4*b0:3*b1:4*b3:2*o0:-1*o1:-1*o2:1*o3:-1*|";
_root.makeBackground();
_root.loadSceneChars(0);
var exitAIcon;
var exitBIcon;
