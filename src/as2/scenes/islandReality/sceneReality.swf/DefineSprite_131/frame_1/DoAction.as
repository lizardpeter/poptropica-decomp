function moveBubble()
{
   t += tSpeed;
   _y = by + 4 * Math.sin(t);
}
var t = 0;
var tSpeed = 0.2;
var by = _y;
onEnterFrame = moveBubble;
