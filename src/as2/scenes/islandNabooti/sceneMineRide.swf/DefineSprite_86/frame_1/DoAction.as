function movement()
{
   t += _parent.step;
   this._x += speed;
   this._y = startY + 300 * Math.sin(t);
   this._rotation = 20 * Math.cos(t);
   wheel1._rotation = wheel2._rotation += _parent.bgSpeed * 2;
   mp._x = this._x + ht * Math.sin(this._rotation * 3.141592653589793 / 180);
   mp._y = this._y - ht * Math.cos(this._rotation * 3.141592653589793 / 180);
   mp._rotation = this._rotation;
}
function startMovement()
{
   onEnterFrame = movement;
}
ht = 70;
mp = _parent.mp;
speed = 0;
vSpeed = 0;
t = 0;
startY = this._y;
