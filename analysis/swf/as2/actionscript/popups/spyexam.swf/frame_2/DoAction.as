function point()
{
   num = Math.ceil(Math.random() * numSymbols);
   if(num == lastNum)
   {
      point();
      return undefined;
   }
   ts = this["s" + num];
   tx = ts._x - ts._width / 2 - padding;
   ty = ts._y + ts._height / 2 + padding;
   stick.onEnterFrame = function()
   {
      this._x += (tx - this._x) / 8;
      this._y += (ty - this._y) / 8;
      this._rotation = this._y / 10;
   };
   lastNum = num;
}
function endGame()
{
   if(winning)
   {
      _root.camera.scene.passExam();
   }
   else if(correct == tries)
   {
      _root.manualSay(_root.camera.scene.char1,"Your vision is perfect.");
   }
   else if(correct >= tries - 2)
   {
      _root.manualSay(_root.camera.scene.char1,"Your vision seems ok.");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char1,"You could use\nsome glasses.");
   }
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
numSymbols = 25;
padding = 5;
wait = 0;
tries = 0;
correct = 0;
winning = true;
point();
i = 1;
while(i <= 4)
{
   btn = this["btn" + i];
   btn.onRollOver = _root.useArrow;
   btn.onRelease = function()
   {
      if(instructions.bubble._visible)
      {
         instructions.bubble.onEnterFrame = instructions.shrink;
      }
      tries++;
      if(this.angle == ts._rotation)
      {
         correct++;
      }
      if(ts._rotation == 0 && this.angle != 180 || ts._rotation == 90 && this.angle != -90 || ts._rotation == 180 && this.angle != 0 || ts._rotation == -90 && this.angle != 90)
      {
         winning = false;
      }
      trace(correct + "/" + tries + " - " + winning);
      if(tries == 6)
      {
         endGame();
      }
      else
      {
         point();
      }
   };
   i++;
}
