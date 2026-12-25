delete onEnterFrame;
bubble.onEnterFrame = shrink;
npc.avatar.head.mouth.gotoAndStop(mouthFrame);
board.onEnterFrame = function()
{
   this.speed = (- this._x) / 4;
   if(this.speed < -20)
   {
   }
   this._x += this.speed;
   if(this._x < 0.1)
   {
      this._x = 0;
      delete this.onEnterFrame;
   }
};
delete onMouseDown;
