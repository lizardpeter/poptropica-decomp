function grab()
{
   snap();
   _parent.curDepth = _parent.curDepth + 1;
   this.swapDepths(_parent.curDepth);
   offsetX = this._xmouse;
   offsetY = this._ymouse;
   dragging = true;
   if(left && !leftPiece.dragging)
   {
      leftPiece.grab();
   }
   if(right && !rightPiece.dragging)
   {
      rightPiece.grab();
   }
   if(up && !upPiece.dragging)
   {
      upPiece.grab();
   }
   if(down && !downPiece.dragging)
   {
      downPiece.grab();
   }
}
function drop()
{
   dragging = false;
   snap();
   if(left && leftPiece.dragging)
   {
      leftPiece.drop();
   }
   if(right && rightPiece.dragging)
   {
      rightPiece.drop();
   }
   if(up && upPiece.dragging)
   {
      upPiece.drop();
   }
   if(down && downPiece.dragging)
   {
      downPiece.drop();
   }
   _parent.checkFinished();
}
function snap()
{
   if(!left && this._x > leftPiece._x + xSize - spacing && this._x < leftPiece._x + xSize + spacing && this._y > leftPiece._y - spacing && this._y < leftPiece._y + spacing)
   {
      _parent.sndLock.start();
      left = true;
      leftPiece.right = true;
      this._x = leftPiece._x + xSize;
      this._y = leftPiece._y;
   }
   if(!right && this._x < rightPiece._x - xSize + spacing && this._x > rightPiece._x - xSize - spacing && this._y > rightPiece._y - spacing && this._y < rightPiece._y + spacing)
   {
      _parent.sndLock.start();
      right = true;
      rightPiece.left = true;
      this._x = rightPiece._x - xSize;
      this._y = rightPiece._y;
   }
   if(!up && this._x < upPiece._x + spacing && this._x > upPiece._x - spacing && this._y > upPiece._y + ySize - spacing && this._y < upPiece._y + ySize + spacing)
   {
      _parent.sndLock.start();
      up = true;
      upPiece.down = true;
      this._x = upPiece._x;
      this._y = upPiece._y + ySize;
   }
   if(!down && this._x < downPiece._x + spacing && this._x > downPiece._x - spacing && this._y > downPiece._y - ySize - spacing && this._y < downPiece._y - ySize + spacing)
   {
      _parent.sndLock.start();
      down = true;
      downPiece.up = true;
      this._x = downPiece._x;
      this._y = downPiece._y - ySize;
   }
   if(left)
   {
      leftPiece._x = this._x - xSize;
      leftPiece._y = this._y;
   }
   if(right)
   {
      rightPiece._x = this._x + xSize;
      rightPiece._y = this._y;
   }
   if(up)
   {
      upPiece._x = this._x;
      upPiece._y = this._y - ySize;
   }
   if(down)
   {
      downPiece._x = this._x;
      downPiece._y = this._y + ySize;
   }
}
stop();
dragging = false;
left = false;
right = false;
up = false;
down = false;
xSize = 83;
ySize = 41;
spacing = 25;
leftPiece = _parent["r" + row + "c" + (col - 1)];
rightPiece = _parent["r" + row + "c" + (col + 1)];
upPiece = _parent["r" + (row - 1) + "c" + col];
downPiece = _parent["r" + (row + 1) + "c" + col];
onPress = grab;
onRelease = onReleaseOutside = drop;
onEnterFrame = function()
{
   if(dragging && _parent._xmouse > 0 && _parent._xmouse < _parent._parent.stageWidth && _parent._ymouse > 0 && _parent._ymouse < _parent._parent.stageHeight)
   {
      this._x = _parent._xmouse - offsetX;
      this._y = _parent._ymouse - offsetY;
      if(_parent._xmouse < 0)
      {
      }
   }
};
