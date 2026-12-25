function targetFunction()
{
   char.avatar.FunBrain_so.data.counterBalloonFrame = balloonFrame;
   char.showCounterBalloon(this);
}
gotoAndStop(balloonFrame);
vx = 0;
vy = 0;
bx = this._x;
left = _parent.leftLimit + 50;
right = _parent.rightLimit - 50;
up = _parent.upLimit + 100;
down = _parent.downLimit - 50;
t = Math.random() * 6;
lineX = 0;
char = _parent.char;
onEnterFrame = function()
{
   t += 0.08;
   this._x = bx + 3 * Math.sin(t);
   shape._rotation = 3 * Math.sin(t + 1.5);
   lineX = 3 * Math.sin(t - 2);
   clear();
   lineStyle(1, 16777215);
   moveTo(0, -180);
   curveTo(0, -110, lineX, -70);
};
onRollOver = _root.useArrow;
onRelease = function()
{
   char.clickClipTarget(this);
};
