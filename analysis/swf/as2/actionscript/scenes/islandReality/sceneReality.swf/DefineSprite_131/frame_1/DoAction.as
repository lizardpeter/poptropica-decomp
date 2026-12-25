function moveBubble()
{
   t += tSpeed;
   _Y = by + 4 * Math.sin(t);
}
var t = 0;
var tSpeed = 0.2;
var by = _Y;
onEnterFrame = moveBubble;
