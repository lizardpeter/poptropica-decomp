function addConfetti()
{
   count++;
   c = attachMovie("Confetti", "c" + count, count);
   c._x = Math.random() * _parent.stageWidth;
   c._y = -20;
   c.fullScale = c._xscale = c._yscale = Math.random() * 40 + 30;
   c.t = Math.random() * 6;
   c.vx = Math.random() * 2 - 1;
   c.vy = Math.random() * 3 + 3;
   c.turn = Math.random() * 4 - 2;
   c.gotoAndStop(Math.ceil(Math.random() * c._totalframes));
   c.onEnterFrame = moveConfetti;
}
function moveConfetti()
{
   this.t += 0.1;
   this._xscale = this.fullScale * Math.sin(this.t);
   this._rotation += this.turn;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > _parent.stageHeight + 20)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
returnHome.onPress = function()
{
   _global.RealityTV.exitScene();
};
returnHome.onRollOver = _root.useArrow;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
count = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.5)
   {
      addConfetti();
   }
};
