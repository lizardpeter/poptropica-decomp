function selectRandomTiles()
{
   dir *= -1;
   num++;
   if(num > cols)
   {
      num = 1;
      isRow = !isRow;
      dir = 1;
   }
   selectTiles(isRow, num, dir);
}
function selectTiles(isRow, num, dir)
{
   takeClick._visible = true;
   curTileCount = tileCount;
   for(i = 1; i <= curTileCount; i++)
   {
      tile = tiles["tile" + i];
      if(isRow)
      {
         if(tile.row == num)
         {
            moveTile(tile, true, dir);
            if(tile.col == cols + 1 || tile.col == 0)
            {
               duplicateTile(tile, isRow, dir);
            }
         }
      }
      else if(tile.col == num)
      {
         moveTile(tile, false, dir);
         if(tile.row == rows + 1 || tile.row == 0)
         {
            duplicateTile(tile, isRow, dir);
         }
      }
   }
}
function duplicateTile(clip, isRow, dir)
{
   tileCount++;
   tileCopy = clip.duplicateMovieClip("tile" + tileCount, tileCount);
   tileCopy.col = clip.col;
   tileCopy.row = clip.row;
   tileCopy.startCol = clip.startCol;
   tileCopy.startRow = clip.startRow;
   tileCopy.fldNum.text = clip.fldNum.text;
   tileCopy.image._x = clip.image._x;
   tileCopy.image._y = clip.image._y;
   tileCopy.onPress = clickTile;
   tileCopy.onRelease = releaseTile;
   tileCopy.onRollOver = _root.useArrow;
   if(isRow)
   {
      tileCopy.col = clip.col - dir * (cols + 1);
      tileCopy._x = clip._x - dir * cols * size;
   }
   else
   {
      tileCopy.row = clip.row - dir * (rows + 1);
      tileCopy._y = clip._y - dir * rows * size;
   }
   moveTile(tileCopy, isRow, dir);
}
function moveTile(clip, isRow, dir)
{
   movingTiles++;
   clip.t = 0;
   clip.dur = dur;
   clip.startX = clip._x;
   clip.startY = clip._y;
   if(isRow)
   {
      clip.col += dir;
      clip.delX = dir * size;
      clip.delY = 0;
   }
   else
   {
      clip.row += dir;
      clip.delX = 0;
      clip.delY = dir * size;
   }
   clip.onEnterFrame = function()
   {
      if(this.t <= this.dur)
      {
         this._x = easeInOutQuad(this.t, this.startX, this.delX, this.dur);
         this._y = easeInOutQuad(this.t, this.startY, this.delY, this.dur);
         this.t++;
      }
      else
      {
         movingTiles--;
         delete this.onEnterFrame;
         if(this._x == -size || this._x == cols * size || this._y == -size || this._y == cols * size)
         {
            this.removeMovieClip();
         }
         if(movingTiles == 0)
         {
            if(countDown > 0)
            {
               countDown--;
               selectRandomTiles();
            }
            else
            {
               if(!started)
               {
                  started = true;
                  dur = 10;
               }
               takeClick._visible = false;
               _root.useArrow();
               checkTiles();
            }
         }
      }
   };
}
function checkTiles()
{
   numRight = 0;
   for(var _loc1_ in tiles)
   {
      checkTile = tiles[_loc1_];
      if(checkTile.row == checkTile.startRow && checkTile.col == checkTile.startCol)
      {
         numRight++;
      }
   }
   if(numRight == rows * cols)
   {
      doWin();
   }
}
function doWin()
{
   delete _parent.btnReset.onRelease;
   delete _parent.btnReset.onRollOver;
   takeClick._visible = true;
   wait = 0;
   _root.popupBack.btnClose._visible = false;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         _root.camera.scene.openChest();
         _root.popupBack.btnClose.onRelease();
      }
   };
   for(var _loc4_ in tiles)
   {
      fadeTile = tiles[_loc4_];
      fadeTile.shading.onEnterFrame = function()
      {
         this._alpha -= 3;
      };
   }
}
function clickTile()
{
   this.sx = this._xmouse;
   this.sy = this._ymouse;
   this.onEnterFrame = function()
   {
      this.dx = this._xmouse - this.sx;
      this.dy = this._ymouse - this.sy;
      if(this.dx > 15)
      {
         delete this.onEnterFrame;
         shiftTiles(this.row, "down");
      }
      else if(this.dx < -15)
      {
         delete this.onEnterFrame;
         shiftTiles(this.row, "up");
      }
      else if(this.dy > 15)
      {
         delete this.onEnterFrame;
         shiftTiles(this.col, "left");
      }
      else if(this.dy < -15)
      {
         delete this.onEnterFrame;
         shiftTiles(this.col, "right");
      }
   };
}
function releaseTile()
{
   delete this.onEnterFrame;
}
function shiftTiles(num, dir)
{
   takeClick.onRollOver();
   if(dir == "left")
   {
      selectTiles(false, num, 1);
   }
   else if(dir == "up")
   {
      selectTiles(true, num, -1);
   }
   else if(dir == "right")
   {
      selectTiles(false, num, -1);
   }
   else if(dir == "down")
   {
      selectTiles(true, num, 1);
   }
}
function easeInOutQuad(t, b, c, d) /*: 5 1 3 2 4 */
{
   t /= d / 2;
   if(t < 1)
   {
      return c / 2 * t * t + b;
   }
   t--;
   return -c / 2 * (t * (t - 2) - 1) + b;
}
row = 1;
col = 1;
rows = 3;
cols = 3;
size = 50;
tileCount = 0;
btnCount = 100000;
countDown = 5;
movingTiles = 0;
dur = 15;
wait = 0;
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
takeClick.useHandCursor = false;
for(i = 1; i <= rows * cols; i++)
{
   tileCount++;
   tile = tiles.attachMovie("Tile", "tile" + tileCount, tileCount);
   tile._x = size * (col - 1);
   tile._y = size * (row - 1);
   tile.row = tile.startRow = row;
   tile.col = tile.startCol = col;
   tile.fldNum.text = tile.row + "-" + tile.col;
   tile.image._x -= tile._x;
   tile.image._y -= tile._y;
   tile.onPress = clickTile;
   tile.onRelease = releaseTile;
   tile.onRollOver = _root.useArrow;
   col++;
   if(col > cols)
   {
      col = 1;
      row++;
   }
}
onEnterFrame = function()
{
   wait++;
   if(wait > 30)
   {
      delete onEnterFrame;
      isRow = true;
      dir = -1;
      num = 0;
      selectRandomTiles();
   }
};
