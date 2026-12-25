stop();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
createEmptyMovieClip("train", 1);
train._x = trainVector._x;
train._y = trainVector._y;
_root.makeBitmap(trainVector, this, train, trainVector._width + 10, trainVector._height + 10, true, 16777215);
