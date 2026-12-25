_root.convertToBitmap(windowArt, true);
colorArrow.targetX = colorArrow._x;
colorArrow.onEnterFrame = function()
{
   this._x += (this.targetX - this._x) / 4;
};
