function init()
{
   onEnterFrame = moveDown;
}
function moveDown()
{
   _Y = _Y + 5;
   platform._x = this._x - xSpace;
   platform._y = this._y - ySpace;
   if(_Y >= botY)
   {
      _Y = botY;
      onEnterFrame = rotateDown;
      hidePlatform();
   }
}
function rotateDown()
{
   _rotation = _rotation - 10;
   if(_rotation <= -180)
   {
      _rotation = -180;
      onEnterFrame = moveUp;
      platform.id = "hit";
   }
}
function moveUp()
{
   _Y = _Y - 5;
   platform._x = this._x + xSpace;
   platform._y = this._y - ySpace;
   if(_Y <= topY)
   {
      _Y = topY;
      onEnterFrame = rotateUp;
      hidePlatform();
   }
}
function rotateUp()
{
   _rotation = _rotation - 10;
   if(_rotation <= 0)
   {
      _rotation = 0;
      onEnterFrame = moveDown;
      platform.id = "hit";
   }
}
function hidePlatform()
{
   platform.id = null;
   if(_parent.char.currentHit == platform)
   {
      _parent.char.currentHit = null;
      _parent.char.ground = _parent.baseGround;
   }
}
topY = _Y;
xSpace = 123;
ySpace = 30;
